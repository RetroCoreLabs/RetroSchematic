//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using System.IO.Pipes;
using System.Security.AccessControl;
using System.Security.Principal;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Answers one window link request: a topic (<see cref="WindowTopics"/>) and an argument.
    /// </summary>
    /// <param name="topic">
    /// The topic asked for.
    /// </param>
    /// <param name="argument">
    /// The argument, empty when none was given.
    /// </param>
    /// <returns>
    /// The answer.
    /// </returns>
    public delegate Task<WindowLinkReply> WindowLinkHandler(string topic, string argument);

    /// <summary>
    /// The window side of the window link: a named pipe on this computer that only the user
    /// running the window can open. Each connection carries one request and one answer.
    /// </summary>
    /// <remarks>
    /// <para>
    /// On Windows the pipe's access list allows only the current user and denies every caller
    /// that comes over the network (the NETWORK group), so nothing off this computer can open it.
    /// Elsewhere .NET makes the pipe a Unix socket file that only the current user may open.
    /// </para>
    /// <para>
    /// The bytes: the request is a 4-byte length (little end first) and that many UTF-8 bytes,
    /// the topic, then a line feed and the argument. The answer is one kind byte
    /// (<see cref="WindowLinkReplyKind"/>), a 4-byte length and the bytes.
    /// </para>
    /// </remarks>
    public sealed class WindowLinkServer : IDisposable
    {
        private readonly CancellationTokenSource _stop = new();
        private readonly WindowLinkHandler _handler;
        private NamedPipeServerStream? _listening;
        private Task? _loop;
        private int _answered;

        /// <summary>
        /// The start of every window link pipe name; the rest is the window's process number.
        /// </summary>
        public const string PipePrefix = "retroschematic-window-";

        /// <summary>
        /// The longest request accepted, in bytes.
        /// </summary>
        public const int MaxRequest = 64 * 1024;

        /// <summary>
        /// The longest answer a client takes, in bytes.
        /// </summary>
        public const int MaxReply = 64 * 1024 * 1024;

        // several callers may be served at once, and one more always waits for the next
        private const int Instances = 4;

        // a caller that connects and then sends nothing is let go after this
        private const int RequestTimeoutMs = 5000;

        /// <summary>
        /// Creates the server; it listens once <see cref="Start"/> is called.
        /// </summary>
        /// <param name="pipeName">
        /// The pipe name, usually <see cref="NameForThisProcess"/>.
        /// </param>
        /// <param name="handler">
        /// Answers each request.
        /// </param>
        public WindowLinkServer(string pipeName, WindowLinkHandler handler)
        {
            PipeName = pipeName ?? throw new ArgumentNullException(nameof(pipeName));
            _handler = handler ?? throw new ArgumentNullException(nameof(handler));
        }

        /// <summary>
        /// The pipe name served.
        /// </summary>
        public string PipeName { get; }

        /// <summary>
        /// The last problem met while serving a caller (a caller that went away, a broken
        /// request), or null. Kept so it can be reported; serving goes on.
        /// </summary>
        public string? LastProblem { get; private set; }

        /// <summary>
        /// The number of requests answered so far (counted when the answer is ready, before it is sent).
        /// </summary>
        public int Answered => Volatile.Read(ref _answered);

        /// <summary>
        /// The pipe name for a window in this process.
        /// </summary>
        /// <returns>
        /// <see cref="PipePrefix"/> and the process number.
        /// </returns>
        public static string NameForThisProcess() => PipePrefix + Environment.ProcessId.ToString(System.Globalization.CultureInfo.InvariantCulture);

        /// <summary>
        /// Opens the pipe and starts answering. The pipe exists when this returns.
        /// </summary>
        /// <exception cref="InvalidOperationException">
        /// The server was started already.
        /// </exception>
        public void Start()
        {
            if (_loop != null)
                throw new InvalidOperationException("The window link is already started.");
            _listening = Create(PipeName);
            _loop = Task.Run(RunAsync);
        }

        /// <summary>
        /// Stops answering and closes the pipe.
        /// </summary>
        public void Dispose()
        {
            _stop.Cancel();
            try
            {
                _loop?.Wait(2000);
            }
            catch (AggregateException ex)
            {
                LastProblem = ex.InnerException?.Message ?? ex.Message;
            }
            _listening?.Dispose();
            _stop.Dispose();
        }

        /// <summary>
        /// Writes one answer in the link's byte form.
        /// </summary>
        /// <param name="to">
        /// The stream.
        /// </param>
        /// <param name="reply">
        /// The answer.
        /// </param>
        /// <param name="token">
        /// Stops the write.
        /// </param>
        /// <returns>
        /// A task that ends when the answer is written.
        /// </returns>
        internal static async Task WriteReplyAsync(Stream to, WindowLinkReply reply, CancellationToken token)
        {
            byte[] head = new byte[5];
            head[0] = (byte)reply.Kind;
            WriteLength(head, 1, reply.Data.Length);
            await to.WriteAsync(head, token).ConfigureAwait(false);
            await to.WriteAsync(reply.Data, token).ConfigureAwait(false);
            await to.FlushAsync(token).ConfigureAwait(false);
        }

        /// <summary>
        /// Puts a length into four bytes, little end first.
        /// </summary>
        /// <param name="into">
        /// The bytes.
        /// </param>
        /// <param name="at">
        /// Where the four bytes start.
        /// </param>
        /// <param name="length">
        /// The length.
        /// </param>
        internal static void WriteLength(byte[] into, int at, int length)
        {
            into[at] = (byte)length;
            into[at + 1] = (byte)(length >> 8);
            into[at + 2] = (byte)(length >> 16);
            into[at + 3] = (byte)(length >> 24);
        }

        /// <summary>
        /// Reads a length from four bytes, little end first.
        /// </summary>
        /// <param name="from">
        /// The bytes.
        /// </param>
        /// <param name="at">
        /// Where the four bytes start.
        /// </param>
        /// <returns>
        /// The length.
        /// </returns>
        internal static int ReadLength(byte[] from, int at)
            => from[at] | (from[at + 1] << 8) | (from[at + 2] << 16) | (from[at + 3] << 24);

        /// <summary>
        /// Reads exactly <paramref name="count"/> bytes, or fails when the stream ends first.
        /// </summary>
        /// <param name="from">
        /// The stream.
        /// </param>
        /// <param name="count">
        /// How many bytes.
        /// </param>
        /// <param name="token">
        /// Stops the read.
        /// </param>
        /// <returns>
        /// The bytes.
        /// </returns>
        /// <exception cref="EndOfStreamException">
        /// The other end closed before all the bytes came.
        /// </exception>
        internal static async Task<byte[]> ReadExactlyAsync(Stream from, int count, CancellationToken token)
        {
            byte[] b = new byte[count];
            await from.ReadExactlyAsync(b, token).ConfigureAwait(false);
            return b;
        }

        private static NamedPipeServerStream Create(string name)
        {
            if (OperatingSystem.IsWindows())
            {
                PipeSecurity security = new();
                SecurityIdentifier me = WindowsIdentity.GetCurrent().User
                    ?? throw new InvalidOperationException("The current Windows user has no security number.");
                security.AddAccessRule(new PipeAccessRule(me, PipeAccessRights.ReadWrite | PipeAccessRights.CreateNewInstance, AccessControlType.Allow));
                // anyone coming over the network is refused, even as the same user
                security.AddAccessRule(new PipeAccessRule(new SecurityIdentifier(WellKnownSidType.NetworkSid, null), PipeAccessRights.FullControl, AccessControlType.Deny));
                return NamedPipeServerStreamAcl.Create(name, PipeDirection.InOut, Instances, PipeTransmissionMode.Byte,
                    PipeOptions.Asynchronous, 0, 0, security);
            }
            return new NamedPipeServerStream(name, PipeDirection.InOut, Instances, PipeTransmissionMode.Byte,
                PipeOptions.Asynchronous | PipeOptions.CurrentUserOnly);
        }

        private async Task RunAsync()
        {
            CancellationToken token = _stop.Token;
            while (!token.IsCancellationRequested)
            {
                NamedPipeServerStream s = _listening!;
                try
                {
                    await s.WaitForConnectionAsync(token).ConfigureAwait(false);
                }
                catch (OperationCanceledException)
                {
                    return;
                }
                catch (IOException ex)
                {
                    LastProblem = ex.Message;
                    s.Dispose();
                    _listening = Create(PipeName);
                    continue;
                }
                // the next caller finds a waiting pipe at once, while this one is served
                _listening = Create(PipeName);
                _ = ServeAsync(s, token);
            }
        }

        private async Task ServeAsync(NamedPipeServerStream s, CancellationToken stop)
        {
            try
            {
                using CancellationTokenSource limit = CancellationTokenSource.CreateLinkedTokenSource(stop);
                limit.CancelAfter(RequestTimeoutMs);
                byte[] head = await ReadExactlyAsync(s, 4, limit.Token).ConfigureAwait(false);
                int length = ReadLength(head, 0);
                WindowLinkReply reply;
                if (length < 0 || length > MaxRequest)
                {
                    reply = WindowLinkReply.FromError("The request is too long.");
                }
                else
                {
                    string text = Encoding.UTF8.GetString(await ReadExactlyAsync(s, length, limit.Token).ConfigureAwait(false));
                    int cut = text.IndexOf('\n');
                    string topic = (cut < 0 ? text : text.Substring(0, cut)).Trim();
                    string argument = cut < 0 ? "" : text.Substring(cut + 1).Trim();
                    try
                    {
                        reply = await _handler(topic, argument).ConfigureAwait(false);
                    }
                    catch (Exception ex) when (ex is not OperationCanceledException)
                    {
                        // a fault in the window's answer goes back to the caller, said in full
                        reply = WindowLinkReply.FromError("The window failed to answer " + topic + ": " + ex.GetType().Name + ": " + ex.Message);
                    }
                }
                // counted before the write, so a caller that has its answer sees it counted;
                // several callers are served at once, hence the interlocked add
                Interlocked.Increment(ref _answered);
                await WriteReplyAsync(s, reply, stop).ConfigureAwait(false);
            }
            catch (Exception ex) when (ex is IOException || ex is OperationCanceledException || ex is EndOfStreamException)
            {
                // a caller that went away or sent nothing; kept so it can be reported
                LastProblem = ex.Message;
            }
            finally
            {
                s.Dispose();
            }
        }
    }
}

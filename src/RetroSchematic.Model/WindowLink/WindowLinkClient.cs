//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Pipes;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The caller side of the window link: finds the running windows on this computer and asks
    /// one of them for a topic (<see cref="WindowTopics"/>).
    /// </summary>
    public sealed class WindowLinkClient
    {
        /// <summary>
        /// Creates a client for the windows' pipes (<see cref="WindowLinkServer.PipePrefix"/>).
        /// </summary>
        public WindowLinkClient()
            : this(WindowLinkServer.PipePrefix)
        {
        }

        /// <summary>
        /// Creates a client for pipes whose names start with <paramref name="prefix"/> (a test
        /// uses its own, so a real window running at the same time is not seen).
        /// </summary>
        /// <param name="prefix">
        /// The start of the pipe names.
        /// </param>
        public WindowLinkClient(string prefix)
        {
            Prefix = prefix ?? throw new ArgumentNullException(nameof(prefix));
        }

        /// <summary>
        /// The start of the pipe names looked for.
        /// </summary>
        public string Prefix { get; }

        /// <summary>
        /// The pipe names of the windows running now, sorted.
        /// </summary>
        /// <returns>
        /// The names; empty when no window runs.
        /// </returns>
        public List<string> ListWindows()
        {
            List<string> names = new();
            if (OperatingSystem.IsWindows())
            {
                // every pipe on this computer shows as a file in the pipe folder
                string[] all = Directory.GetFiles(@"\\.\pipe\");
                for (int i = 0; i < all.Length; i++)
                {
                    string n = Path.GetFileName(all[i]);
                    if (n.StartsWith(Prefix, StringComparison.OrdinalIgnoreCase) && !names.Contains(n))
                        names.Add(n);
                }
            }
            else
            {
                // .NET makes a pipe a socket file CoreFxPipe_NAME in the temporary folder
                const string Socket = "CoreFxPipe_";
                string[] all = Directory.GetFiles(Path.GetTempPath(), Socket + Prefix + "*");
                for (int i = 0; i < all.Length; i++)
                    names.Add(Path.GetFileName(all[i]).Substring(Socket.Length));
            }
            names.Sort(StringComparer.Ordinal);
            return names;
        }

        /// <summary>
        /// Asks one window for a topic and waits for the answer.
        /// </summary>
        /// <param name="pipeName">
        /// The window's pipe name, from <see cref="ListWindows"/>.
        /// </param>
        /// <param name="topic">
        /// The topic.
        /// </param>
        /// <param name="argument">
        /// The argument, or empty.
        /// </param>
        /// <param name="timeoutMs">
        /// How long to wait for the connection and the answer, in milliseconds.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        /// <exception cref="TimeoutException">
        /// The window did not answer in time.
        /// </exception>
        /// <exception cref="IOException">
        /// The pipe broke, or the answer was not in the link's form.
        /// </exception>
        public async Task<WindowLinkReply> AskAsync(string pipeName, string topic, string argument, int timeoutMs)
        {
            using CancellationTokenSource limit = new(timeoutMs);
            // CurrentUserOnly: the pipe must belong to this user, so another user's program
            // cannot pose as the window
            using NamedPipeClientStream c = new(".", pipeName, PipeDirection.InOut, PipeOptions.Asynchronous | PipeOptions.CurrentUserOnly);
            try
            {
                await c.ConnectAsync(limit.Token).ConfigureAwait(false);
                byte[] body = Encoding.UTF8.GetBytes(topic + "\n" + (argument ?? ""));
                byte[] head = new byte[4];
                WindowLinkServer.WriteLength(head, 0, body.Length);
                await c.WriteAsync(head, limit.Token).ConfigureAwait(false);
                await c.WriteAsync(body, limit.Token).ConfigureAwait(false);
                await c.FlushAsync(limit.Token).ConfigureAwait(false);
                byte[] replyHead = await WindowLinkServer.ReadExactlyAsync(c, 5, limit.Token).ConfigureAwait(false);
                int kind = replyHead[0];
                int length = WindowLinkServer.ReadLength(replyHead, 1);
                if (kind > (int)WindowLinkReplyKind.Error || length < 0 || length > WindowLinkServer.MaxReply)
                    throw new IOException("The answer from " + pipeName + " is not in the window link's form.");
                byte[] data = await WindowLinkServer.ReadExactlyAsync(c, length, limit.Token).ConfigureAwait(false);
                return new WindowLinkReply((WindowLinkReplyKind)kind, data);
            }
            catch (OperationCanceledException ex)
            {
                throw new TimeoutException("The window " + pipeName + " did not answer " + topic + " within " + timeoutMs + " ms.", ex);
            }
        }
    }
}

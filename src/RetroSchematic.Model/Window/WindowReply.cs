//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What a window answer holds: text, a PNG picture, or a refusal.
    /// </summary>
    public enum WindowReplyKind : byte
    {
        /// <summary>
        /// Plain text in UTF-8.
        /// </summary>
        Text = 0,

        /// <summary>
        /// A PNG picture.
        /// </summary>
        Png = 1,

        /// <summary>
        /// The window refused the request; the text says why.
        /// </summary>
        Error = 2,
    }

    /// <summary>
    /// One answer from the running window (the MCP window tools, which the window program answers in its own process).
    /// </summary>
    public sealed class WindowReply
    {
        /// <summary>
        /// Creates an answer.
        /// </summary>
        /// <param name="kind">
        /// What the bytes are.
        /// </param>
        /// <param name="data">
        /// The bytes: UTF-8 text for <see cref="WindowReplyKind.Text"/> and
        /// <see cref="WindowReplyKind.Error"/>, the PNG file for <see cref="WindowReplyKind.Png"/>.
        /// </param>
        public WindowReply(WindowReplyKind kind, byte[] data)
        {
            Kind = kind;
            Data = data ?? throw new ArgumentNullException(nameof(data));
        }

        /// <summary>
        /// What the bytes are.
        /// </summary>
        public WindowReplyKind Kind { get; }

        /// <summary>
        /// The bytes of the answer.
        /// </summary>
        public byte[] Data { get; }

        /// <summary>
        /// The bytes read as UTF-8 text (empty for a picture).
        /// </summary>
        public string Text => Kind == WindowReplyKind.Png ? "" : Encoding.UTF8.GetString(Data);

        /// <summary>
        /// Makes a text answer.
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowReply FromText(string text) => new(WindowReplyKind.Text, Encoding.UTF8.GetBytes(text));

        /// <summary>
        /// Makes a refusal.
        /// </summary>
        /// <param name="why">
        /// Why the request was refused.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowReply FromError(string why) => new(WindowReplyKind.Error, Encoding.UTF8.GetBytes(why));

        /// <summary>
        /// Makes a picture answer.
        /// </summary>
        /// <param name="png">
        /// The PNG file's bytes.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowReply FromPng(byte[] png) => new(WindowReplyKind.Png, png);
    }
}

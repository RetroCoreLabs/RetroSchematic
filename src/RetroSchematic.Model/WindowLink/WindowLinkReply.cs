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
    /// What a window link answer holds: text, a PNG picture, or a refusal.
    /// </summary>
    public enum WindowLinkReplyKind : byte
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
    /// One answer from the running window over the window link (<see cref="WindowLinkServer"/>).
    /// </summary>
    public sealed class WindowLinkReply
    {
        /// <summary>
        /// Creates an answer.
        /// </summary>
        /// <param name="kind">
        /// What the bytes are.
        /// </param>
        /// <param name="data">
        /// The bytes: UTF-8 text for <see cref="WindowLinkReplyKind.Text"/> and
        /// <see cref="WindowLinkReplyKind.Error"/>, the PNG file for <see cref="WindowLinkReplyKind.Png"/>.
        /// </param>
        public WindowLinkReply(WindowLinkReplyKind kind, byte[] data)
        {
            Kind = kind;
            Data = data ?? throw new ArgumentNullException(nameof(data));
        }

        /// <summary>
        /// What the bytes are.
        /// </summary>
        public WindowLinkReplyKind Kind { get; }

        /// <summary>
        /// The bytes of the answer.
        /// </summary>
        public byte[] Data { get; }

        /// <summary>
        /// The bytes read as UTF-8 text (empty for a picture).
        /// </summary>
        public string Text => Kind == WindowLinkReplyKind.Png ? "" : Encoding.UTF8.GetString(Data);

        /// <summary>
        /// Makes a text answer.
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowLinkReply FromText(string text) => new(WindowLinkReplyKind.Text, Encoding.UTF8.GetBytes(text));

        /// <summary>
        /// Makes a refusal.
        /// </summary>
        /// <param name="why">
        /// Why the request was refused.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowLinkReply FromError(string why) => new(WindowLinkReplyKind.Error, Encoding.UTF8.GetBytes(why));

        /// <summary>
        /// Makes a picture answer.
        /// </summary>
        /// <param name="png">
        /// The PNG file's bytes.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static WindowLinkReply FromPng(byte[] png) => new(WindowLinkReplyKind.Png, png);
    }
}

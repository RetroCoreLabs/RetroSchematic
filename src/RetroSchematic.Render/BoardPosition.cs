//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Globalization;

namespace RetroSchematic.Render
{
    /// <summary>
    /// A board position as printed on ND drawings: column number(s) then row letter(s),
    /// e.g. 13D, or 7-8C-D for a chip spanning two columns and two rows.
    /// </summary>
    public readonly struct BoardPosition
    {
        /// <summary>
        /// Create a position.
        /// </summary>
        /// <param name="firstColumn">
        /// First column number.
        /// </param>
        /// <param name="lastColumn">
        /// Last column number.
        /// </param>
        /// <param name="firstRow">
        /// First row, A = 0.
        /// </param>
        /// <param name="lastRow">
        /// Last row, A = 0.
        /// </param>
        public BoardPosition(int firstColumn, int lastColumn, int firstRow, int lastRow)
        {
            FirstColumn = firstColumn;
            LastColumn = lastColumn;
            FirstRow = firstRow;
            LastRow = lastRow;
        }

        /// <summary>
        /// First column number.
        /// </summary>
        public int FirstColumn { get; }

        /// <summary>
        /// Last column number.
        /// </summary>
        public int LastColumn { get; }

        /// <summary>
        /// First row, A = 0.
        /// </summary>
        public int FirstRow { get; }

        /// <summary>
        /// Last row, A = 0.
        /// </summary>
        public int LastRow { get; }

        /// <summary>
        /// Parse "13D" or "7-8C-D".
        /// </summary>
        /// <exception cref="FormatException">
        /// Not a board position.
        /// </exception>
        /// <param name="text">
        /// The position as printed, such as 13D or 7-8C-D.
        /// </param>
        /// <returns>
        /// The columns and rows it covers.
        /// </returns>
        public static BoardPosition Parse(string text)
        {
            if (!TryParse(text, out BoardPosition p))
                throw new FormatException($"\"{text}\" is not a board position (column number then row letter).");
            return p;
        }

        /// <summary>
        /// Reads a board position like <see cref="Parse"/>, but answers false for a reference that
        /// is not one: ND also names parts that have no grid position in their name (LD3, OSC1,
        /// TH1 on card 3207).
        /// </summary>
        /// <param name="text">
        /// The reference.
        /// </param>
        /// <param name="position">
        /// The position, when it is one.
        /// </param>
        /// <returns>
        /// True when the reference is a board position.
        /// </returns>
        public static bool TryParse(string text, out BoardPosition position)
        {
            position = default;
            int i = 0;
            if (!ReadNumber(text, ref i, out int c1))
                return false;
            int c2 = c1;
            if (i < text.Length && text[i] == '-' && i + 1 < text.Length && char.IsAsciiDigit(text[i + 1]))
            {
                i++;
                if (!ReadNumber(text, ref i, out c2))
                    return false;
            }
            if (i >= text.Length || !char.IsAsciiLetterUpper(text[i]))
                return false;
            int r1 = text[i++] - 'A';
            int r2 = r1;
            if (i + 1 < text.Length && text[i] == '-' && char.IsAsciiLetterUpper(text[i + 1]))
            {
                r2 = text[i + 1] - 'A';
                i += 2;
            }
            if (i != text.Length || c1 < 1 || c2 < c1 || r2 < r1)
                return false;
            position = new BoardPosition(c1, c2, r1, r2);
            return true;
        }

        // ASCII digits only (char.IsDigit also takes other scripts' digits, which int parsing
        // refuses); false for no digits or a number too big for an int
        private static bool ReadNumber(string text, ref int i, out int value)
        {
            int start = i;
            while (i < text.Length && char.IsAsciiDigit(text[i]))
                i++;
            value = 0;
            if (i == start)
                return false;
            return int.TryParse(text.AsSpan(start, i - start), NumberStyles.None, CultureInfo.InvariantCulture, out value);
        }
    }
}

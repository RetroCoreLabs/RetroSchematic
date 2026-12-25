//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The card library written as one small text file, so a program that cannot read the library
    /// folder can still list the cards with their numbers and titles.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The web page (RetroSchematic.Browser) gets its files from a web server. A web server gives
    /// no folder listing, and reading every card file only to show its title would mean fetching
    /// the whole library before the first card can be picked. The publish step writes this index
    /// once (the command <c>retroschematic card-index</c>), and the page reads it at its start.
    /// </para>
    /// <para>
    /// The file is plain text. The first line is <see cref="Header"/>. Every other line is one
    /// card: eleven fields with a tab between them, in this order: the card file (its path under
    /// the library folder, written with forward slashes), the machine family, the card number, the
    /// sheet number, the title, the number of drawn pages, the number of parts, the number of
    /// scanned original pages, the number of chip boxes marked on them, how many of those
    /// boxes are not checked yet, and the number of signals that connect a pin. The last five
    /// say how far the card has come
    /// (<see cref="CardEntry.Stage"/>). A tab or a line
    /// break inside a field is written as a space, so a line is always one card.
    /// </para>
    /// </remarks>
    public static class CardIndex
    {
        /// <summary>
        /// The first line of an index file. A file that starts with anything else is not read.
        /// </summary>
        public const string Header = "retroschematic-card-index 3";

        /// <summary>
        /// The number of fields on a card line.
        /// </summary>
        public const int Fields = 11;

        /// <summary>
        /// Writes the cards as index text.
        /// </summary>
        /// <param name="cards">
        /// The cards, as <see cref="CardLibrary.Scan"/> returns them. Their order is kept.
        /// </param>
        /// <param name="libraryFolder">
        /// The library folder the cards were read from. Each card's file is written as its path
        /// under this folder.
        /// </param>
        /// <returns>
        /// The index text, lines ending in a line feed.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// A card's file is not under <paramref name="libraryFolder"/>.
        /// </exception>
        public static string Write(List<CardEntry> cards, string libraryFolder)
        {
            string root = Path.GetFullPath(libraryFolder);
            StringBuilder sb = new();
            sb.Append(Header).Append('\n');
            for (int i = 0; i < cards.Count; i++)
            {
                CardEntry c = cards[i];
                string relative = Path.GetRelativePath(root, Path.GetFullPath(c.File));
                if (relative.StartsWith("..", StringComparison.Ordinal) || Path.IsPathRooted(relative))
                    throw new ArgumentException("The card file " + c.File + " is not under the library folder " + libraryFolder + ".", nameof(cards));
                sb.Append(Clean(relative.Replace('\\', '/'))).Append('\t');
                sb.Append(Clean(c.Family)).Append('\t');
                sb.Append(Clean(c.Number)).Append('\t');
                sb.Append(Clean(c.Id)).Append('\t');
                sb.Append(Clean(c.Title)).Append('\t');
                sb.Append(c.Pages.ToString(CultureInfo.InvariantCulture)).Append('\t');
                sb.Append(c.Parts.ToString(CultureInfo.InvariantCulture)).Append('\t');
                sb.Append(c.Scans.ToString(CultureInfo.InvariantCulture)).Append('\t');
                sb.Append(c.Boxes.ToString(CultureInfo.InvariantCulture)).Append('\t');
                sb.Append(c.BoxesNotChecked.ToString(CultureInfo.InvariantCulture)).Append('\t');
                sb.Append(c.Wired.ToString(CultureInfo.InvariantCulture)).Append('\n');
            }

            return sb.ToString();
        }

        /// <summary>
        /// Reads index text back into card entries.
        /// </summary>
        /// <param name="text">
        /// The text of an index file.
        /// </param>
        /// <returns>
        /// The cards in the order of the file. Each entry's <see cref="CardEntry.File"/> is the
        /// path under the library folder, with forward slashes. The board title and the card facts
        /// are not in the index and are left as they are in a new entry.
        /// </returns>
        /// <exception cref="FormatException">
        /// The first line is not <see cref="Header"/>, or a card line does not have
        /// <see cref="Fields"/> fields, or one of the six counts is not a number. The message names
        /// the line.
        /// </exception>
        public static List<CardEntry> Read(string text)
        {
            List<CardEntry> cards = new();
            ReadOnlySpan<char> rest = text.AsSpan();
            int lineNumber = 0;
            Span<Range> parts = stackalloc Range[Fields + 1];
            while (rest.Length > 0)
            {
                int end = rest.IndexOf('\n');
                ReadOnlySpan<char> line = end < 0 ? rest : rest.Slice(0, end);
                rest = end < 0 ? ReadOnlySpan<char>.Empty : rest.Slice(end + 1);
                if (line.Length > 0 && line[line.Length - 1] == '\r')
                    line = line.Slice(0, line.Length - 1);
                lineNumber++;
                if (lineNumber == 1)
                {
                    if (!line.SequenceEqual(Header.AsSpan()))
                        throw new FormatException("Not a card index: line 1 is not \"" + Header + "\".");
                    continue;
                }

                if (line.Length == 0)
                    continue;
                int count = line.Split(parts, '\t');
                if (count != Fields)
                {
                    throw new FormatException("Card index line " + lineNumber.ToString(CultureInfo.InvariantCulture) + " has "
                        + count.ToString(CultureInfo.InvariantCulture) + " fields, not " + Fields.ToString(CultureInfo.InvariantCulture) + ".");
                }

                if (!int.TryParse(line[parts[5]], NumberStyles.None, CultureInfo.InvariantCulture, out int pages)
                    || !int.TryParse(line[parts[6]], NumberStyles.None, CultureInfo.InvariantCulture, out int partCount)
                    || !int.TryParse(line[parts[7]], NumberStyles.None, CultureInfo.InvariantCulture, out int scans)
                    || !int.TryParse(line[parts[8]], NumberStyles.None, CultureInfo.InvariantCulture, out int boxes)
                    || !int.TryParse(line[parts[9]], NumberStyles.None, CultureInfo.InvariantCulture, out int notChecked)
                    || !int.TryParse(line[parts[10]], NumberStyles.None, CultureInfo.InvariantCulture, out int wired))
                    throw new FormatException("Card index line " + lineNumber.ToString(CultureInfo.InvariantCulture) + ": a count (pages, parts, scans, chip boxes, boxes not checked) is not a number.");
                cards.Add(new CardEntry
                {
                    File = line[parts[0]].ToString(),
                    Family = line[parts[1]].ToString(),
                    Number = line[parts[2]].ToString(),
                    Id = line[parts[3]].ToString(),
                    Title = line[parts[4]].ToString(),
                    Pages = pages,
                    Parts = partCount,
                    Scans = scans,
                    Boxes = boxes,
                    BoxesNotChecked = notChecked,
                    Wired = wired,
                });
            }

            if (lineNumber == 0)
                throw new FormatException("Not a card index: the file is empty.");
            return cards;
        }

        // A tab or a line break inside a field would break the line into the wrong fields: written as a space.
        private static string Clean(string value)
        {
            if (value.AsSpan().IndexOfAny('\t', '\n', '\r') < 0)
                return value;
            return value.Replace('\t', ' ').Replace('\n', ' ').Replace('\r', ' ');
        }
    }
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A line group read as a number (BD = 0o2215), with the bits that are X, Z or not on the card.
    /// </summary>
    public readonly struct SimBusValue
    {
        /// <summary>
        /// Makes a read value.
        /// </summary>
        /// <param name="group">
        /// The group name.
        /// </param>
        /// <param name="width">
        /// How many bits the group has.
        /// </param>
        /// <param name="value">
        /// The known 1 bits.
        /// </param>
        /// <param name="unknown">
        /// The bits that are X.
        /// </param>
        /// <param name="notDriven">
        /// The bits that are Z (nothing drives the line).
        /// </param>
        /// <param name="notOnCard">
        /// The bits whose line the card does not have.
        /// </param>
        public SimBusValue(string group, int width, long value, long unknown, long notDriven, long notOnCard)
        {
            Group = group;
            Width = width;
            Value = value;
            Unknown = unknown;
            NotDriven = notDriven;
            NotOnCard = notOnCard;
        }

        /// <summary>
        /// The group name.
        /// </summary>
        public string Group { get; }

        /// <summary>
        /// How many bits the group has.
        /// </summary>
        public int Width { get; }

        /// <summary>
        /// The bits known to be 1 (X, Z and missing bits count as 0 here).
        /// </summary>
        public long Value { get; }

        /// <summary>
        /// The bits that are X.
        /// </summary>
        public long Unknown { get; }

        /// <summary>
        /// The bits that are Z.
        /// </summary>
        public long NotDriven { get; }

        /// <summary>
        /// The bits whose line the card does not have.
        /// </summary>
        public long NotOnCard { get; }

        /// <summary>
        /// True when every bit the card has is 0 or 1.
        /// </summary>
        public bool AllKnown => Unknown == 0 && NotDriven == 0;

        /// <summary>
        /// The value in words: BD = 0o2215 (0x48D); X bits: 3; Z bits: 8, 9.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public override string ToString()
        {
            StringBuilder sb = new();
            sb.Append(Group).Append(" = ").Append(SimBus.NumberText(Value));
            Bits(sb, "X bits", Unknown);
            Bits(sb, "Z bits (not driven)", NotDriven);
            Bits(sb, "not on this card", NotOnCard);
            if (!AllKnown)
                sb.Append("; the number counts X and Z bits as 0");
            return sb.ToString();
        }

        private static void Bits(StringBuilder sb, string what, long mask)
        {
            if (mask == 0)
                return;
            sb.Append("; ").Append(what).Append(':');
            bool first = true;
            for (int b = 0; b < 63; b++)
            {
                if (((mask >> b) & 1) == 0)
                    continue;
                sb.Append(first ? " " : ", ").Append(b.ToString(CultureInfo.InvariantCulture));
                first = false;
            }
        }
    }
}

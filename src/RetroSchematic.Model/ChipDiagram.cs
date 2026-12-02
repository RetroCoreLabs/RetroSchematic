//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Where the pins of one chip stand in a picture of it: as on the chip's case seen from above,
    /// or by what they are for.
    /// </summary>
    public sealed class ChipDiagram
    {
        /// <summary>
        /// The pins.
        /// </summary>
        public List<DiagramPin> Pins { get; } = new();

        /// <summary>
        /// How many rows the left and right edges have.
        /// </summary>
        public double Rows { get; private set; }

        /// <summary>
        /// True for the case seen from above (it has a notch at the top).
        /// </summary>
        public bool IsPhysical { get; private set; }

        /// <summary>
        /// Which group a pin role belongs to.
        /// </summary>
        /// <param name="role">
        /// The role in the chip file.
        /// </param>
        /// <returns>
        /// The group.
        /// </returns>
        public static PinGroup GroupOf(string role) => role switch
        {
            "input" or "clock" or "enable" => PinGroup.Input,
            "output" => PinGroup.Output,
            "power" or "ground" => PinGroup.Power,
            _ => PinGroup.Other,
        };

        /// <summary>
        /// The chip as its DIP case is seen from above: pin 1 at the top left, down the left side
        /// and up the right side.
        /// </summary>
        /// <param name="chip">
        /// The chip.
        /// </param>
        /// <returns>
        /// The picture, or null when the chip file does not say it is a DIP case that holds the pins.
        /// </returns>
        public static ChipDiagram? Physical(ChipInfo chip)
        {
            int count = DipPins(chip.Package);
            if (count == 0)
                return null;
            ChipPin?[] at = new ChipPin?[count + 1];
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number < 1 || chip.Pins[i].Number > count)
                    return null;
                at[chip.Pins[i].Number] = chip.Pins[i];
            }
            int half = count / 2;
            ChipDiagram d = new() { Rows = half, IsPhysical = true };
            for (int n = 1; n <= count; n++)
            {
                bool left = n <= half;
                d.Pins.Add(new DiagramPin
                {
                    Number = n,
                    Label = at[n]?.Key ?? "",
                    Group = at[n] == null ? PinGroup.Other : GroupOf(at[n]!.Role),
                    Edge = left ? PinEdge.Left : PinEdge.Right,
                    Place = left ? n - 1 : count - n,
                });
            }
            return d;
        }

        /// <summary>
        /// The chip by what its pins are for: inputs at the left (data first, then the control pins
        /// after a gap), outputs at the right, supply and ground under the chip. Each group is
        /// in name order, with numbers in names by size (E2 before E10).
        /// </summary>
        /// <param name="chip">
        /// The chip.
        /// </param>
        /// <returns>
        /// The picture.
        /// </returns>
        public static ChipDiagram Logical(ChipInfo chip)
        {
            List<ChipPin> data = new(), control = new(), other = new(), outputs = new(), supply = new(), ground = new();
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                ChipPin p = chip.Pins[i];
                List<ChipPin> into = GroupOf(p.Role) switch
                {
                    PinGroup.Input => IsControl(p) ? control : data,
                    PinGroup.Output => outputs,
                    PinGroup.Power => p.Role == "ground" ? ground : supply,
                    _ => other,
                };
                into.Add(p);
            }
            ChipDiagram d = new();
            double row = d.AddRun(data, PinEdge.Left, 0);
            row = d.AddRun(control, PinEdge.Left, row > 0 ? row + 0.5 : row);
            row = d.AddRun(other, PinEdge.Left, row > 0 ? row + 0.5 : row);
            d.Rows = Math.Max(Math.Max(row, outputs.Count), 2);
            // the outputs are spread beside the data inputs, so 1Y stands beside 1A and 1B
            outputs.Sort(ByName);
            double span = data.Count >= outputs.Count ? data.Count : d.Rows;
            for (int i = 0; i < outputs.Count; i++)
                d.Add(outputs[i], PinEdge.Right, ((i + 0.5) * span / outputs.Count) - 0.5);
            d.AddRun(ground, PinEdge.Bottom, d.AddRun(supply, PinEdge.Bottom, 0));
            return d;
        }

        private double AddRun(List<ChipPin> pins, PinEdge edge, double from)
        {
            pins.Sort(ByName);
            for (int i = 0; i < pins.Count; i++)
                Add(pins[i], edge, from + i);
            return from + pins.Count;
        }

        private void Add(ChipPin p, PinEdge edge, double place) => Pins.Add(new DiagramPin { Number = p.Number, Label = p.Key, Group = GroupOf(p.Role), Edge = edge, Place = place });

        // clock and enable pins, and inputs with a word for a name (SELECT, CLEAR); data inputs are
        // named with a letter or a letter and a number (1A, D3)
        private static bool IsControl(ChipPin p)
        {
            if (p.Role != "input")
                return true;
            if (p.Name.Length < 3)
                return false;
            for (int i = 0; i < p.Name.Length; i++)
            {
                if (char.IsAsciiDigit(p.Name[i]))
                    return false;
            }
            return true;
        }

        private static int ByName(ChipPin a, ChipPin b)
        {
            int c = Compare(a.Name, b.Name);
            return c != 0 ? c : a.Number.CompareTo(b.Number);
        }

        // text order, with runs of digits compared by size
        private static int Compare(string a, string b)
        {
            int i = 0, j = 0;
            while (i < a.Length && j < b.Length)
            {
                if (char.IsAsciiDigit(a[i]) && char.IsAsciiDigit(b[j]))
                {
                    long x = 0, y = 0;
                    for (; i < a.Length && char.IsAsciiDigit(a[i]); i++)
                        x = (x * 10) + (a[i] - '0');
                    for (; j < b.Length && char.IsAsciiDigit(b[j]); j++)
                        y = (y * 10) + (b[j] - '0');
                    if (x != y)
                        return x.CompareTo(y);
                    continue;
                }
                if (a[i] != b[j])
                    return a[i].CompareTo(b[j]);
                i++;
                j++;
            }
            return (a.Length - i).CompareTo(b.Length - j);
        }

        // the pin count of a DIP case ("DIP-16", "DIP-28 (0.3 inch)"), else 0
        private static int DipPins(string package)
        {
            if (!package.StartsWith("DIP-", StringComparison.Ordinal))
                return 0;
            int end = 4;
            while (end < package.Length && char.IsAsciiDigit(package[end]))
                end++;
            return int.TryParse(package.AsSpan(4, end - 4), NumberStyles.None, CultureInfo.InvariantCulture, out int n) && n % 2 == 0 ? n : 0;
        }
    }
}

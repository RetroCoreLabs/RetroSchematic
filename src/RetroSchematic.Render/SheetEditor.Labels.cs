//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Name labels placed by hand (<c>layout.labels</c>, docs/FORMAT.md): set, clear and look up
    /// the place of one pin's label, and keep the places in step when a pin, a part or a signal
    /// changes. Drawing only; every change is one undo step.
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Puts the name label of a pin at a place of its own: the point where the label starts,
        /// joined to the pin end by a level line and then an upright one. The drawing uses the
        /// place when it is free, else draws the label at its pin and says why
        /// (<see cref="SchematicDrawing.LabelNotes"/>).
        /// </summary>
        /// <param name="pin">
        /// The pin, such as 11D.3 or P.12; it must be on a signal.
        /// </param>
        /// <param name="xMm">
        /// Where the label starts, X, in mm (rounded to whole mm).
        /// </param>
        /// <param name="yMm">
        /// Where the label starts, Y, in mm (rounded to whole mm).
        /// </param>
        /// <exception cref="SheetEditException">
        /// Read-only, or the pin is on no signal.
        /// </exception>
        public void SetLabelPlace(string pin, double xMm, double yMm)
        {
            CheckWritable();
            Net net = NetOf(pin) ?? throw new SheetEditException($"Pin {pin} is not on any signal, so it has no label.");
            if (!double.IsFinite(xMm) || !double.IsFinite(yMm))
                throw new SheetEditException("A label place needs two numbers.");
            Snapshot();
            net = NetOf(pin)!;
            Netlist.Layout ??= new SheetLayoutSection();
            Netlist.Layout.Labels ??= new List<LabelPlace>();
            LabelPlace? l = LabelPlaceOf(pin);
            if (l == null)
            {
                l = new LabelPlace { Pin = pin };
                Netlist.Layout.Labels.Add(l);
            }
            l.Net = net.Name;
            l.Active = net.Active;
            l.X = Math.Round(xMm, MidpointRounding.AwayFromZero);
            l.Y = Math.Round(yMm, MidpointRounding.AwayFromZero);
            Done();
        }

        /// <summary>
        /// Lets a pin's label be drawn at its pin again (drops its place set by hand).
        /// </summary>
        /// <param name="pin">
        /// The pin.
        /// </param>
        /// <exception cref="SheetEditException">
        /// Read-only, or the label has no place of its own.
        /// </exception>
        public void ClearLabelPlace(string pin)
        {
            CheckWritable();
            if (LabelPlaceOf(pin) == null)
                throw new SheetEditException($"The label of pin {pin} has no place of its own.");
            Snapshot();
            RemoveLabel(pin);
            Done();
        }

        /// <summary>
        /// The place set by hand for a pin's label on the level shown, or null.
        /// </summary>
        /// <param name="pin">
        /// The pin.
        /// </param>
        /// <returns>
        /// The entry of <c>layout.labels</c>, or null.
        /// </returns>
        public LabelPlace? LabelPlaceOf(string pin)
        {
            List<LabelPlace>? list = Netlist.Layout?.Labels;
            for (int i = 0; list != null && i < list.Count; i++)
            {
                if (list[i].Pin == pin)
                    return list[i];
            }
            return null;
        }

        // drops the label place of one pin
        private void RemoveLabel(string pin)
        {
            List<LabelPlace>? list = Netlist.Layout?.Labels;
            for (int i = list == null ? -1 : list.Count - 1; i >= 0; i--)
            {
                if (list![i].Pin == pin)
                    list.RemoveAt(i);
            }
            TidyLayout();
        }

        // drops the label places of every pin of a part (P.12 and 11D.3 alike: "part." first)
        private void RemoveLabelsOfPart(string reference)
        {
            List<LabelPlace>? list = Netlist.Layout?.Labels;
            for (int i = list == null ? -1 : list.Count - 1; i >= 0; i--)
            {
                string at = list![i].Pin;
                if (at.StartsWith(reference + ".", StringComparison.Ordinal) && at.LastIndexOf('.') == reference.Length)
                    list.RemoveAt(i);
            }
            TidyLayout();
        }

        // drops the label places that name a signal
        private void RemoveLabelsOfNet(Net net)
        {
            List<LabelPlace>? list = Netlist.Layout?.Labels;
            for (int i = list == null ? -1 : list.Count - 1; i >= 0; i--)
            {
                if (Names(list![i].Net, list[i].Active, net))
                    list.RemoveAt(i);
            }
            TidyLayout();
        }

        // a renamed part: its pins' label places follow the new name
        private void RenameLabelPins(string reference, string to)
        {
            List<LabelPlace>? list = Netlist.Layout?.Labels;
            for (int i = 0; list != null && i < list.Count; i++)
            {
                string at = list[i].Pin;
                if (at.StartsWith(reference + ".", StringComparison.Ordinal) && at.LastIndexOf('.') == reference.Length)
                    list[i].Pin = to + at.Substring(reference.Length);
            }
        }

        // true when a stored name and level (null: the first signal of that name, as the reader
        // takes it) name this signal
        private bool Names(string name, ActiveLevel? active, Net net)
        {
            if (name != net.Name)
                return false;
            return active != null ? active == net.Active : FindNet(name) == net;
        }

        // a layout section left with nothing in it is not written
        private void TidyLayout()
        {
            SheetLayoutSection? l = Netlist.Layout;
            if (l == null)
                return;
            if (l.Labels != null && l.Labels.Count == 0)
                l.Labels = null;
            if (l.Wires.Count == 0 && l.Buses == null && l.Blocks == null && l.Labels == null)
                Netlist.Layout = null;
        }
    }
}

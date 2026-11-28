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
    /// The whole card on one plane: every block that holds chips is drawn as it is on its own
    /// (all of it, no pages), moved into place inside a labelled frame, and the frames are
    /// packed in rows. A hidden block is folded into a small dashed box with its port names.
    /// </summary>
    /// <remarks>
    /// Decided 2026-11-28 (docs/PLAN.md, "Whole-card view"):
    ///  - blocks as framed areas, each laid out as on its own page;
    ///  - a hidden block folds into a small box that keeps its port names, so nothing moves.
    /// Not done yet: wires between the frames (each block still names its port signals at its
    /// edge), and a stored offset per block (the frames are packed in a fixed order).
    /// <para>
    /// Every name a block brings onto the plane carries that block: an owner <c>part:14D</c>
    /// inside block LO_SCSI becomes <c>part:LO_SCSI/14D</c>, a pin key <c>14D.3</c> becomes
    /// <c>LO_SCSI/14D.3</c>, and so on for gates, signals, buses, instances, ports and
    /// connectors. So a pick tells which block it came from, and a chip used in two blocks
    /// (14D on card 3207) is two different picks. <see cref="Qualify"/> makes such a name.
    /// </para>
    /// </remarks>
    public static class CardPlane
    {
        /// <summary>
        /// The space between two frames, in drawing units.
        /// </summary>
        public const double Gap = 60;

        /// <summary>
        /// The height of a frame's header band.
        /// </summary>
        public const double HeaderHeight = 26;

        // the font size of a frame's name and of a folded block's port list
        private const double NameFont = 16;
        private const double PortFont = 9;

        /// <summary>
        /// The owner prefix of a frame's on/off switch: a click on an owner
        /// <c>blockswitch:NAME</c> shows or hides block NAME.
        /// </summary>
        public const string SwitchOwner = "blockswitch:";

        // the size of the on/off switch in a frame's top right corner
        private const double SwitchSize = 18;

        // ports in one column of a folded block, and the width of a column
        private const int PortsPerColumn = 24;
        private const double PortColumnWidth = 110;

        /// <summary>
        /// The blocks of a card that hold chips, in the order they are reached from the top
        /// level (depth first, in instance order); each block once.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <returns>
        /// The blocks.
        /// </returns>
        public static List<BlockDefinition> Areas(Netlist root)
        {
            List<BlockDefinition> found = new();
            HashSet<string> seen = new(StringComparer.Ordinal);
            Walk(root, root.Instances, found, seen);
            return found;
        }

        /// <summary>
        /// An owner name from a block's own drawing as it is on the plane: the block's name and a
        /// slash go after the kind (<c>part:14D</c> in LO_SCSI gives <c>part:LO_SCSI/14D</c>).
        /// An empty owner stays empty.
        /// </summary>
        /// <param name="block">
        /// The block the drawing step comes from.
        /// </param>
        /// <param name="owner">
        /// The owner name in the block's own drawing.
        /// </param>
        /// <returns>
        /// The owner name on the plane.
        /// </returns>
        public static string Qualify(string block, string owner)
        {
            int colon = owner.IndexOf(':');
            if (owner.Length == 0 || colon < 0)
                return owner;
            return string.Concat(owner.AsSpan(0, colon + 1), block, "/", owner.AsSpan(colon + 1));
        }

        /// <summary>
        /// The instance names from the top level down to a block, along the same way
        /// <see cref="Areas"/> first reaches it (depth first, in instance order).
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="block">
        /// The block's name.
        /// </param>
        /// <returns>
        /// The instance names, or null when no instance reaches the block.
        /// </returns>
        public static List<string>? PathTo(Netlist root, string block)
        {
            List<string> path = new();
            HashSet<string> seen = new(StringComparer.Ordinal);
            return Find(root, root.Instances, block, path, seen) ? path : null;
        }

        /// <summary>
        /// Draws the whole card on one plane.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="style">
        /// The symbol style.
        /// </param>
        /// <param name="options">
        /// The layout options; the page settings are ignored (each block is drawn whole).
        /// </param>
        /// <param name="hidden">
        /// Names of the blocks folded into a small box, or null to show every block.
        /// </param>
        /// <returns>
        /// The drawing; <see cref="SchematicDrawing.InstanceFrames"/> holds each block's frame
        /// by block name.
        /// </returns>
        public static SchematicDrawing Build(Netlist root, SymbolStyle style, LayoutOptions options, ISet<string>? hidden)
        {
            List<BlockDefinition> areas = Areas(root);
            LayoutOptions each = options.Copy();
            each.Pages = null;
            each.Page = 0;

            // draw each block on its own first, to know its size. A hidden block is measured
            // too: its slot keeps the full size, so folding it moves no other block.
            SchematicDrawing?[] drawings = new SchematicDrawing?[areas.Count];
            double[] widths = new double[areas.Count];
            double[] heights = new double[areas.Count];
            double total = 0;
            for (int i = 0; i < areas.Count; i++)
            {
                SchematicDrawing d = SheetLayout.Build(Hierarchy.ViewOf(root, areas[i]), style, each);
                if (hidden == null || !hidden.Contains(areas[i].Name))
                    drawings[i] = d;
                widths[i] = d.Width;
                heights[i] = d.Height + HeaderHeight;
                total += (widths[i] + Gap) * (heights[i] + Gap);
            }

            // pack the frames in rows, about as wide as the plane is tall
            double rowLimit = Math.Max(800, Math.Sqrt(total) * 1.4);
            double[] xs = new double[areas.Count];
            double[] ys = new double[areas.Count];
            double x = Gap, y = Gap, rowHeight = 0, width = Gap;
            for (int i = 0; i < areas.Count; i++)
            {
                if (x > Gap && x + widths[i] > rowLimit)
                {
                    x = Gap;
                    y += rowHeight + Gap;
                    rowHeight = 0;
                }
                xs[i] = x;
                ys[i] = y;
                x += widths[i] + Gap;
                rowHeight = Math.Max(rowHeight, heights[i]);
                width = Math.Max(width, x);
            }

            SchematicDrawing plane = new(width, y + rowHeight + Gap) { NameStyle = options.NameStyle };
            for (int i = 0; i < areas.Count; i++)
            {
                string owner = "block:" + areas[i].Name;
                SchematicDrawing? d = drawings[i];
                if (d == null)
                {
                    // folded: a small box at the top left of the block's slot, its ports in columns
                    int columns = Math.Max(1, (areas[i].Ports.Count + PortsPerColumn - 1) / PortsPerColumn);
                    int rows = Math.Min(areas[i].Ports.Count, PortsPerColumn);
                    widths[i] = Math.Min(widths[i], Math.Max(160, (columns * PortColumnWidth) + 16));
                    heights[i] = Math.Min(heights[i], HeaderHeight + 12 + (rows * (PortFont + 3)));
                }
                plane.InstanceFrames[areas[i].Name] = new PartFrame(xs[i], ys[i], widths[i], heights[i]);
                plane.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = owner });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Rect, Role = DrawRole.PartOutline, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i], Y1 = ys[i], X2 = widths[i], Y2 = heights[i], Dashed = d == null,
                });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Rect, Role = DrawRole.BlockHeader, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i], Y1 = ys[i], X2 = widths[i], Y2 = HeaderHeight,
                });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Text, Role = DrawRole.PartLabel, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i] + 8, Y1 = ys[i] + HeaderHeight - 7, Text = areas[i].Name, FontSize = NameFont, Bold = true,
                });
                plane.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
                AddSwitch(plane, areas[i].Name, xs[i] + widths[i] - SwitchSize - 5, ys[i] + ((HeaderHeight - SwitchSize) / 2), d != null);
                if (d == null)
                    AddPortList(plane, areas[i], xs[i], ys[i] + HeaderHeight, owner);
                else
                    AddShifted(plane, d, areas[i].Name, xs[i], ys[i] + HeaderHeight);
            }
            return plane;
        }

        // the blocks below one level, depth first; a block with chips is an area
        private static void Walk(Netlist root, List<BlockInstance>? instances, List<BlockDefinition> found, HashSet<string> seen)
        {
            if (instances == null)
                return;
            for (int i = 0; i < instances.Count; i++)
            {
                BlockDefinition? b = Hierarchy.FindBlock(root, instances[i].Block);
                if (b == null || !seen.Add(b.Name))
                    continue;
                if (b.Parts.Count > 0)
                    found.Add(b);
                Walk(root, b.Instances, found, seen);
            }
        }

        // the same walk as Walk, keeping the instance names on the way down to the block
        private static bool Find(Netlist root, List<BlockInstance>? instances, string block, List<string> path, HashSet<string> seen)
        {
            if (instances == null)
                return false;
            for (int i = 0; i < instances.Count; i++)
            {
                BlockDefinition? b = Hierarchy.FindBlock(root, instances[i].Block);
                if (b == null || !seen.Add(b.Name))
                    continue;
                path.Add(instances[i].Name);
                if (b.Name == block || Find(root, b.Instances, block, path, seen))
                    return true;
                path.RemoveAt(path.Count - 1);
            }
            return false;
        }

        // the on/off switch in a frame's corner: a box with a tick (shown) or a dash (hidden);
        // the mark is a text so a click anywhere on it finds the switch before the header
        private static void AddSwitch(SchematicDrawing plane, string block, double left, double top, bool shown)
        {
            string owner = SwitchOwner + block;
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.Symbol, Confidence = Confidence.Read, Owner = owner,
                X1 = left, Y1 = top, X2 = SwitchSize, Y2 = SwitchSize,
            });
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Text, Role = DrawRole.PartLabel, Confidence = Confidence.Read, Owner = owner,
                X1 = left + (SwitchSize / 2), Y1 = top + SwitchSize - 4, Text = shown ? "✓" : "–",
                FontSize = SwitchSize - 2, Bold = true, Anchor = TextAnchor.Middle,
            });
        }

        // a folded block: its port names in columns under the header
        private static void AddPortList(SchematicDrawing plane, BlockDefinition block, double left, double top, string owner)
        {
            for (int p = 0; p < block.Ports.Count; p++)
            {
                int column = p / PortsPerColumn, row = p % PortsPerColumn;
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Text, Role = DrawRole.PinName, Confidence = Confidence.Read, Owner = owner,
                    X1 = left + 8 + (column * PortColumnWidth), Y1 = top + 6 + ((row + 1) * (PortFont + 3)),
                    Text = block.Ports[p].Name, FontSize = PortFont,
                });
            }
        }

        // one block's drawing moved by (dx, dy): its steps (without its own title line), its pin
        // points and its frames. Every owner and every key gets the block's name (BLOCK/key), so
        // a chip whose gates are drawn in two blocks (14D on card 3207) is two things here.
        private static void AddShifted(SchematicDrawing plane, SchematicDrawing d, string block, double dx, double dy)
        {
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (it.Role == DrawRole.Title)
                    continue;
                DrawItem c = it.Clone();
                c.Owner = Qualify(block, c.Owner);
                c.X1 += dx;
                c.Y1 += dy;
                // a line's second point is a point; a rectangle's is its size, a circle's its radius
                if (c.Kind == DrawKind.Line)
                {
                    c.X2 += dx;
                    c.Y2 += dy;
                }
                if (c.Path != null)
                {
                    PathSegment[] moved = new PathSegment[c.Path.Length];
                    for (int k = 0; k < moved.Length; k++)
                    {
                        PathSegment s = c.Path[k];
                        // only a curve's CX, CY is a point; an arc's CX is its radius and stays
                        moved[k] = s.Op == PathOp.QuadTo
                            ? new PathSegment(s.Op, s.X + dx, s.Y + dy, s.CX + dx, s.CY + dy)
                            : new PathSegment(s.Op, s.X + dx, s.Y + dy, s.CX, s.CY);
                    }
                    c.Path = moved;
                }
                plane.Items.Add(c);
            }
            // dictionaries with string keys have no index to walk, so foreach is used here
            foreach (KeyValuePair<string, DrawPoint> p in d.Pins)
            {
                plane.Pins[block + "/" + p.Key] = new DrawPoint(p.Value.X + dx, p.Value.Y + dy);
            }
            foreach (KeyValuePair<string, PartFrame> f in d.Frames)
            {
                plane.Frames[block + "/" + f.Key] = new PartFrame(f.Value.X + dx, f.Value.Y + dy, f.Value.Width, f.Value.Height);
            }
            foreach (KeyValuePair<string, PartFrame> f in d.ConnectorFrames)
            {
                plane.ConnectorFrames[block + "/" + f.Key] = new PartFrame(f.Value.X + dx, f.Value.Y + dy, f.Value.Width, f.Value.Height);
            }
        }
    }
}

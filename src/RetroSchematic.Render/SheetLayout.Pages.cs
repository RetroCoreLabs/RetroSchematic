//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Text;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Drawing one page of a card with pages: the page's own parts, and the off-page markers.
    /// </summary>
    public static partial class SheetLayout
    {
        /// <summary>
        /// The owner prefix of an off-page marker: "offpage:" and the signal's key. Clicking one
        /// goes to the next page the signal is on.
        /// </summary>
        public const string OffPageOwner = "offpage:";

        /// <summary>
        /// A view of the card that holds only one drawn page's parts, gates, instances and the
        /// wire and bus paths stored for its card page. The signals are the card's own objects
        /// (card-wide, with every pin): a signal with a pin that is not drawn here gets labels,
        /// never a wire, and its labels get off-page markers.
        /// </summary>
        /// <param name="netlist">
        /// The card (top level).
        /// </param>
        /// <param name="page">
        /// The drawn page.
        /// </param>
        /// <returns>
        /// The view; the card itself is not changed.
        /// </returns>
        private static Netlist PageView(Netlist netlist, DrawnPage page)
        {
            List<Part> parts = new();
            for (int i = 0; i < netlist.Parts.Count; i++)
            {
                if (page.Parts.Contains(netlist.Parts[i].Ref))
                    parts.Add(netlist.Parts[i]);
            }
            List<Gate> gates = new();
            for (int i = 0; i < netlist.Gates.Count; i++)
            {
                if (page.Parts.Contains(netlist.Gates[i].Part))
                    gates.Add(netlist.Gates[i]);
            }
            List<BlockInstance>? instances = null;
            for (int i = 0; netlist.Instances != null && i < netlist.Instances.Count; i++)
            {
                if (page.Instances.Contains(netlist.Instances[i].Name))
                    (instances ??= new List<BlockInstance>()).Add(netlist.Instances[i]);
            }
            string first = netlist.Pages![0].Id;
            SheetLayoutSection? layout = null;
            if (netlist.Layout != null)
            {
                layout = new SheetLayoutSection();
                for (int i = 0; i < netlist.Layout.Wires.Count; i++)
                {
                    if ((netlist.Layout.Wires[i].Page ?? first) == page.CardPage)
                        layout.Wires.Add(netlist.Layout.Wires[i]);
                }
                for (int i = 0; netlist.Layout.Buses != null && i < netlist.Layout.Buses.Count; i++)
                {
                    // a bus of this card page, and only when a member of it has a pin drawn on
                    // this drawn page: a split page draws no empty bus bar
                    BusLine bus = netlist.Layout.Buses[i];
                    if ((bus.Page ?? first) == page.CardPage && HasMemberHere(netlist, bus, page))
                        (layout.Buses ??= new List<BusLine>()).Add(bus);
                }
                // a label place belongs to its pin, and a pin is drawn on its part's page: only
                // the places of pins drawn on this page
                for (int i = 0; netlist.Layout.Labels != null && i < netlist.Layout.Labels.Count; i++)
                {
                    LabelPlace l = netlist.Layout.Labels[i];
                    int dot = l.Pin.LastIndexOf('.');
                    string owner = dot < 0 ? l.Pin : l.Pin.Substring(0, dot);
                    if (page.Parts.Contains(owner) || page.Connectors.Contains(owner) || page.Instances.Contains(owner.Split(':')[0]))
                        (layout.Labels ??= new List<LabelPlace>()).Add(l);
                }
            }
            return new Netlist
            {
                Format = netlist.Format,
                FormatVersion = netlist.FormatVersion,
                Sheet = netlist.Sheet,
                Parts = parts,
                Gates = gates,
                Nets = netlist.Nets,
                Layout = layout,
                Connectors = netlist.Connectors,
                Board = netlist.Board,
                Pcb = netlist.Pcb,
                Sources = netlist.Sources,
                Photos = netlist.Photos,
                Switches = netlist.Switches,
                Display = netlist.Display,
                Blocks = netlist.Blocks,
                Instances = instances,
                Pages = netlist.Pages,
                PageLayout = netlist.PageLayout,
            };
        }

        // true when a member of a bus has a pin drawn on a page (a part, a connector box or an
        // instance port end there)
        private static bool HasMemberHere(Netlist netlist, BusLine bus, DrawnPage page)
        {
            for (int m = 0; m < bus.Members.Count; m++)
            {
                Net? net = FindMember(netlist, bus.Members[m]);
                for (int j = 0; net != null && j < net.Pins.Count; j++)
                {
                    string at = net.Pins[j].At;
                    int dot = at.LastIndexOf('.');
                    string owner = dot < 0 ? at : at.Substring(0, dot);
                    int colon = owner.IndexOf(':');
                    if (page.Parts.Contains(owner) || page.Connectors.Contains(owner) || (colon > 0 && page.Instances.Contains(owner.Substring(0, colon))))
                        return true;
                }
                // a member joined to a port of an instance on this page (a bus port has no pin end)
                for (int i = 0; net != null && netlist.Instances != null && i < netlist.Instances.Count; i++)
                {
                    BlockInstance inst = netlist.Instances[i];
                    if (!page.Instances.Contains(inst.Name))
                        continue;
                    for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
                    {
                        for (int k = 0; k < inst.Connections[c].Nets.Count; k++)
                        {
                            SignalRef r = inst.Connections[c].Nets[k];
                            if (r.Net == net.Name && (r.Active == null || r.Active == net.Active))
                                return true;
                        }
                    }
                }
            }
            return false;
        }

        /// <summary>
        /// The off-page marker after a signal's label: a small box naming the other drawn pages
        /// the signal is on ("p. 2, 3"), the way a hand-drawn schematic writes the sheet a line
        /// goes on to. Nothing is drawn for a signal that is on this page only.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="p">
        /// The labelled pin.
        /// </param>
        /// <param name="pages">
        /// The card's drawn pages.
        /// </param>
        /// <param name="pageNo">
        /// The page being drawn.
        /// </param>
        /// <param name="start">
        /// Where the pin's label starts (its pin end, or a place set by hand).
        /// </param>
        private static void DrawOffPage(SchematicDrawing d, PinPlan p, PageSet pages, int pageNo, DrawPoint start)
        {
            Net net = p.Net!;
            string text = OffPageText(net, pages, pageNo, out List<string> ids);
            if (ids.Count == 0)
                return;
            string key = NetKey(net);
            d.OffPage[key] = ids;
            string owner = OffPageOwner + key;
            double x = start.X + (p.Side * LabelOffset);
            double nameEnd = p.Side < 0 ? x - Diamond - 3 - NameWidth(net, d.NameStyle) : x + Diamond + 3 + NameWidth(net, d.NameStyle);
            double size = PinFont;
            double w = MarkerTextWidth(text);
            double left = p.Side < 0 ? nameEnd - MarkerGap - w - 4 : nameEnd + MarkerGap;
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect,
                Role = DrawRole.OffPage,
                Confidence = Confidence.Read,
                Owner = owner,
                X1 = left,
                Y1 = start.Y - size + 1,
                X2 = w + 4,
                Y2 = size + 3,
            });
            Text(d, DrawRole.OffPage, Confidence.Read, owner, left + 2, start.Y + 3, text, size, TextAnchor.Start);
        }

        // the gap between a label's name and its off-page marker
        private const double MarkerGap = 5;

        // the width of a marker's text, as DrawOffPage draws it
        private static double MarkerTextWidth(string text) => 0.6 * PinFont * text.Length;

        // the marker text of a signal on a page ("p. 2, 3"), and the ids of the other drawn
        // pages it is on (empty when it is on this page only)
        private static string OffPageText(Net net, PageSet pages, int pageNo, out List<string> ids)
        {
            List<int> on = pages.PagesOf(net);
            StringBuilder text = new("p. ");
            ids = new List<string>();
            for (int i = 0; i < on.Count; i++)
            {
                if (on[i] == pageNo)
                    continue;
                if (ids.Count > 0)
                    text.Append(", ");
                text.Append(pages.Pages[on[i]].Id);
                ids.Add(pages.Pages[on[i]].Id);
            }
            return text.ToString();
        }

        // before routing: for every labelled signal that gets an off-page marker here, the room
        // the marker takes past the name, so the router keeps it free with the label's room
        private static void MeasureMarkers(SchematicDrawing d, Dictionary<string, PinPlan> pinPlans, PageSet pages, int pageNo)
        {
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PinPlan> kv in pinPlans)
            {
                Net? net = kv.Value.Net;
                if (net == null || SupplyNets.IsSupply(net.Name) || d.MarkerRooms.ContainsKey(net))
                    continue;
                string text = OffPageText(net, pages, pageNo, out List<string> ids);
                if (ids.Count > 0)
                    d.MarkerRooms[net] = MarkerGap + MarkerTextWidth(text) + 4;
            }
        }
    }
}
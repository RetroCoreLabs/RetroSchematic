//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The open items of cards with pages (docs/PLAN.md, "Cards with pages"): off-page markers
    /// clear of other wires, buses only where they have members, a connector box per page, the
    /// split's chip limit, and the title inside Fit to window.
    /// </summary>
    [TestFixture]
    public class PageOpenItemsTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        private static ChipCatalog Catalog() => new(ChipCatalog.Find(Sheet2A50)!);

        // every drawn page of 2A50 split at a limit
        private static List<SchematicDrawing> SplitPages(Netlist n, int limit, out PageSet set)
        {
            set = PageSet.Of(n, PageLayoutMode.Split, limit);
            ChipCatalog cat = Catalog();
            List<SchematicDrawing> list = new();
            for (int p = 0; p < set.Pages.Count; p++)
                list.Add(SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = cat, Pages = set, Page = p }));
            return list;
        }

        [Test]
        public void AnOffPageMarker_LiesOnNoOtherSignalsWire()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            List<string> hits = new();
            int markers = 0;
            List<SchematicDrawing> pages = SplitPages(n, 16, out PageSet set);
            for (int p = 0; p < pages.Count; p++)
            {
                List<DrawItem> items = pages[p].Items;
                for (int i = 0; i < items.Count; i++)
                {
                    DrawItem m = items[i];
                    if (m.Role != DrawRole.OffPage || m.Kind != DrawKind.Rect)
                        continue;
                    markers++;
                    string key = m.Owner.Substring(SheetLayout.OffPageOwner.Length);
                    for (int k = 0; k < items.Count; k++)
                    {
                        DrawItem w = items[k];
                        if (w.Role != DrawRole.Wire || w.Owner == "net:" + key)
                            continue;
                        if (Crosses(w, m.X1, m.Y1, m.X1 + m.X2, m.Y1 + m.Y2))
                            hits.Add("page " + set.Pages[p].Id + ": " + key + " marker under " + w.Owner);
                    }
                }
            }
            Assert.That(markers, Is.GreaterThan(100));
            Assert.That(hits, Is.Empty);
        }

        [TestCase(12)]
        [TestCase(16)]
        [TestCase(20)]
        public void ABus_IsDrawnOnlyOnAPageWithAMemberOnIt(int limit)
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            Assert.That(n.Layout!.Buses, Is.Not.Null.And.Count.GreaterThan(0), "2A50 has its BD buses");
            List<SchematicDrawing> pages = SplitPages(n, limit, out PageSet set);
            int drawn = 0;
            for (int p = 0; p < pages.Count; p++)
            {
                DrawnPage page = set.Pages[p];
                for (int b = 0; b < n.Layout.Buses!.Count; b++)
                {
                    BusLine bus = n.Layout.Buses[b];
                    bool member = false;
                    for (int m = 0; m < bus.Members.Count; m++)
                    {
                        Net? net = SheetLayout.FindMember(n, bus.Members[m]);
                        for (int j = 0; net != null && j < net.Pins.Count; j++)
                            member |= page.Parts.Contains(net.Pins[j].PartRef) || page.Connectors.Contains(net.Pins[j].PartRef);
                    }
                    bool bar = false;
                    for (int i = 0; i < pages[p].Items.Count && !bar; i++)
                        bar = pages[p].Items[i].Role == DrawRole.Bus && pages[p].Items[i].Owner == "bus:" + bus.Name;
                    // with a member here the bus is drawn, or the drawing says why not
                    bool told = false;
                    for (int i = 0; i < pages[p].BusProblems.Count && !told; i++)
                        told = pages[p].BusProblems[i].StartsWith(bus.Name + ": ", System.StringComparison.Ordinal) && pages[p].BusProblems[i].Contains("not drawn");
                    Assert.That(member ? bar || told : !bar, Is.True, "page " + page.Id + ", bus " + bus.Name + (member ? " has members" : " has none"));
                    if (bar)
                        drawn++;
                }
            }
            Assert.That(drawn, Is.GreaterThan(0), "a bus is still drawn where it has members");
        }

        [Test]
        public void OnASplitPage_ABus_IsRoutedAgainToFitThatPage()
        {
            // B18: the card page's stored path is never used on a split page; BD_1 used to be
            // missing on pages 1.1 and 1.3 because that path ran through a chip or off the grid
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            List<SchematicDrawing> pages = SplitPages(n, 16, out PageSet set);
            List<string> seen = new();
            for (int p = 0; p < pages.Count; p++)
            {
                Assert.That(pages[p].OnSplitPage, Is.EqualTo(set.Pages[p].Id != set.Pages[p].CardPage), "page " + set.Pages[p].Id);
                for (int i = 0; i < pages[p].BusProblems.Count; i++)
                {
                    Assert.That(pages[p].BusProblems[i], Does.Not.Contain("stored path"), "page " + set.Pages[p].Id);
                    seen.Add(set.Pages[p].Id + " " + pages[p].BusProblems[i]);
                }
            }
            for (int p = 0; p < pages.Count; p++)
            {
                // on 1.3 BD_1 has one chip pin only, so it needs no bus line there
                if (set.Pages[p].Id == "1.1")
                    Assert.That(pages[p].BusPaths.ContainsKey("BD_1"), Is.True, "BD_1 is drawn on page " + set.Pages[p].Id + "; " + string.Join(" | ", seen));
            }
        }

        [Test]
        public void TheSplit_KeepsTheLimit_AndLeavesNoOneChipPageThatFitsElsewhere()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            for (int limit = 4; limit <= 24; limit++)
            {
                PageSet set = PageSet.Of(n, PageLayoutMode.Split, limit);
                Assert.That(set.Notes, Is.Empty, "limit " + limit + ": no group on 2A50 is over it");
                int[] chips = new int[set.Pages.Count];
                for (int p = 0; p < chips.Length; p++)
                {
                    chips[p] = Chips(n, set.Pages[p]);
                    Assert.That(chips[p], Is.LessThanOrEqualTo(limit), "limit " + limit + ", page " + set.Pages[p].Id);
                }
                for (int p = 0; p < chips.Length; p++)
                {
                    for (int q = 0; chips[p] == 1 && q < chips.Length; q++)
                        Assert.That(q == p || chips[q] + 1 > limit, Is.True, "limit " + limit + ": the one chip on page " + set.Pages[p].Id + " fits on page " + set.Pages[q].Id);
                }
            }
            // the measured pages (2026-11-29; before: 13 12 14 1, 17 12 11, 27 13)
            Assert.That(Sizes(n, 12), Is.EqualTo(new[] { 12, 12, 12, 4 }));
            Assert.That(Sizes(n, 16), Is.EqualTo(new[] { 16, 13, 11 }));
            Assert.That(Sizes(n, 20), Is.EqualTo(new[] { 20, 20 }));
        }

        [Test]
        public void AGroupTheSplitKeepsWhole_ThatIsOverTheLimit_IsNamedInANote()
        {
            // the four 74153 status multiplexers 3D, 3E, 5D, 5E share their select lines: one
            // group of four, kept whole, more than a limit of 3
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            List<string> notes = new();
            PageSet.Split(n, n.Parts, 3, notes);
            bool named = false;
            for (int i = 0; i < notes.Count && !named; i++)
                named = notes[i].StartsWith("4 chips are kept together", System.StringComparison.Ordinal) && notes[i].Contains("3D") && notes[i].Contains("limit of 3");
            Assert.That(named, Is.True, string.Join("\n", notes));
            Assert.That(PageSet.Of(n, PageLayoutMode.Split, 3).Notes, Is.EqualTo(notes));
            // the CLI's pages command and the MCP tool page_stats say so too
            Assert.That(PageStats.ReportBoth(n, Catalog(), 3), Does.Contain("note: 4 chips are kept together"));
        }

        private static int[] Sizes(Netlist n, int limit)
        {
            PageSet set = PageSet.Of(n, PageLayoutMode.Split, limit);
            int[] sizes = new int[set.Pages.Count];
            for (int p = 0; p < sizes.Length; p++)
                sizes[p] = Chips(n, set.Pages[p]);
            return sizes;
        }

        [Test]
        public void ThePagesTitle_LiesInsideTheDrawing_SoFitToWindowShowsIt()
        {
            // Fit to window scales the drawing's width and height into the window
            // (SchematicCanvas.FitToWindow), so the title must lie inside them
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            // a small page: two chips of the card on a page of their own, with a long title
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), Catalog()) { ReadOnly = false };
            string p2 = e.AddPage("The address decoder of the card, with its comparator and its decoder", null, "2A50/2");
            e.SetPartPage("13E", p2);
            e.SetPartPage("13D", p2);
            List<SchematicDrawing> all = SplitPages(n, 16, out _);
            PageSet two = PageSet.Of(e.Root);
            all.Add(SheetLayout.Build(e.Root, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog, Pages = two, Page = 1 }));
            all.Add(SheetLayout.Build(e.Root, SymbolStyle.Modern, new LayoutOptions { Catalog = e.Catalog, Pages = two, Page = 1 }));
            int titles = 0;
            for (int k = 0; k < all.Count; k++)
            {
                for (int i = 0; i < all[k].Items.Count; i++)
                {
                    DrawItem it = all[k].Items[i];
                    if (it.Role != DrawRole.Title || it.Kind != DrawKind.Text)
                        continue;
                    titles++;
                    SchematicDrawing.Bounds(it, out double l, out double t, out _, out _);
                    double right = it.X1 + SheetLayout.TextWidth(it.Text, "", it.FontSize);
                    Assert.That(l >= 0 && t >= 0 && right <= all[k].Width, Is.True, it.Text + " ends at " + right + ", the drawing is " + all[k].Width + " wide");
                }
            }
            Assert.That(titles, Is.EqualTo(all.Count));
        }

        [Test]
        public void AConnectorWithPinsOnTwoPages_HasABoxOnEach_WithThatPagesPinsOnly()
        {
            // the address decoder (13E, 13D) on a page of its own: the backplane address lines
            // it compares come from connector P, which serves page 1 too
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), Catalog()) { ReadOnly = false };
            string p2 = e.AddPage("Address decoder", null, "2A50/2");
            e.SetPartPage("13E", p2);
            e.SetPartPage("13D", p2);
            Netlist n = e.Root;
            PageSet set = PageSet.Of(n);
            Assert.That(set.Pages[0].Connectors.Contains("P") && set.Pages[1].Connectors.Contains("P"), Is.True, "a P box on both pages");
            SchematicDrawing[] drawn =
            {
                SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog, Pages = set, Page = 0 }),
                SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog, Pages = set, Page = 1 }),
            };
            Assert.That(drawn[1].ConnectorFrames.ContainsKey("P"), Is.True);
            int onTwo = 0;
            for (int i = 0; i < n.Nets.Count; i++)
            {
                Net net = n.Nets[i];
                // the pages the signal's parts are on
                bool[] parts = new bool[2];
                for (int j = 0; j < net.Pins.Count; j++)
                {
                    int p = set.PageOfPart(net.Pins[j].PartRef);
                    if (p >= 0)
                        parts[p] = true;
                }
                for (int j = 0; j < net.Pins.Count; j++)
                {
                    string at = net.Pins[j].At;
                    if (net.Pins[j].PartRef != "P")
                        continue;
                    for (int p = 0; p < 2; p++)
                    {
                        // a pin of a signal on no part is drawn on the box's home page
                        bool want = parts[p] || (!parts[0] && !parts[1] && p == set.PageOfConnector("P"));
                        Assert.That(drawn[p].Pins.ContainsKey(at), Is.EqualTo(want), at + " (" + net.Name + ") on page " + set.Pages[p].Id);
                    }
                    if (parts[1])
                        onTwo++;
                }
            }
            Assert.That(onTwo, Is.GreaterThan(0), "page 2 shows some of P's pins");
            Assert.That(set.PageOfConnector("P"), Is.EqualTo(0), "its home is page 1");
        }

        [Test, Explicit("a measurement: prints the chips per drawn page, checks nothing")]
        public void Measure_TheSplitAt12_16_20()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            int[] limits = { 12, 16, 20 };
            for (int l = 0; l < limits.Length; l++)
            {
                PageSet set = PageSet.Of(n, PageLayoutMode.Split, limits[l]);
                System.Text.StringBuilder sb = new();
                sb.Append("limit ").Append(limits[l]).Append(':');
                for (int p = 0; p < set.Pages.Count; p++)
                    sb.Append(' ').Append(Chips(n, set.Pages[p]));
                for (int k = 0; k < set.Notes.Count; k++)
                    sb.Append("\n  ").Append(set.Notes[k]);
                TestContext.Out.WriteLine(sb.ToString());
            }
        }

        // the chips (passive parts not counted) on a drawn page
        private static int Chips(Netlist n, DrawnPage page)
        {
            int c = 0;
            for (int i = 0; i < n.Parts.Count; i++)
            {
                if (page.Parts.Contains(n.Parts[i].Ref) && !PassiveParts.IsPassive(n.Parts[i].Type))
                    c++;
            }
            return c;
        }

        // true when a level or upright line runs through the inside of a box
        internal static bool Crosses(DrawItem w, double l, double t, double r, double b)
        {
            double x1 = System.Math.Min(w.X1, w.X2), x2 = System.Math.Max(w.X1, w.X2);
            double y1 = System.Math.Min(w.Y1, w.Y2), y2 = System.Math.Max(w.Y1, w.Y2);
            return x1 < r && x2 > l && y1 < b && y2 > t;
        }
    }
}

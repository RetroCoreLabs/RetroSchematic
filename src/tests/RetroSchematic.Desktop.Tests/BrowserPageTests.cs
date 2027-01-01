//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Headless.NUnit;
using Avalonia.Interactivity;
using Avalonia.Threading;
using Avalonia.VisualTree;
using NUnit.Framework;
using RetroSchematic.Browser;
using RetroSchematic.Desktop;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The web page's view (RetroSchematic.Browser, MainView) in a headless window. It is the
    /// page's own source, built here for the desktop; its data comes from the cards and the
    /// catalogue beside the tests through <see cref="FolderPageData"/>, where a browser fetches
    /// them from the web server. What only a browser has (the fetch over the network, the
    /// download dialog, the in-memory files) is not run here.
    /// </summary>
    [TestFixture]
    public class BrowserPageTests
    {
        private const string DemoCard = "demo/demo-gates.rsc";
        private const string Card1050 = "nord-10/1050-sync-modem-buffer.rsc";
        private const string Card1056 = "nord-10/1056-process-input.rsc";
        private const string Card1124 = "nord-10/1124-pertec-mt-control-b.rsc";

        // the name card 3207's folded blocks are remembered under: its file under the data folder
        private const string HiddenKey3207 = "sheets/" + Card3207;
        private const string Card3207 = "nd-100/3207-scsi-floppy.rsc";

        [AvaloniaTest]
        public async Task TheStart_ListsTheCards_AndOpensTheCardNamedInTheAddress()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Cards.ItemCount, Is.GreaterThan(10), "one row per card and per machine heading");
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(view.Status, Does.StartWith(DemoCard + ":"), view.Status);
                Assert.That(File.Exists(data.Root + "/sheets/" + DemoCard), Is.True, "the card's file was fetched into the page's folder");
                Assert.That(ButtonCalled(view, "Step").IsEnabled, Is.True);
                Assert.That(ButtonCalled(view, "Delete").IsEnabled, Is.False, "greyed outside edit mode");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheCardSearch_KeepsTheCardsWithEveryWord_AndEnterOpensTheFirst()
        {
            FolderPageData data = new("");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                int all = view.Cards.ItemCount;
                TextBox search = view.FindControl<TextBox>("CardSearch")!;

                search.Text = "1050 modem";

                // the box raises its text-changed event from the dispatcher, a moment after the text is set

                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                Assert.That(view.Cards.ItemCount, Is.EqualTo(2), "the machine heading and card 1050");
                Assert.That(view.Status, Does.StartWith("1 of "), view.Status);
                Assert.That(view.OpenFirstMatch(), Is.True);
                await SettleAsync(view);
                Assert.That(view.Status, Does.StartWith(Card1050 + ":"), view.Status);

                // upper and lower case are the same, and a word may come from the machine's name
                search.Text = "nord-10 MODEM";
                // the box raises its text-changed event from the dispatcher, a moment after the text is set
                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                Assert.That(view.Cards.ItemCount, Is.GreaterThan(1));
                Assert.That(view.Cards.SelectedIndex, Is.GreaterThan(0), "the open card stays picked among the matches");

                search.Text = "no such card anywhere";

                // the box raises its text-changed event from the dispatcher, a moment after the text is set

                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                Assert.That(view.Cards.ItemCount, Is.EqualTo(0));
                Assert.That(view.OpenFirstMatch(), Is.False);
                Assert.That(view.Status, Does.StartWith("No card has"), view.Status);
                Assert.That(view.Session, Is.Not.Null, "the open card stays open");

                search.Text = "";

                // the box raises its text-changed event from the dispatcher, a moment after the text is set

                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                Assert.That(view.Cards.ItemCount, Is.EqualTo(all), "every card is back");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheCardFilter_KeepsTheCardsOfOneStage()
        {
            FolderPageData data = new("");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                int all = view.Cards.ItemCount;
                ComboBox filter = view.FindControl<ComboBox>("CardFilter")!;
                Assert.That(filter.ItemCount, Is.EqualTo(7), "all cards and the six stages");
                Assert.That((string)filter.Items[2]!, Does.StartWith("Chips placed, not wired ("));
                Assert.That((string)filter.Items[1]!, Does.StartWith("Drawn ("));

                // drawn: far fewer rows, and card 1050 is among them
                // 2026-12-26: the limit was 20 when 4 cards were drawn; 30 are now (26 NORD-10
                // cards read from their pages), so the check is "fewer than half of all"
                filter.SelectedIndex = 1;
                Assert.That(view.Cards.ItemCount, Is.LessThan(all / 2));
                Assert.That(view.Status, Does.Contain("cards are drawn"), view.Status);
                bool has1050 = false, has1124 = false;
                for (int i = 0; i < view.Cards.ItemCount; i++)
                {
                    string row = (string)((ComboBoxItem)view.Cards.Items[i]!).Content!;
                    has1050 |= row.StartsWith("1050 ", System.StringComparison.Ordinal) && row.EndsWith("(drawn)", System.StringComparison.Ordinal);
                    has1124 |= row.StartsWith("1124 ", System.StringComparison.Ordinal);
                }
                Assert.That(has1050, Is.True);
                Assert.That(has1124, Is.False, "card 1124 has chips and no wire: that is not a drawing");

                // chips placed, not wired: card 1124 is there and its row says so, card 1050 is not
                filter.SelectedIndex = 2;
                has1050 = has1124 = false;
                for (int i = 0; i < view.Cards.ItemCount; i++)
                {
                    string row = (string)((ComboBoxItem)view.Cards.Items[i]!).Content!;
                    has1050 |= row.StartsWith("1050 ", System.StringComparison.Ordinal);
                    has1124 |= row.StartsWith("1124 ", System.StringComparison.Ordinal) && row.EndsWith("(chips placed, not wired)", System.StringComparison.Ordinal);
                }
                Assert.That(has1124, Is.True);
                Assert.That(has1050, Is.False);

                filter.SelectedIndex = 0;
                Assert.That(view.Cards.ItemCount, Is.EqualTo(all), "every card is back");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        /// <summary>
        /// A card whose chips were placed from the checked boxes and that has no wire yet opens as
        /// a drawing of its chips, with a line at the top left that says the wires are not read, so
        /// that nobody takes it for a finished drawing.
        /// </summary>
        /// <returns>
        /// The task of the test.
        /// </returns>
        [AvaloniaTest]
        public async Task ACardWithChipsAndNoWires_SaysSoOverItsDrawing()
        {
            FolderPageData data = new("?card=" + Card1124);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(view.Session!.Editor.Root.Parts.Count, Is.EqualTo(17), "card 1124 has the 15 chips placed on 2026-12-25 and the two 74S158 placed on 2026-12-26");
                Assert.That(view.EmptyNoteShown, Is.False, "its chips are drawn");
                Assert.That(view.WhereText, Does.EndWith("(chips placed, not wired)"));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task ACardThatIsNotRedrawn_SaysSoOnTheDrawing_AndItsButtonShowsTheOriginalPage()
        {
            // 2026-12-25 moved from card 1124 to 1056: the chips of 1124 are placed now; card 1056
            // has boxes that are not all checked, so nothing is placed on it
            FolderPageData data = new("?card=" + Card1056);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(view.Session!.Editor.Root.Parts, Is.Empty, "card 1056 has no parts in its file");
                Assert.That(view.EmptyNoteShown, Is.True);

                // card 1056 has one scanned page, so the button names one page
                ButtonCalled(view, "Show the original page").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));
                await SettleAsync(view);
                Assert.That(view.EmptyNoteShown, Is.False, "an original page is in view, not the drawing");
                Assert.That(view.Status, Does.Contain("pixels"), view.Status);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        /// <summary>
        /// Card 3207 is drawn in blocks: its top level holds block boxes and no chips. That is a
        /// drawing, so the note "not redrawn yet" stays away (it showed on the live page), and a line
        /// over the drawing says where in the blocks the view is, with a way back up.
        /// </summary>
        [AvaloniaTest]
        public async Task ACardDrawnInBlocks_HasNoNote_AndALineSaysWhereTheViewIs()
        {
            FolderPageData data = new("?card=" + Card3207);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Netlist root = view.Session!.Editor.Root;
                Assert.That(root.Parts, Is.Empty, "card 3207 has no chips at its top level");
                Assert.That(root.Instances, Is.Not.Null.And.Not.Empty, "its top level holds blocks");
                Assert.That(view.EmptyNoteShown, Is.False, "blocks are a drawing");
                string card = (root.Sheet.Id + "  " + root.Sheet.Title).Trim();
                Assert.That(view.WhereText, Is.EqualTo(card), "at the top level the line names the card");

                string inst = root.Instances![0].Name;
                view.Session.OpenInstance(inst);
                await SettleAsync(view);
                Assert.That(view.Session.Editor.LevelPath, Is.EqualTo(new List<string> { inst }));
                Assert.That(view.WhereText, Is.EqualTo(card + " > " + inst), "inside a block the line names the block");
                Assert.That(view.EmptyNoteShown, Is.False);

                // the card's part of the line goes back to the top level
                ButtonCalled(view, card).RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));
                await SettleAsync(view);
                Assert.That(view.Session.Editor.LevelPath, Is.Empty);
                Assert.That(view.WhereText, Is.EqualTo(card));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        /// <summary>
        /// A card with no blocks has one level, so no line about levels is over its drawing.
        /// </summary>
        [AvaloniaTest]
        public async Task ACardWithADrawing_HasNoNoteOnIt()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(view.EmptyNoteShown, Is.False);
                Assert.That(view.WhereText, Is.Empty, "card 1050 has no blocks");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task ACardThatIsNotInTheList_IsSaidOnTheStatusLine()
        {
            FolderPageData data = new("?card=demo/no-such-card.rsc");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Null);
                Assert.That(view.Status, Is.EqualTo("The address names the card demo/no-such-card.rsc, which is not in the card list."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task APick_ShowsThePartInDetails()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                view.Session!.Select("part:1A");
                // 1A is a 7400: the part card's pin table has its 14 pins
                Assert.That(view.Details.PinRows.Count, Is.EqualTo(14));
                view.Session!.Select("net:NAB_0");
                Assert.That(view.Details.SignalKey, Is.EqualTo("NAB_0"));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task Simulation_StepSetAPinAndReset()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(ButtonCalled(view, "Reset").IsEnabled, Is.False);

                Click(ButtonCalled(view, "Step"));
                Assert.That(view.Status, Does.StartWith("Simulating: 10 ns"), view.Status);
                Assert.That(ButtonCalled(view, "Reset").IsEnabled, Is.True);
                Assert.That(view.Session!.ValueOf("NAB_0"), Is.Not.EqualTo(SignalValue.NotSimulated));

                // a click on a connector pin sets it and picks its signal: Details shows the value
                view.SimClick("pin:P.10");
                string key = view.Session!.SignalAt("pin:P.10");
                Assert.That(view.Session!.Selected, Is.EqualTo("net:" + key));
                Assert.That(view.Details.PlainText, Does.Contain("Value: 1"), view.Details.PlainText);

                // the card stays read-only while it is simulated
                ToggleButton edit = (ToggleButton)ButtonCalled(view, "Edit");
                edit.IsChecked = true;
                Assert.That(edit.IsChecked, Is.False);
                Assert.That(view.Session!.EditMode, Is.False);
                Assert.That(view.Status, Does.StartWith("The sheet is read-only while it is simulated"), view.Status);

                Click(ButtonCalled(view, "Run"));
                Assert.That(ButtonCalled(view, "Pause").IsEnabled, Is.True);
                Assert.That(ButtonCalled(view, "Run").IsEnabled, Is.False);
                Click(ButtonCalled(view, "Pause"));
                Assert.That(ButtonCalled(view, "Run").IsEnabled, Is.True);

                Click(ButtonCalled(view, "Reset"));
                Assert.That(view.Status, Is.EqualTo("Simulation ended."));
                Assert.That(view.Session!.ValueOf("NAB_0"), Is.EqualTo(SignalValue.NotSimulated));
                Assert.That(ButtonCalled(view, "Reset").IsEnabled, Is.False);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task LogicOnly_IsTheModeOfTheNextRun_AndARunningOneStartsAgainAtZero()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ToggleButton logicOnly = (ToggleButton)ButtonCalled(view, "Logic only");
                logicOnly.IsChecked = true;
                Assert.That(view.Simulation, Is.Null, "the switch alone starts nothing");
                Click(ButtonCalled(view, "Step"));
                Assert.That(view.Simulation!.Sim.Mode, Is.EqualTo(SimMode.LogicOnly));
                Assert.That(view.Simulation!.Sim.NowPs, Is.GreaterThan(0));
                logicOnly.IsChecked = false;
                Assert.That(view.Simulation!.Sim.Mode, Is.EqualTo(SimMode.Delays));
                Assert.That(view.Simulation!.Sim.NowPs, Is.EqualTo(0), "a running simulation starts again at 0 in the new mode");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheSignalPlot_UnderTheDrawing_DrawsThePickedSignalsWaveform()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Plot, Is.Null);
                ((ToggleButton)ButtonCalled(view, "Plot")).IsChecked = true;
                w.UpdateLayout();
                Assert.That(view.Plot, Is.Not.Null);
                Assert.That(view.Plot!.IsEffectivelyVisible, Is.True);
                Assert.That(view.Plot!.Pick("NAB_0"), Is.True);
                Assert.That(view.Plot!.Pick("NO_SUCH_SIGNAL"), Is.False);

                // the plot's own Step button is the page's Step: one click, one step of 10 ns
                Click(view.Plot!.StepButton);
                Assert.That(view.Simulation!.Sim.NowPs, Is.EqualTo(10_000));
                view.SimClick("pin:P.10");
                view.SimClick("pin:P.11");
                Click(view.Plot!.StepButton);
                Click(view.Plot!.StepButton);
                Assert.That(view.Plot!.Plot.Rows, Is.EqualTo(1));
                Assert.That(view.Plot!.Plot.EndPs, Is.EqualTo(30_000));
                // X from power on, then 0 once both inputs are high (as in the desktop's plot window test)
                Assert.That(view.Plot!.Plot.WaveOf(0).Count, Is.EqualTo(2));
                Assert.That(view.Plot!.Plot.WaveOf(0)[1].Value, Is.EqualTo(SimValue.Low));

                // the bus panel takes the plot's place: one of the two at a time
                ((ToggleButton)ButtonCalled(view, "Bus panel")).IsChecked = true;
                w.UpdateLayout();
                Assert.That(((ToggleButton)ButtonCalled(view, "Plot")).IsChecked, Is.False);
                Assert.That(view.Plot!.GetVisualParent(), Is.Null, "the plot is taken out of the page while the bus panel is shown");
                Assert.That(view.BusPanel!.IsEffectivelyVisible, Is.True);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheBusPanel_SetAddress_DrivesTheCardsAddressLines()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ((ToggleButton)ButtonCalled(view, "Bus panel")).IsChecked = true;
                w.UpdateLayout();
                BusPanel panel = view.BusPanel!;
                Assert.That(panel.Bus, Is.EqualTo(MachineBus.Nord10), "the card's bus field picks the bus");
                panel.Address.Text = "0o103";
                Click(panel.SetAddressButton);
                Assert.That(panel.Output.Text, Does.Contain("BA = 0o103 (0x43) on 10 lines"), panel.Output.Text);
                // bit 0 is 1, so the active-low line BA0 is low; bit 2 is 0, so BA2 is high
                Assert.That(view.Session!.ValueOf("BA0_0"), Is.EqualTo(SignalValue.Zero));
                Assert.That(view.Session!.ValueOf("BA2_0"), Is.EqualTo(SignalValue.One));
                Assert.That(view.Status, Does.StartWith("Simulating:"), view.Status);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_DeleteUndo_AndTheDownloadIsTheChangedCard()
        {
            FolderPageData data = new("?card=" + DemoCard);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(view.Session!.EditMode, Is.True);
                Assert.That(ButtonCalled(view, "Delete").IsEnabled, Is.True);

                view.Session!.Select("part:3A");
                Click(ButtonCalled(view, "Delete"));
                Assert.That(view.Status, Is.EqualTo("Deleted 3A."));
                Assert.That(view.Session!.Editor.FindPart("3A"), Is.Null);
                Click(ButtonCalled(view, "Undo"));
                Assert.That(view.Session!.Editor.FindPart("3A"), Is.Not.Null);

                view.Session!.Select("part:5A");
                Click(ButtonCalled(view, "Delete"));
                Click(ButtonCalled(view, "Download card"));
                await SettleAsync(view);
                Assert.That(view.Status, Does.StartWith("demo-gates.rsc handed to the browser as a download"), view.Status);
                Assert.That(data.DownloadName, Is.EqualTo("demo-gates.rsc"));
                Netlist saved = NetlistReader.Parse(data.DownloadText);
                Assert.That(Has(saved, "5A"), Is.False, "the deleted chip is not in the downloaded card");
                Assert.That(Has(saved, "3A"), Is.True);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_TurnChip_FixWire_AndRouteAgain_FollowWhatIsPicked()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Button turn = ButtonCalled(view, "Turn chip");
                Button fix = ButtonCalled(view, "Fix wire");
                Button free = ButtonCalled(view, "Route again");
                view.Session!.Select("part:17A");
                Assert.That(turn.IsEnabled, Is.False, "read-only: nothing to turn");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(turn.IsEnabled, Is.True, "edit mode and a chip picked");
                Assert.That(fix.IsEnabled, Is.False, "no signal picked");

                view.TurnPickedChip(true);
                Assert.That(view.Status, Is.EqualTo("17A: turned round by hand; it is drawn turned round."));
                Assert.That(view.Session.Drawing.Turned.Contains("17A"), Is.True);
                Click(ButtonCalled(view, "Undo"));
                Assert.That(view.Session.Drawing.Turned.Contains("17A"), Is.False, "one undo step");

                string key = view.Session.SignalKeys("")[0];
                view.Session.Select("net:" + key);
                Assert.That(turn.IsEnabled, Is.False, "a signal is picked, no chip");
                Assert.That(fix.IsEnabled, Is.True);
                Assert.That(free.IsEnabled, Is.True);
                Click(fix);
                Assert.That(view.Status, Is.EqualTo("The wire of " + key + " is fixed; it is saved with the sheet."));
                Click(free);
                Assert.That(view.Status, Is.EqualTo("The wire of " + key + " is routed automatically again."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_AddPassivePart_IsAskedForUnderTheDrawing()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Button passive = ButtonCalled(view, "Passive part");
                Assert.That(passive.IsEnabled, Is.False, "read-only");
                Assert.That(view.OpenAddPassive(), Is.Null);
                Assert.That(view.Status, Is.EqualTo("Switch on edit mode to add a passive part."));
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;

                Click(passive);
                // the panel just put under the drawing gets its buttons at the next layout
                w.UpdateLayout();
                Button add = ButtonCalled(view, "Add");
                AddPassivePanel panel = Above<AddPassivePanel>(add);
                panel.Fill("R", "", "", "1k", "");
                Click(add);
                Assert.That(panel.Problem, Is.Not.Empty, "no name and nothing served: refused, the panel stays");
                Assert.That(TopLevel.GetTopLevel(add), Is.Not.Null);
                panel.Fill("R", "R99", "", "1k", "5%");
                Click(add);
                Assert.That(view.Status, Is.EqualTo("Added R99."));
                Assert.That(TopLevel.GetTopLevel(add), Is.Null, "the panel is gone");
                Part p = view.Session!.Editor.FindPart("R99")!;
                Assert.That(p.Value, Is.EqualTo("1k"));
                Assert.That(p.Tolerance, Is.EqualTo("5%"));

                // Cancel adds nothing, and leaving edit mode takes an open panel away
                Click(passive);
                // the panel just put under the drawing gets its buttons at the next layout
                w.UpdateLayout();
                Click(ButtonCalled(view, "Cancel"));
                Assert.That(view.Status, Is.EqualTo("Added R99."), "Cancel says nothing new");
                Click(passive);
                // the panel just put under the drawing gets its buttons at the next layout
                w.UpdateLayout();
                Button again = ButtonCalled(view, "Add");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = false;
                Assert.That(TopLevel.GetTopLevel(again), Is.Null, "read-only again: the panel is gone");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_NewBus_TicksByPattern_ThenThePathIsClickedOut()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.OpenNewBus(), Is.Null);
                Assert.That(view.Status, Is.EqualTo("Switch on edit mode to make a bus."));
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;

                Click(ButtonCalled(view, "New bus"));
                // the panel just put under the drawing gets its buttons at the next layout
                w.UpdateLayout();
                Button ok = ButtonCalled(view, "OK, then click the path");
                NewBusPanel panel = Above<NewBusPanel>(ok);
                List<string> keys = view.Session!.SignalKeys("");
                panel.NameBox.Text = "B";
                Click(ok);
                Assert.That(panel.ProblemText.Text, Is.Not.Empty, "no signal ticked: refused, the panel stays");
                panel.TickPattern(keys[0] + " " + keys[1]);
                Assert.That(panel.Ticked.Count, Is.EqualTo(2));
                Click(ok);
                Assert.That(TopLevel.GetTopLevel(ok), Is.Null, "the panel is gone");

                EditTool tool = view.Tool!;
                Assert.That(tool.BusPathFor, Is.EqualTo("B"), "the made bus starts its path");
                Assert.That(view.Status, Is.EqualTo(tool.Message));
                // a free strip at the bottom right of the drawing: two clicks, then the last again
                double x = view.Session.Drawing.Width - 30, y1 = view.Session.Drawing.Height - 150, y2 = view.Session.Drawing.Height - 30;
                tool.PointerDown(x, y1);
                tool.PointerDown(x + 4, y2);
                tool.PointerDown(x + 4, y2);
                Assert.That(tool.BusPathFor, Is.Null, "the second click on the last point finishes");
                Assert.That(view.Session.Editor.FindBus("B")!.Path.Count, Is.EqualTo(2));
                Assert.That(view.Session.Selected, Is.EqualTo("bus:B"));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_ASwitchBlockPickedInThePartsList_IsSet()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ListBox parts = view.FindControl<ListBox>("PartsList")!;
                int row = -1;
                for (int i = 0; i < view.PartOwners.Count; i++)
                {
                    if (view.PartOwners[i] == "switch:15E")
                        row = i;
                }
                Assert.That(row, Is.GreaterThanOrEqualTo(0), "the switch block is a row of the Parts list");
                parts.SelectedIndex = row;
                Assert.That(view.SwitchPanel.IsVisible, Is.False, "read-only: no editor");

                // edit mode brings the editor for the block Details shows, without picking it again
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(view.SwitchPanel.IsVisible, Is.True);
                List<ComboBox> settings = new();
                Collect(view.SwitchPanel, settings);
                // the first combo box is "on means", then one per lever
                Assert.That(settings.Count, Is.EqualTo(5));
                settings[1].SelectedItem = "off";
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save switch"));
                Assert.That(view.Status, Is.EqualTo("Saved switch 15E."));
                SwitchBlock sw = view.Session!.Editor.FindSwitch("15E")!;
                Assert.That(sw.Levers[0].Setting, Is.EqualTo("off"));
                Assert.That(sw.Levers[0].Confidence, Is.EqualTo(Confidence.Read), "the reading's confidence is kept");
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True, "the card has a change to download");
                Assert.That(view.SwitchPanel.IsVisible, Is.True, "the block stays shown after the save");

                // read-only again: the editor goes
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = false;
                Assert.That(view.SwitchPanel.IsVisible, Is.False);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        private static void Collect(Control c, List<ComboBox> into)
        {
            if (c is ComboBox cb)
                into.Add(cb);
            if (c is Panel p)
            {
                for (int i = 0; i < p.Children.Count; i++)
                    Collect(p.Children[i], into);
            }
        }

        [AvaloniaTest]
        public async Task ABusPicked_ShowsItsSignals_AndTheyAreAddedAndRemoved()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.BusMembers.Panel.IsVisible, Is.False, "no bus picked");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                List<string> keys = view.Session!.SignalKeys("");
                view.Session.Editor.CreateBus("B", new List<string> { keys[0], keys[1] }, null);
                view.Session.Select("bus:B");
                Assert.That(view.BusMembers.Panel.IsVisible, Is.True);
                Assert.That(view.BusMembers.Title.Text, Is.EqualTo("Bus B members"));
                Assert.That(((List<string>)view.BusMembers.MemberList.ItemsSource!).Count, Is.EqualTo(2));
                w.UpdateLayout();

                // a signal that is not on the card: refused, said on the status line
                view.BusMembers.AddBox.Text = "NO_SUCH_SIGNAL_9";
                Click(view.BusMembers.Add);
                Assert.That(view.Status, Does.Contain("NO_SUCH_SIGNAL_9"), view.Status);
                Assert.That(((List<string>)view.BusMembers.MemberList.ItemsSource!).Count, Is.EqualTo(2));

                view.BusMembers.AddBox.Text = keys[2];
                Click(view.BusMembers.Add);
                List<string> shown = (List<string>)view.BusMembers.MemberList.ItemsSource!;
                Assert.That(shown.Count, Is.EqualTo(3), "the list follows the card");
                Assert.That(view.Session.Editor.FindBus("B")!.Members.Count, Is.EqualTo(3));

                // the list shows each signal as the drawing writes it; the first one is removed
                string first = shown[0];
                view.BusMembers.MemberList.SelectedItem = first;
                Click(view.BusMembers.RemovePicked);
                shown = (List<string>)view.BusMembers.MemberList.ItemsSource!;
                Assert.That(shown.Count, Is.EqualTo(2));
                Assert.That(shown, Does.Not.Contain(first));
                Assert.That(view.Session.Editor.FindBus("B")!.Members.Count, Is.EqualTo(2));

                Click(view.BusMembers.RedrawPath);
                Assert.That(view.Tool!.BusPathFor, Is.EqualTo("B"), "the drawing takes the clicks of the path");
                Assert.That(view.Status, Is.EqualTo(view.Tool.Message));
                view.Tool.Cancel();

                Click(view.BusMembers.DeleteBus);
                Assert.That(view.Session.Editor.FindBus("B"), Is.Null);
                Assert.That(view.BusMembers.Panel.IsVisible, Is.False, "the bus is gone, and its panel");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_MakeBlock_FromThePickedParts()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                string before = Hierarchy.Connections(view.Session!.Editor.Root);
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Click(ButtonCalled(view, "Make block"));
                Assert.That(view.Status, Is.EqualTo("Pick the parts first: Ctrl-click them, or drag a box round them."));

                view.Session.TogglePick("part:13A");
                view.Session.TogglePick("part:15A");
                Click(ButtonCalled(view, "Make block"));
                // the panel just put under the drawing gets its buttons at the next layout
                w.UpdateLayout();
                Button make = ButtonCalled(view, "Make block", 2);
                MakeBlockPanel panel = Above<MakeBlockPanel>(make);
                Click(make);
                Assert.That(panel.ProblemText.Text, Is.Not.Empty, "no name: refused, the panel stays");
                panel.NameBox.Text = "modem";
                panel.PortNames[0].Text = "FIRST";
                Click(make);
                Assert.That(view.Status, Is.EqualTo("Made instance U1. Double-click it to open it."));
                Assert.That(TopLevel.GetTopLevel(make), Is.Null, "the panel is gone");
                Assert.That(view.Session.Selected, Is.EqualTo("inst:U1"));
                Assert.That(Hierarchy.FindBlock(view.Session.Editor.Root, "modem")!.Ports[0].Name, Is.EqualTo("FIRST"));
                Assert.That(Hierarchy.Connections(view.Session.Editor.Root), Is.EqualTo(before), "what is joined to what is unchanged");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_BoardFacts_AConnector_AndAPhotoTakenOff()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(ButtonCalled(view, "Board facts").IsEnabled, Is.False, "read-only");
                Assert.That(view.OpenBoardFacts(), Is.Null);
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Click(ButtonCalled(view, "Board facts"));
                w.UpdateLayout();
                BoardPanel panel = Above<BoardPanel>(ButtonCalled(view, "Save board facts"));
                Assert.That(panel.Fields.Number.Text, Is.EqualTo("322049"));
                Assert.That(panel.Thumbnails.Count, Is.EqualTo(0), "the page shows the rows without small pictures");

                // a wrong value is refused with the reason, a right one saved
                panel.Fields.Width.Text = "wide";
                Click(ButtonCalled(view, "Save board facts"));
                Assert.That(view.Status, Is.EqualTo("The width is a number of millimetres, more than 0."));
                panel.Fields.Layers.Text = "4";
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save board facts"));
                Assert.That(view.Status, Is.EqualTo("Saved the board facts."));
                Assert.That(view.Session!.Editor.Root.Board!.Specifications!.Layers, Is.EqualTo(4));
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True, "the card has a change to download");

                // the card's one connector is marked not used
                Assert.That(panel.ConnectorRows.Count, Is.EqualTo(1));
                panel.ConnectorRows[0].Used.IsChecked = false;
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save connector"));
                Assert.That(view.Session.Editor.Root.Connectors![0].Used, Is.False);

                // a photo is taken off the card; nothing is imported in the page
                int photos = view.Session.Editor.Root.Photos!.Count;
                Assert.That(panel.RemovePhoto(photos - 1), Is.True, panel.Message);
                Assert.That(view.Session.Editor.Root.Photos!.Count, Is.EqualTo(photos - 1));
                Assert.That(view.Status, Is.EqualTo("Removed the photo."));

                w.UpdateLayout();
                Click(ButtonCalled(view, "Close"));
                Assert.That(TopLevel.GetTopLevel(panel), Is.Null, "the panel is gone");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheRightClickMenu_OpensABlock_MovesItsPort_AndDissolvesIt()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.ShowDrawingMenu("part:13A"), Is.Null, "read-only, top level, a chip: nothing to offer");
                string before = Hierarchy.Connections(view.Session!.Editor.Root);
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                view.Session.Editor.MakeBlock("modem", null, new List<string> { "13A", "15A" }, null);
                Assert.That(view.Session!.Netlist.Instances!.Count, Is.EqualTo(1));
                string inst = view.Session.Netlist.Instances![0].Name;
                string port = Hierarchy.FindBlock(view.Session.Editor.Root, "modem")!.Ports[0].Name;

                // on a port pin: the four edges and the two moves along the edge
                ContextMenu portMenu = view.ShowDrawingMenu("port:" + inst + ":" + port)!;
                ItemCalled(portMenu, "Put port " + port + " on the top edge").RaiseEvent(new RoutedEventArgs(MenuItem.ClickEvent));
                portMenu.Close();
                Assert.That(view.Status, Is.EqualTo("Port moved."));
                Assert.That(Hierarchy.FindBlock(view.Session.Editor.Root, "modem")!.Ports[0].Side, Is.EqualTo(PortSide.Top));

                // on the block: Open, then Up one level from inside it
                ContextMenu menu = view.ShowDrawingMenu("inst:" + inst)!;
                ItemCalled(menu, "Open " + inst).RaiseEvent(new RoutedEventArgs(MenuItem.ClickEvent));
                menu.Close();
                Assert.That(view.Session.Editor.LevelPath.Count, Is.EqualTo(1));
                ContextMenu inside = view.ShowDrawingMenu("")!;
                ItemCalled(inside, "Up one level").RaiseEvent(new RoutedEventArgs(MenuItem.ClickEvent));
                inside.Close();
                Assert.That(view.Session.Editor.LevelPath.Count, Is.EqualTo(0));

                // Dissolve puts the two chips back; what is joined to what is as before the block
                menu = view.ShowDrawingMenu("inst:" + inst)!;
                ItemCalled(menu, "Dissolve " + inst + " into this level").RaiseEvent(new RoutedEventArgs(MenuItem.ClickEvent));
                menu.Close();
                Assert.That(view.Status, Is.EqualTo("Dissolved " + inst + " into this level."));
                Assert.That(Hierarchy.FindInstance(view.Session.Netlist.Instances, inst), Is.Null);
                Assert.That(Hierarchy.Connections(view.Session.Editor.Root), Is.EqualTo(before));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        // the entry of a menu with this text; the test fails when there is none
        private static MenuItem ItemCalled(ContextMenu menu, string header)
        {
            for (int i = 0; i < menu.Items.Count; i++)
            {
                if (menu.Items[i] is MenuItem m && (string?)m.Header == header)
                    return m;
            }
            Assert.Fail("The menu has no entry " + header);
            return null!;
        }

        [AvaloniaTest]
        public async Task EditMode_ASignalIsRenamed_AndItsDriveAndPullUpSet_WithTheFileRulesChecked()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                view.Session!.Select("net:BD0_0");
                Assert.That(view.SignalFactsPanel.IsVisible, Is.False, "read-only: no editor");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(view.SignalFactsPanel.IsVisible, Is.True, "edit mode brings the editor for what is picked");
                Assert.That(view.Facts.SignalFacts.Drive.SelectedIndex, Is.EqualTo(4), "three-state bus");

                // a pull-up on a three-state line: refused, with the reason on the status line
                view.Facts.SignalFacts.PullUp.Text = "1k to +5V";
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save signal"));
                Assert.That(view.Status, Does.Contain("open-collector"));
                Assert.That(view.Session.Editor.FindNetByKey("BD0_0")!.PullUp, Is.Null);

                // open-collector shared with a pull-up, and renamed to active high
                view.Facts.SignalFacts.Drive.SelectedIndex = 2;
                view.Facts.SignalFacts.Name.Text = "DB0";
                view.Facts.SignalFacts.Level.SelectedIndex = 0;
                Assert.That(view.SaveSignalFacts(), Is.True, view.Status);
                Assert.That(view.Status, Is.EqualTo("Saved signal DB0_1."));
                Net n = view.Session.Editor.FindNetByKey("DB0_1")!;
                Assert.That(n.Drive, Is.EqualTo(LineDrive.OpenCollector));
                Assert.That(n.PullUp, Is.EqualTo("1k to +5V"));
                Assert.That(view.Session.Selected, Is.EqualTo("net:DB0_1"), "the pick follows the rename");
                Assert.That(view.Session.Editor.FindNetByKey("BD0_0"), Is.Null);
                Click(ButtonCalled(view, "Undo"));
                Assert.That(view.Session.Editor.FindNetByKey("DB0_1"), Is.Null, "the rename is its own undo step");
                Assert.That(view.Session.Editor.FindNetByKey("BD0_0")!.PullUp, Is.EqualTo("1k to +5V"));

                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = false;
                Assert.That(view.SignalFactsPanel.IsVisible, Is.False, "read-only again: the editor is gone");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_ASignalsDescriptionSourceAndTagsAreSaved()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                view.Session!.Select("net:IOXE_0");
                Assert.That(view.SignalText.Panel.IsVisible, Is.False, "read-only: nothing to edit");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(view.SignalText.Panel.IsVisible, Is.True);
                Assert.That(view.SignalText.Title.Text, Does.StartWith("Describe "));
                view.SignalText.Description.Text = "Starts an IOX transfer.";
                view.SignalText.SourceDocument.Text = "manual X";
                view.SignalText.FunctionTags.Text = " interrupt,status , ,interrupt";
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save signal text"));
                Assert.That(view.Status, Is.EqualTo("Saved the text of the signal."));
                Net n = view.Session.Editor.FindNetByKey("IOXE_0")!;
                Assert.That(n.Description, Is.EqualTo("Starts an IOX transfer."));
                Assert.That(n.DescriptionSource!.Document, Is.EqualTo("manual X"));
                Assert.That(n.Function, Is.EqualTo(new List<string> { "interrupt", "status" }));
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True, "the card has a change to download");

                // picking another signal and back fills the fields from the card
                view.Session.Select("net:LEV12_0");
                view.Session.Select("net:IOXE_0");
                Assert.That(view.SignalText.FunctionTags.Text, Is.EqualTo("interrupt, status"));
                Assert.That(view.SignalText.Description.Text, Is.EqualTo("Starts an IOX transfer."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_APartsAndAPinsConfidenceAndNoteAreSet()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                view.Session!.Select("part:13E");
                Assert.That(view.PartFactsPanel.IsVisible, Is.True);
                Assert.That(view.SignalFactsPanel.IsVisible, Is.False, "a part is picked, no signal");
                view.Facts.PartFacts.Confidence.SelectedIndex = 1;
                view.Facts.PartFacts.Note.Text = "socketed";
                w.UpdateLayout();
                // the fields have a place in the right panel, under the Details rows (the panel is
                // one scrolling area, in the desktop window too)
                Assert.That(view.PartFactsPanel.Bounds.Height, Is.GreaterThan(100), "the fields have a place");
                Assert.That(view.PartFactsPanel.Bounds.Y, Is.GreaterThan(view.FindControl<Control>("Details")!.Bounds.Y), "under Details");
                Click(ButtonCalled(view, "Save part"));
                Assert.That(view.Status, Is.EqualTo("Saved part 13E."));
                Assert.That(view.Session.Editor.FindPart("13E")!.Confidence, Is.EqualTo(Confidence.Inferred));
                Assert.That(view.Session.Editor.FindPart("13E")!.Note, Is.EqualTo("socketed"));

                int at = -1;
                for (int i = 0; i < view.Facts.PartFacts.Pin.ItemCount; i++)
                {
                    if (((string)view.Facts.PartFacts.Pin.Items[i]!).StartsWith("13E.4 ", StringComparison.Ordinal))
                        at = i;
                }
                Assert.That(at, Is.GreaterThanOrEqualTo(0), "pin 13E.4 is in the list");
                view.Facts.PartFacts.Pin.SelectedIndex = at;
                view.Facts.PartFacts.PinConfidence.SelectedIndex = 2;
                Click(ButtonCalled(view, "Save pin"));
                Assert.That(view.Status, Is.EqualTo("Saved pin 13E.4."));
                Net smn3 = view.Session.Editor.FindNet("SMN3")!;
                Confidence c = Confidence.Read;
                for (int i = 0; i < smn3.Pins.Count; i++)
                {
                    if (smn3.Pins[i].At == "13E.4")
                        c = smn3.Pins[i].Confidence;
                }
                Assert.That(c, Is.EqualTo(Confidence.Open));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task EditMode_OnABoardPhoto_ACornerARowLineAndAChipBoxAreDragged()
        {
            FolderPageData data = new("?card=" + Card1050 + "&show=3");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ImageView picture = view.Picture;
                GridPoint corner = picture.Outline![0];
                Assert.That(picture.EditStart!(corner, false), Is.False, "read-only: a drag edits nothing");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(picture.EditStart!(corner, false), Is.False, "the outline is not shown: its corners are not there to drag");

                // a corner of the board's outline
                ((ToggleButton)ButtonCalled(view, "Corners")).IsChecked = true;
                Assert.That(picture.EditStart!(corner, false), Is.True);
                GridPoint moved = new(corner.X + 7, corner.Y + 5);
                picture.EditMove!(moved);
                picture.EditEnd!();
                Assert.That(view.Status, Does.StartWith("Saved the board corners of "), view.Status);
                // the outline is drawn again from the card, where the corner came back as 52.8 for 52.83
                Assert.That(picture.Outline![0].X, Is.EqualTo(moved.X).Within(0.1));
                Assert.That(picture.Outline![0].Y, Is.EqualTo(moved.Y).Within(0.1));
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True, "the card has a change to download");
                Click(ButtonCalled(view, "Undo"));
                Assert.That(picture.Outline![0].X, Is.EqualTo(corner.X).Within(0.1), "Undo puts the corner back on the photo");
                ((ToggleButton)ButtonCalled(view, "Corners")).IsChecked = false;

                // a row line of the grid: the second line, moved down a little
                ((ToggleButton)ButtonCalled(view, "Grid")).IsChecked = true;
                List<GridRow> before = view.PhotoEdits.Rows;
                Assert.That(before.Count, Is.GreaterThan(1));
                double edge = before[0].ToMm;
                (GridPoint From, GridPoint To) line = picture.GridRowLines![1];
                GridPoint on = new((line.From.X + line.To.X) / 2, (line.From.Y + line.To.Y) / 2);
                Assert.That(picture.EditStart!(on, false), Is.True);
                picture.EditMove!(new GridPoint(on.X, on.Y + ((picture.GridRowLines![2].From.Y - line.From.Y) / 4)));
                picture.EditEnd!();
                Assert.That(view.Status, Does.StartWith("Saved the board rows (row line 1 dragged): "), view.Status);
                Assert.That(view.PhotoEdits.RowsStored, Is.True);
                Assert.That(view.Session!.Editor.Root.Pcb!.Rows![0].ToMm, Is.GreaterThan(edge), "the first row is taller now");
                ((ToggleButton)ButtonCalled(view, "Grid")).IsChecked = false;

                // a chip box, moved sideways: it is then set by hand
                ((ToggleButton)ButtonCalled(view, "Chips")).IsChecked = true;
                PcbBox box = picture.Boxes![0];
                GridPoint centre = new((box.Corners[0].X + box.Corners[2].X) / 2, (box.Corners[0].Y + box.Corners[2].Y) / 2);
                Assert.That(picture.EditStart!(centre, false), Is.True);
                picture.EditMove!(new GridPoint(centre.X + 12, centre.Y));
                picture.EditEnd!();
                Assert.That(view.Status, Is.EqualTo("Saved the box of " + box.Ref + " (set by hand; it now wins over the grid cell)."));
                List<ChipBox> saved = view.Session.Editor.Root.Pcb!.Boxes!;
                bool found = false;
                for (int i = 0; i < saved.Count; i++)
                    found |= saved[i].Ref == box.Ref;
                Assert.That(found, Is.True, "the card holds the box");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task SplitPages_DrawsACrowdedPageAsSeveral_AndBackAgain()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ToggleButton split = (ToggleButton)ButtonCalled(view, "Split pages");
                Assert.That(split.IsEnabled, Is.True, "card 1050 has a pages list");
                Assert.That(split.IsChecked, Is.False);

                split.IsChecked = true;
                Assert.That(view.Session!.Editor.Root.PageLayout, Is.EqualTo(PageLayoutMode.Split));
                Assert.That(view.Status, Is.EqualTo("Crowded pages are split automatically: " + view.Session.PageCount + " drawn pages."));
                Assert.That(split.IsChecked, Is.True);

                split.IsChecked = false;
                Assert.That(view.Session.Editor.Root.PageLayout, Is.Not.EqualTo(PageLayoutMode.Split));
                Assert.That(view.Status, Is.EqualTo("One drawn page per original page."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task OpenFile_OpensACardFromItsText_AndRefusesAFileThatIsNotACard()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(ButtonCalled(view, "Open file").IsEnabled, Is.True);
                // a changed card, as Download card hands it over
                ((ToggleButton)ButtonCalled(view, "Split pages")).IsChecked = true;
                Click(ButtonCalled(view, "Download card"));
                await view.Work;
                string name = data.DownloadName;
                string text = data.DownloadText;
                Assert.That(text, Does.Contain("split"), view.Status);
                SheetSession first = view.Session!;

                // not a card: everything stays as it was, and nothing is left behind
                await view.OpenLocalCardAsync("notes.rsc", "these are not the words of a card");
                Assert.That(view.Status, Does.StartWith("notes.rsc could not be opened as a card: "));
                Assert.That(view.Session, Is.SameAs(first));
                Assert.That(File.Exists(Path.Combine(Path.GetDirectoryName(Path.GetDirectoryName(first.SheetPath!))!, "local", "notes.rsc")), Is.False);

                // under a name the site does not have: opened, without pictures
                await view.OpenLocalCardAsync("my-copy.rsc", text);
                Assert.That(view.Session, Is.Not.SameAs(first));
                Assert.That(view.Session!.SheetPath!.Replace('\\', '/'), Does.EndWith("/sheets/local/my-copy.rsc"));
                Assert.That(view.Session.Editor.Root.PageLayout, Is.EqualTo(PageLayoutMode.Split));
                Assert.That(view.Status, Does.StartWith("my-copy.rsc opened from this computer. It is not one of the site's cards"));

                // under the site's name: it takes that card's place, pictures from the site
                await view.OpenLocalCardAsync(name, text);
                Assert.That(view.Session!.SheetPath!.Replace('\\', '/'), Does.EndWith("/sheets/" + Card1050));
                Assert.That(view.Session.Editor.Root.PageLayout, Is.EqualTo(PageLayoutMode.Split));
                Assert.That(view.Status, Does.StartWith(name + " opened from this computer. It takes the place of the site's card"));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task New_StartsAnEmptySheetInEditMode_AndThePagesPanelGivesItPages()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(ButtonCalled(view, "Pages").IsEnabled, Is.False, "read-only");
                await view.NewSheetAsync(MachineBus.Nd100);
                Assert.That(view.Status, Does.StartWith("New sheet. Pick a chip to place."), view.Status);
                Netlist n = view.Session!.Editor.Root;
                Assert.That(n.Sheet.Id, Is.EqualTo("NEW"));
                Assert.That(n.Parts.Count, Is.EqualTo(0));
                Assert.That(view.Session.EditMode, Is.True);
                Assert.That(((ToggleButton)ButtonCalled(view, "Edit")).IsChecked, Is.True);

                // the pages panel: a pages list, then a second page
                w.UpdateLayout();
                Click(ButtonCalled(view, "Pages"));
                w.UpdateLayout();
                Click(ButtonCalled(view, "Convert to a card with pages"));
                Assert.That(view.Status, Is.EqualTo("The card now has pages (format version 3): everything is on page 1. Download card to keep it."));
                Assert.That(view.Session.Editor.Root.Pages!.Count, Is.EqualTo(1));
                PagesPanel panel = Above<PagesPanel>(ButtonCalled(view, "Add a page"));
                panel.TitleField.Text = "Bus drivers";
                Click(ButtonCalled(view, "Add a page"));
                Assert.That(view.Status, Does.StartWith("Added page ").And.EndWith(". Chips placed now go on it."), view.Status);
                Assert.That(view.Session.Editor.Root.Pages!.Count, Is.EqualTo(2));
                Assert.That(view.Session.Editor.Root.Pages[1].Title, Is.EqualTo("Bus drivers"));

                // no part picked: said, nothing changed
                panel.PageField.Text = "2";
                Click(ButtonCalled(view, "Put the picked part on this page"));
                Assert.That(view.Status, Is.EqualTo("Pick a part on the drawing first."));

                // the new sheet has a name to be handed over under
                Click(ButtonCalled(view, "Download card"));
                await view.Work;
                Assert.That(data.DownloadName, Is.EqualTo("new-design.rsc"), view.Status);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task PutThePickedPartOnAPage_MovesIt()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                PagesPanel panel = view.OpenPages()!;
                w.UpdateLayout();
                panel.TitleField.Text = "Second page";
                Click(ButtonCalled(view, "Add a page"));
                string second = view.Session!.Editor.Root.Pages![1].Id;
                view.Session.SetPage(0);
                string reference = view.Session.Editor.Root.Parts[0].Ref;
                view.Session.Select("part:" + reference);

                panel.PageField.Text = second;
                w.UpdateLayout();
                Click(ButtonCalled(view, "Put the picked part on this page"));
                Assert.That(view.Status, Does.StartWith(reference + " is on page " + second + " now."), view.Status);
                Assert.That(CardPages.PartPages(view.Session.Editor.Root)[reference], Is.EqualTo(second));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task BusUse_ReadsEveryCard_AndAClickOnAChipOpensItsCard()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                BusUsePanel panel = (await view.OpenBusUseAsync())!;
                Assert.That(view.Status, Does.StartWith("Bus use: ").And.Contain(" card(s), ").And.Contain(" backplane signals."), view.Status);
                bool nd100 = false, nord10 = false;
                for (int i = 0; i < panel.All.Count; i++)
                {
                    nd100 |= panel.All[i].Bus == MachineBus.Nd100;
                    nord10 |= panel.All[i].Card == "2A50";
                }
                Assert.That(nd100 && nord10, Is.True, "cards of both buses are read: " + panel.Status);

                // a chip pin of a card that is not the one shown: its card is opened and the chip picked
                panel.PickBus(1);
                int signal = -1;
                for (int i = 0; i < panel.Shown.Count && signal < 0; i++)
                {
                    Assert.That(panel.Shown[i].Bus, Is.EqualTo(MachineBus.Nd100));
                    if (panel.Shown[i].Chips.Count > 0)
                        signal = i;
                }
                Assert.That(signal, Is.GreaterThanOrEqualTo(0), "an ND-100 card has a bus signal that reaches a chip");
                BusChipPin chip = panel.Shown[signal].Chips[0];
                SheetSession before = view.Session!;
                panel.Pick(signal, 0);
                panel.GoToChip();
                await view.Work;
                Assert.That(view.Session, Is.Not.SameAs(before), view.Status);
                Assert.That(view.Session!.SheetPath!.Replace('\\', '/'), Is.EqualTo(panel.Shown[signal].SheetFile.Replace('\\', '/')));
                Assert.That(view.Session.Selected, Is.EqualTo("part:" + chip.Part));
                Assert.That(view.Status, Does.StartWith("Bus use: part " + chip.Part), view.Status);

                // the report is about all cards: it is still there, and its report is handed over
                w.UpdateLayout();
                Click(ButtonCalled(view, "Save report as Markdown..."));
                Assert.That(data.DownloadName, Is.EqualTo("BUS-USE.md"));
                Assert.That(data.DownloadText, Does.StartWith("# Backplane bus use per card").And.Contain(panel.Shown[signal].Card));
                Assert.That(panel.Status, Is.EqualTo("BUS-USE.md handed to the browser as a download."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task CheckChips_ShowsTheStoredChips_AndTakesVerdictsTypedFieldsAndBoxes()
        {
            // card 1056 stores the chips found on the photo of its component side
            FolderPageData data = new("?card=" + Card1056 + "&show=3");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ImageView picture = view.Picture;
                ToggleButton check = (ToggleButton)ButtonCalled(view, "Check chips");
                Assert.That(check.IsEnabled, Is.False, "read-only");
                int photo = -1;
                Netlist n = view.Session!.Editor.Root;
                for (int i = 0; i < n.Photos!.Count && photo < 0; i++)
                {
                    if (n.Photos[i].Side == BoardSide.Component && n.Photos[i].Chips != null)
                        photo = i;
                }
                Assert.That(photo, Is.GreaterThanOrEqualTo(0));
                int stored = n.Photos[photo].Chips!.Count, shown = 0;
                for (int i = 0; i < stored; i++)
                    shown += n.Photos[photo].Chips![i].State == ReviewState.Rejected ? 0 : 1;
                Assert.That(picture.Finds, Is.Not.Null, "the stored chips are marked on the photo, read-only too");
                Assert.That(picture.Finds!.Count, Is.EqualTo(shown), "rejected chips are not marked");
                // read-only they are drawn with the Chips switch, which is there for them even on a
                // card that has no chips read from its drawing
                Assert.That(picture.ShowBoxes, Is.False);
                ToggleButton chips = (ToggleButton)ButtonCalled(view, "Chips");
                Assert.That(chips.IsEnabled, Is.True);
                chips.IsChecked = true;
                Assert.That(picture.ShowBoxes, Is.True);
                chips.IsChecked = false;

                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(check.IsEnabled, Is.True);
                check.IsChecked = true;
                PhotoCheckPanel panel = view.PhotoCheckPanel!;
                Assert.That(picture.ShowBoxes, Is.True, "the picture view draws the marks only with this on");
                Assert.That(panel.Summary, Does.StartWith(stored + " chips: "));
                Assert.That(panel.List.ItemCount, Is.EqualTo(stored));
                Assert.That(panel.ChipText, Is.EqualTo("No chip picked."));

                // a pick in the list: the chip is named, its fields filled, and it is marked as picked
                panel.List.SelectedIndex = 2;
                int chip = view.PhotoChecks.Picked;
                Assert.That(chip, Is.GreaterThanOrEqualTo(0));
                Assert.That(panel.ChipText, Does.StartWith("Chip " + (chip + 1) + " at "));
                bool marked = false;
                for (int i = 0; i < picture.Finds!.Count; i++)
                    marked |= picture.Finds[i].Picked && picture.Finds[i].Id == chip + 1;
                Assert.That(marked, Is.True);

                // a type typed and the field left: kept on the chip, the verdict unchanged
                ReviewState before = view.Session.Editor.Root.Photos![photo].Chips![chip].State;
                panel.Type.Text = "7400";
                view.PhotoChecks.KeepEdits();
                Assert.That(view.Status, Does.StartWith("Kept what was typed for chip " + (chip + 1)), view.Status);
                Assert.That(view.Session.Editor.Root.Photos![photo].Chips![chip].Type, Is.EqualTo("7400"));
                Assert.That(view.Session.Editor.Root.Photos![photo].Chips![chip].State, Is.EqualTo(before));

                // a verdict, and the same taken back
                view.PhotoChecks.Pick(chip);
                w.UpdateLayout();
                Click(ButtonCalled(view, "Reject (R)"));
                Assert.That(view.Session.Editor.Root.Photos![photo].Chips![chip].State, Is.EqualTo(ReviewState.Rejected), view.Status);
                view.PhotoChecks.Pick(chip);
                w.UpdateLayout();
                Click(ButtonCalled(view, "Not checked (U)"));
                Assert.That(view.Session.Editor.Root.Photos![photo].Chips![chip].State, Is.EqualTo(ReviewState.NotChecked), view.Status);
                Assert.That(view.PhotoChecks.Picked, Is.EqualTo(chip), "taking a verdict back keeps the chip picked");

                // Fix box: a drag inside the picked box moves it
                PhotoChip c = view.Session.Editor.Root.Photos![photo].Chips![chip];
                int x = c.X, y = c.Y;
                w.UpdateLayout();
                Click(ButtonCalled(view, "Fix box (F)"));
                GridPoint inside = new(c.X + (c.Width / 2.0), c.Y + (c.Height / 2.0));
                Assert.That(picture.EditStart!(inside, false), Is.True);
                picture.EditMove!(new GridPoint(inside.X + 6, inside.Y + 4));
                picture.EditEnd!();
                c = view.Session.Editor.Root.Photos![photo].Chips![chip];
                Assert.That(view.Status, Does.StartWith("Chip " + (chip + 1) + " fixed at "), view.Status);
                Assert.That(c.X, Is.EqualTo(x + 6));
                Assert.That(c.Y, Is.EqualTo(y + 4));
                Assert.That(c.State, Is.EqualTo(ReviewState.Fixed));

                // Add chip: a drag draws the box of a new chip
                w.UpdateLayout();
                Click(ButtonCalled(view, "Add chip"));
                Assert.That(picture.EditStart!(new GridPoint(40, 40), false), Is.True);
                picture.EditMove!(new GridPoint(100, 70));
                picture.EditEnd!();
                Assert.That(view.Status, Does.StartWith("Chip " + (stored + 1) + " added at "), view.Status);
                Assert.That(view.Session.Editor.Root.Photos![photo].Chips!.Count, Is.EqualTo(stored + 1));
                Assert.That(panel.List.ItemCount, Is.EqualTo(stored + 1));
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True);

                // closed: no chip is marked as picked any more
                check.IsChecked = false;
                Assert.That(view.PhotoCheckPanel, Is.Null);
                for (int i = 0; i < picture.Finds!.Count; i++)
                    Assert.That(picture.Finds[i].Picked, Is.False);
                Assert.That(picture.ShowBoxes, Is.False, "closed: the marks are drawn with the Chips switch only");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task Settings_OpensTheDisplayPage_AndASavedChoiceIsAppliedAndKept()
        {
            FolderPageData data = new("?card=" + Card1050);
            bool pins = UiSettings.Instance.PinNumbers;
            string names = UiSettings.Instance.NameStyle;
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ToggleButton pinNumbers = (ToggleButton)ButtonCalled(view, "Pin numbers");
                Assert.That(pinNumbers.IsChecked, Is.EqualTo(pins), "the View switch starts at the setting");

                Click(ButtonCalled(view, "Settings"));
                Assert.That(view.SettingsOpen, Is.True);
                SettingsPage page = view.OpenSettings();
                // pin numbers for every card turned over, and the ND way of writing active-low names
                page.DefaultControls["pins"].SelectedIndex = pins ? 1 : 0;
                page.DefaultControls["names"].SelectedIndex = 2;
                view.SettingsTab!.SaveCommand!.Execute(null);

                Assert.That(view.SettingsOpen, Is.False, "Save closes the tab");
                Assert.That(UiSettings.Instance.PinNumbers, Is.EqualTo(!pins));
                Assert.That(pinNumbers.IsChecked, Is.EqualTo(!pins), "the card in view is drawn by the new setting");
                Assert.That(view.Session!.Display.NameStyle, Is.EqualTo(SignalNameStyle.Subscript));
                // handed to the browser to keep, and what was kept is what a next visit reads back
                Assert.That(data.KeptTexts.ContainsKey(PageSettings.UiName), Is.True);
                Assert.That(data.KeptTexts.ContainsKey(PageSettings.NumbersName), Is.True);
                string folder = Path.Combine(data.Root, "kept-settings");
                PageSettings.Restore(data, folder);
                Assert.That(File.ReadAllText(Path.Combine(folder, "ui-settings.json")), Does.Contain("\"NameStyle\": \"subscript\""));
                Assert.That(File.Exists(Path.Combine(folder, "settings.json")), Is.True);

                // a View switch is a setting too: kept at once
                data.KeptTexts.Clear();
                pinNumbers.IsChecked = pins;
                Assert.That(UiSettings.Instance.PinNumbers, Is.EqualTo(pins));
                Assert.That(data.KeptTexts.ContainsKey(PageSettings.UiName), Is.True);
                w.Close();
            }
            finally
            {
                UiSettings.Instance.PinNumbers = pins;
                UiSettings.Instance.NameStyle = names;
                UiSettings.Instance.Save();
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task CheckBoxes_ListsTheStoredBoxesOfAnOriginalPage_AndTakesVerdictsAndBoxes()
        {
            // entry 2 of the "show" picker is card 1050's one original page, which has boxes stored
            FolderPageData data = new("?card=" + Card1050 + "&show=2");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ImageView picture = view.Picture;
                ToggleButton check = (ToggleButton)ButtonCalled(view, "Check boxes");
                Assert.That(check.IsEnabled, Is.False, "read-only");
                Assert.That(ButtonCalled(view, "Edit").IsEnabled, Is.True, "edit mode can be turned on with an original page in view");
                List<ReviewBox> boxes = view.Session!.Editor.Root.ReviewBoxes!;
                int stored = boxes.Count, parts = 0, first = 0;
                for (int i = 0; i < stored; i++)
                {
                    if (ReviewBoxes.IsText(boxes[i].Kind))
                        continue;
                    parts++;
                    if (first == 0)
                        first = i + 1;
                }
                Assert.That(parts, Is.GreaterThan(0));

                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(check.IsEnabled, Is.True);
                check.IsChecked = true;
                PageCheckPanel panel = view.PageCheckPanel!;
                // chip and gate boxes are listed and drawn; pin numbers and codes only when asked for
                Assert.That(panel.List.ItemCount, Is.EqualTo(parts));
                Assert.That(picture.Finds, Is.Not.Null);
                Assert.That(picture.Finds!.Count, Is.EqualTo(parts));
                Assert.That(picture.ShowBoxes, Is.True, "the picture view draws the boxes only with this on");
                Assert.That(panel.Summary, Does.Contain(parts.ToString(System.Globalization.CultureInfo.InvariantCulture)));

                // a pick in the list: the box is described, its fields filled, and it is marked as picked
                panel.List.SelectedIndex = 0;
                Assert.That(view.PageChecks.Picked, Is.EqualTo(first));
                Assert.That(panel.PickedText, Does.StartWith("Box: " + first + ", page 1, "));
                Assert.That(panel.Code.Text, Is.EqualTo(boxes[first - 1].Code ?? ""));
                bool marked = false;
                for (int i = 0; i < picture.Finds!.Count; i++)
                    marked |= picture.Finds[i].Picked && picture.Finds[i].Id == first;
                Assert.That(marked, Is.True);

                // a verdict with a type typed for it, and the same taken back
                panel.Type.Text = "7400";
                w.UpdateLayout();
                Click(ButtonCalled(view, "Reject (R)"));
                ReviewBox b = view.Session.Editor.Root.ReviewBoxes![first - 1];
                Assert.That(b.State, Is.EqualTo(ReviewState.Rejected), view.Status);
                Assert.That(b.Type, Is.EqualTo("7400"));
                view.PageChecks.Pick(first);
                w.UpdateLayout();
                Click(ButtonCalled(view, "Not checked (U)"));
                Assert.That(view.Session.Editor.Root.ReviewBoxes![first - 1].State, Is.EqualTo(ReviewState.NotChecked), view.Status);

                // Fix: a drag inside the picked box moves it, and the box stays picked
                view.PageChecks.Pick(first);
                b = view.Session.Editor.Root.ReviewBoxes![first - 1];
                double x = b.X, y = b.Y;
                w.UpdateLayout();
                Click(ButtonCalled(view, "Fix (F)"));
                GridPoint inside = new(b.X + (b.Width / 2.0), b.Y + (b.Height / 2.0));
                Assert.That(picture.EditStart!(inside, false), Is.True);
                picture.EditMove!(new GridPoint(inside.X + 6, inside.Y + 4));
                picture.EditEnd!();
                b = view.Session.Editor.Root.ReviewBoxes![first - 1];
                Assert.That(view.Status, Does.StartWith("Box " + first + " stored as fixed."), view.Status);
                Assert.That(b.X, Is.EqualTo(x + 6));
                Assert.That(b.Y, Is.EqualTo(y + 4));
                Assert.That(b.State, Is.EqualTo(ReviewState.Fixed));
                Assert.That(view.PageChecks.Picked, Is.EqualTo(first));

                // Add chip: a drag draws the box of a new chip, which is picked
                w.UpdateLayout();
                Click(ButtonCalled(view, "Add chip (C)"));
                Assert.That(picture.EditStart!(new GridPoint(40, 40), false), Is.True);
                picture.EditMove!(new GridPoint(100, 70));
                picture.EditEnd!();
                Assert.That(view.Session.Editor.Root.ReviewBoxes!.Count, Is.EqualTo(stored + 1), view.Status);
                Assert.That(view.PageChecks.Picked, Is.EqualTo(stored + 1));
                Assert.That(panel.List.ItemCount, Is.EqualTo(parts + 1));
                Assert.That(ButtonCalled(view, "Download card").IsEnabled, Is.True);

                // pin numbers and codes come when the list asks for them
                panel.Kind.SelectedItem = ReviewBoxes.KindPin;
                int pins = 0;
                for (int i = 0; i < stored; i++)
                    pins += boxes[i].Kind == ReviewBoxes.KindPin ? 1 : 0;
                Assert.That(panel.List.ItemCount, Is.EqualTo(pins));

                // closed: the boxes go from the page
                check.IsChecked = false;
                Assert.That(view.PageCheckPanel, Is.Null);
                Assert.That(picture.Finds, Is.Null);
                Assert.That(picture.ShowBoxes, Is.False);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task ZoomInAndZoomOut_ChangeTheDrawingsZoom()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                w.UpdateLayout();
                double before = view.Drawing.Zoom;
                Click(ButtonCalled(view, "Zoom in"));
                Assert.That(view.Drawing.Zoom, Is.EqualTo(before * 1.25).Within(before * 0.001));
                Click(ButtonCalled(view, "Zoom out"));
                Assert.That(view.Drawing.Zoom, Is.EqualTo(before).Within(before * 0.001));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task Overview_ListsTheCardsPages_AndAPageButtonDrawsIt()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Click(ButtonCalled(view, "Overview"));
                StackPanel panel = view.OpenOverview()!;
                Netlist n = view.Session!.Editor.Root;
                List<string> texts = new();
                List<Button> pages = new();
                for (int i = 0; i < panel.Children.Count; i++)
                {
                    if (panel.Children[i] is TextBlock t)
                        texts.Add(t.Text ?? "");
                    else if (panel.Children[i] is Button b && b.Tag is int)
                        pages.Add(b);
                }
                Assert.That(texts[0], Is.EqualTo(n.Sheet.Id + "  " + n.Sheet.Title));
                Assert.That(texts, Does.Contain("Pages (" + n.Pages!.Count + ")"));
                Assert.That(pages.Count, Is.EqualTo(n.Pages.Count));
                Assert.That((string)pages[0].Content!, Does.StartWith(n.Pages[0].Id + ".  ").And.Contain(" chips, ").And.Contain(" parts"));

                w.UpdateLayout();
                Click(pages[0]);
                Assert.That(view.Session.PageIndex, Is.EqualTo(0));
                Assert.That(view.Status, Is.EqualTo("Drawn page 1 of " + view.Session.PageCount + "."));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task Layouts_AreShownAddedRenamedAndDeleted()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                // read-only: a layout is drawing only
                Click(ButtonCalled(view, "Layouts"));
                w.UpdateLayout();
                ComboBox shown = Above<LayoutsPanel>(ButtonCalled(view, "New empty layout")).Shown;
                TextBox name = Above<LayoutsPanel>(shown).NameField;
                string first = view.Session!.Editor.ShownLayout;
                Assert.That(shown.SelectedItem, Is.EqualTo(first));
                Assert.That(shown.ItemCount, Is.EqualTo(1));
                Assert.That(ButtonCalled(view, "Delete this layout").IsEnabled, Is.False, "a sheet keeps at least one layout");

                name.Text = "auto";
                Click(ButtonCalled(view, "New empty layout"));
                Assert.That(view.Status, Is.EqualTo("New layout shown, every place drawn automatically: auto."));
                Assert.That(shown.ItemCount, Is.EqualTo(2));
                Assert.That(shown.SelectedItem, Is.EqualTo("auto"));

                // a name that is taken is refused, in the card's own words
                Click(ButtonCalled(view, "Copy this layout"));
                Assert.That(view.Session.Editor.LayoutNames.Count, Is.EqualTo(2), view.Status);

                name.Text = "second";
                Click(ButtonCalled(view, "Rename this layout"));
                Assert.That(view.Status, Is.EqualTo("Layout renamed: second."));
                Assert.That(shown.SelectedItem, Is.EqualTo("second"));

                shown.SelectedIndex = 0;
                Assert.That(view.Session.Editor.ShownLayout, Is.EqualTo(first));
                Assert.That(view.Status, Is.EqualTo("Layout shown: " + first + "."));

                shown.SelectedIndex = 1;
                w.UpdateLayout();
                Click(ButtonCalled(view, "Delete this layout"));
                Assert.That(view.Session.Editor.LayoutNames, Is.EqualTo(new List<string> { first }), view.Status);
                Assert.That(shown.ItemCount, Is.EqualTo(1));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task ScanBehind_FetchesTheOriginalPageAndDrawsItUnderTheDrawing()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ToggleButton scan = (ToggleButton)ButtonCalled(view, "Scan behind");
                Assert.That(scan.IsEnabled, Is.True);
                Assert.That(view.Drawing.Underlay, Is.Null);

                scan.IsChecked = true;
                await view.Work;
                Assert.That(view.Status, Does.StartWith("Page 1 behind the drawing. "), view.Status);
                Assert.That(view.Drawing.Underlay, Is.Not.Null);
                Assert.That(view.Drawing.UnderlayBox.Width, Is.GreaterThan(0));

                scan.IsChecked = false;
                await view.Work;
                Assert.That(view.Drawing.Underlay, Is.Null);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task AcceptRows_StoresTheRowLinesShownOnABoardPhoto()
        {
            // card 1056 has a photo of its component side and no rows stored, as the desktop's BoardRowsTests use it
            FolderPageData data = new("?card=" + Card1056 + "&show=3");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Button accept = ButtonCalled(view, "Accept rows");
                Assert.That(view.PhotoEdits.RowsStored, Is.False, "this test needs a card whose rows are not stored yet");
                Assert.That(accept.IsEnabled, Is.False, "read-only");
                ((ToggleButton)ButtonCalled(view, "Edit")).IsChecked = true;
                Assert.That(accept.IsEnabled, Is.False, "the grid is not shown");
                ((ToggleButton)ButtonCalled(view, "Grid")).IsChecked = true;
                Assert.That(accept.IsEnabled, Is.True);
                int shown = view.PhotoEdits.Rows.Count;

                w.UpdateLayout();
                Click(accept);
                Assert.That(view.PhotoEdits.RowsStored, Is.True, view.Status);
                Assert.That(view.Session!.Editor.Root.Pcb!.Rows!.Count, Is.EqualTo(shown));
                Assert.That(accept.IsEnabled, Is.False, "stored: nothing left to accept");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task Export_HandsTheDesktopProgramsExportsToTheBrowser()
        {
            FolderPageData data = new("?card=" + Card1050);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(ButtonCalled(view, "Export").IsEnabled, Is.True);
                string id = view.Session!.Netlist.Sheet.Id;

                view.Export(CardExportKind.Svg);
                Assert.That(data.DownloadName, Is.EqualTo(id + "-nd.svg"));
                Assert.That(data.DownloadText, Does.StartWith("<").And.Contain("<svg"));
                Assert.That(view.Status, Is.EqualTo(id + "-nd.svg handed to the browser as a download."));

                data.Downloads.Clear();
                view.Export(CardExportKind.KiCad);
                Assert.That(data.Downloads, Is.EqualTo(new List<string> { id + ".net", id + ".kicad_sch" }), view.Status);
                Assert.That(data.DownloadText, Does.Contain("kicad_sch"));
                Assert.That(view.Status, Does.StartWith(id + ".net and " + id + ".kicad_sch handed to the browser as downloads: ").And.Contain(" parts, "));

                view.Export(CardExportKind.Logisim);
                Assert.That(data.DownloadName, Is.EqualTo(id + ".circ"), view.Status);
                view.Export(CardExportKind.Verilog);
                Assert.That(data.DownloadName, Is.EqualTo(id + ".v"), view.Status);
                Assert.That(data.DownloadText, Does.Contain("module"));
                view.Export(CardExportKind.VerilogFpga);
                Assert.That(view.Status, Does.Contain("extra inputs of the top module"), view.Status);

                view.ExportPng();
                Assert.That(data.DownloadName, Is.EqualTo(id + ".png"), view.Status);
                // a PNG file starts with the bytes 137 'P' 'N' 'G'
                Assert.That(data.DownloadBytes.Length, Is.GreaterThan(1000));
                Assert.That(data.DownloadBytes[1], Is.EqualTo((byte)'P'));
                Assert.That(data.DownloadBytes[2], Is.EqualTo((byte)'N'));
                Assert.That(data.DownloadBytes[3], Is.EqualTo((byte)'G'));
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheViewSwitches_ChangeWhatTheDrawingShows()
        {
            FolderPageData data = new("?card=" + Card1050);
            DisplaySettings before = UiSettings.Instance.ToDefaults();
            string? theme = UiSettings.Instance.Theme;
            bool supplyBefore = UiSettings.Instance.ShowSupplyPorts;
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                ToggleButton pins = (ToggleButton)ButtonCalled(view, "Pin numbers");
                ToggleButton modern = (ToggleButton)ButtonCalled(view, "Modern symbols");
                ToggleButton supply = (ToggleButton)ButtonCalled(view, "Supply ports");
                Assert.That(pins.IsEnabled, Is.True);
                Assert.That(pins.IsChecked, Is.True, "the buttons show what the drawing shows");
                Assert.That(modern.IsChecked, Is.False);
                Assert.That(supply.IsChecked, Is.True);

                pins.IsChecked = false;
                Assert.That(view.Session!.Display.PinNumbers, Is.False);
                modern.IsChecked = true;
                Assert.That(view.Session.Display.Symbols, Is.EqualTo(SymbolStyle.Modern));
                supply.IsChecked = false;
                Assert.That(view.Session.ShowSupplyPorts, Is.False);
                ((ToggleButton)ButtonCalled(view, "Positions")).IsChecked = false;
                Assert.That(view.Session.Display.BoardPositions, Is.False);
                ((ToggleButton)ButtonCalled(view, "Port arrows")).IsChecked = false;
                Assert.That(view.Session.Display.PortArrows, Is.False);
                ((ToggleButton)ButtonCalled(view, "Buses")).IsChecked = false;
                Assert.That(view.Session.Display.Buses, Is.False);
                Assert.That(view.Session.Editor.Modified, Is.False, "a view switch does not change the card");

                pins.IsChecked = true;
                Assert.That(view.Session.Display.PinNumbers, Is.True);
                w.Close();
            }
            finally
            {
                // a View switch is a setting for every card, saved at once: the settings the other
                // tests read are put back as they were
                UiSettings.Instance.FromDefaults(before);
                UiSettings.Instance.Theme = theme;
                UiSettings.Instance.ShowSupplyPorts = supplyBefore;
                UiSettings.Instance.Save();
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task APhotoNamedInTheAddress_IsFetchedAndShown()
        {
            // entry 1 of the "show" picker is the drawing, 2 the card's one original page, 3 its first photo
            FolderPageData data = new("?card=" + Card1050 + "&show=3");
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(File.Exists(data.Root + "/sheets/nord-10/1050-sync-modem-buffer-files/photos/322049-component-side-I-old.jpg"), Is.True, view.Status);
                Assert.That(ButtonCalled(view, "Chips").IsEnabled, Is.True, view.Status);
                // a board photo takes changes too (its corners, the row lines, a chip box), so edit
                // mode is offered on it since 2026-12-25; the simulation still needs the drawing
                Assert.That(ButtonCalled(view, "Edit").IsEnabled, Is.True, "a board photo can be edited");
                Assert.That(ButtonCalled(view, "Step").IsEnabled, Is.False, "the drawing is not in view");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        // The page for the web browser is built without the board photos of the ND-500 cards. Each of those photos
        // says where it is in the ND PCB catalogue, and the page fetches it from the catalogue's web site.
        private const string CardSequencer = "nd-500/324306-5106-sequencer.rsc";
        private const string SequencerPhoto = "sheets/nd-500/324306-5106-sequencer-files/photos/324306-component-side-B.jpg";
        private const string SequencerPhotoOnTheWeb = "https://ndlib.hackercorp.no/pcb/324306/324306-Component%20Side%20-%20PCB%20Version%20B.jpg";

        [AvaloniaTest]
        public async Task APhotoThePageDoesNotCarry_IsFetchedFromTheCatalogueSite()
        {
            // entry 1 of the "show" picker is the drawing, 2 to 8 the seven original pages, 9 the first photo
            FolderPageData data = new("?card=" + CardSequencer + "&show=9") { LeftOut = "/photos/" };
            data.WebFiles[SequencerPhotoOnTheWeb] = Path.Combine(TestContext.CurrentContext.TestDirectory, SequencerPhoto);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(data.WebAsked, Is.EqualTo(new List<string> { SequencerPhotoOnTheWeb }), view.Status);
                Assert.That(File.Exists(data.Root + "/" + SequencerPhoto), Is.True, view.Status);
                Assert.That(view.Status, Does.Contain("324306-component-side-B.jpg: ").And.Contain(" pixels."), "the photo is shown");
                // an original page is on the page's own site, and is never asked for anywhere else
                Assert.That(File.Exists(data.Root + "/sheets/nd-500/324306-5106-sequencer-files/sources/ND-324306-E1-EN-p-01.png"), Is.False, "not shown yet, so not fetched");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task APhotoTheCatalogueSiteDoesNotHandOver_IsSaidPlainly()
        {
            // the other site refuses (it does not let this page read it, or it is down): no picture, and the status
            // line names the photo and the address that was tried
            FolderPageData data = new("?card=" + CardSequencer + "&show=9") { LeftOut = "/photos/" };
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(data.WebAsked, Is.EqualTo(new List<string> { SequencerPhotoOnTheWeb }), view.Status);
                Assert.That(File.Exists(data.Root + "/" + SequencerPhoto), Is.False);
                Assert.That(view.Status, Does.Contain("The photo 324306-component-side-B.jpg is not on this page, and it could not be fetched from the ND PCB catalogue's site ("
                    + SequencerPhotoOnTheWeb + ")"), view.Status);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        // Card 3023 has no photo file; it links its photos in the ND PCB catalogue. The "show" picker lists the
        // linked photos that have a place in the catalogue, and a picked one is fetched from the catalogue's site.
        private const string CardMegalink = "nd-100/3023-n-100-megalink-interface.rsc";
        private const string MegalinkPhotoOnTheWeb = "https://ndlib.hackercorp.no/pcb/322623/322623-Component%20Side%20-%20PCB%20Version%20D.jpg";

        [AvaloniaTest]
        public async Task APhotoTheCardOnlyLinks_IsFetchedFromTheCatalogueSite()
        {
            int sources = NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3023-n-100-megalink-interface.rsc")).Sources?.Count ?? 0;
            // entry 1 is the drawing, then the original pages, then the first linked photo
            FolderPageData data = new("?card=" + CardMegalink + "&show=" + (sources + 2).ToString(System.Globalization.CultureInfo.InvariantCulture));
            data.WebFiles[MegalinkPhotoOnTheWeb] = Path.Combine(TestContext.CurrentContext.TestDirectory, SequencerPhoto);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                Assert.That(data.WebAsked, Is.EqualTo(new List<string> { MegalinkPhotoOnTheWeb }), view.Status);
                Assert.That(view.Status, Does.Contain(MegalinkPhotoOnTheWeb + ": ").And.Contain(" pixels."), "the photo is shown");
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task ALinkedPhotoTheCatalogueSiteDoesNotHandOver_IsSaidPlainly()
        {
            int sources = NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3023-n-100-megalink-interface.rsc")).Sources?.Count ?? 0;
            FolderPageData data = new("?card=" + CardMegalink + "&show=" + (sources + 2).ToString(System.Globalization.CultureInfo.InvariantCulture));
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(data.WebAsked, Is.EqualTo(new List<string> { MegalinkPhotoOnTheWeb }), view.Status);
                Assert.That(view.Status, Does.Contain("the photo could not be fetched from the ND PCB catalogue's site (" + MegalinkPhotoOnTheWeb + ")")
                    .And.Contain("catalogue.webAddress"), view.Status);
                w.Close();
            }
            finally
            {
                data.Remove();
            }
        }

        [AvaloniaTest]
        public async Task TheWholeCardView_ListsTheBlocks_AndATickFoldsOne()
        {
            FolderPageData data = new("?card=" + Card3207);
            try
            {
                Window w = await ShowAsync(data);
                MainView view = (MainView)w.Content!;
                Assert.That(view.Session, Is.Not.Null, view.Status);
                ((ToggleButton)ButtonCalled(view, "Whole card")).IsChecked = true;
                w.UpdateLayout();
                CheckBox tick = TickCalled(view, "DIFF_SCSI");
                Assert.That(tick.IsChecked, Is.True);
                tick.IsChecked = false;
                Assert.That(view.Status, Is.EqualTo("Block DIFF_SCSI is folded into a small box."));
                // the page folds the block after the tick's own handler has returned (a posted job)
                Dispatcher.UIThread.RunJobs();
                Assert.That(view.Session!.HiddenBlocks.Contains("DIFF_SCSI"), Is.True);
                // remembered in the settings, which the browser keeps: folded again at the next look
                Assert.That(UiSettings.Instance.HiddenBlocks[HiddenKey3207], Is.EqualTo(new List<string> { "DIFF_SCSI" }));
                Assert.That(data.KeptTexts[PageSettings.UiName], Does.Contain("DIFF_SCSI"));
                view.Session.SetHiddenBlocks(new List<string>());
                ((ToggleButton)ButtonCalled(view, "Whole card")).IsChecked = false;
                UiSettings.Instance.HiddenBlocks[HiddenKey3207] = new List<string> { "DIFF_SCSI" };
                ((ToggleButton)ButtonCalled(view, "Whole card")).IsChecked = true;
                Assert.That(view.Session.HiddenBlocks.Contains("DIFF_SCSI"), Is.True);
                w.Close();
            }
            finally
            {
                // the next run starts with nothing folded
                UiSettings.Instance.HiddenBlocks.Remove(HiddenKey3207);
                UiSettings.Instance.Save();
                data.Remove();
            }
        }

        // The page in a window, with its start (card list, catalogue, the card named in the address) finished.
        private static async Task<Window> ShowAsync(FolderPageData data)
        {
            Window w = new() { Width = 1600, Height = 900, Content = new MainView(data) };
            w.Show();
            await SettleAsync((MainView)w.Content!);
            w.UpdateLayout();
            return w;
        }

        // Waits for the work the page started, and for the work that work started (the start opens
        // the card named in the address, the card picks its entry in the "show" picker).
        private static async Task SettleAsync(MainView view)
        {
            Task work;
            do
            {
                work = view.Work;
                await work;
            }
            while (!ReferenceEquals(work, view.Work));
        }

        private static void Click(Button button) => button.RaiseEvent(new RoutedEventArgs(Button.ClickEvent));

        // The button with this text, wherever the frame put it (the tool row is built by RetroFrame).
        private static Button ButtonCalled(MainView view, string text) => ButtonCalled(view, text, 1);

        // The same, for a text two buttons carry: the first is the one in the tool row, the second
        // the one of the panel under the drawing (Make block).
        private static Button ButtonCalled(MainView view, string text, int which)
        {
            int seen = 0;
            using IEnumerator<Visual> all = view.GetVisualDescendants().GetEnumerator();
            while (all.MoveNext())
            {
                if (all.Current is Button b && b.Content is string s && s == text && ++seen == which)
                    return b;
            }
            throw new AssertionException("The page has no button number " + which + " called " + text + ".");
        }

        // The panel a button is in.
        private static T Above<T>(Visual below)
            where T : class
        {
            Visual? v = below;
            while (v != null && v is not T)
                v = v.GetVisualParent();
            return v as T ?? throw new AssertionException("The control is not inside a " + typeof(T).Name + ".");
        }

        // The tick box of a block in the "Blocks on the plane" list.
        private static CheckBox TickCalled(MainView view, string block)
        {
            using IEnumerator<Visual> all = view.GetVisualDescendants().GetEnumerator();
            while (all.MoveNext())
            {
                if (all.Current is CheckBox c && c.Content is TextBlock t && t.Text == block)
                    return c;
            }
            throw new AssertionException("The page has no tick box for the block " + block + ".");
        }

        private static bool Has(Netlist n, string reference)
        {
            for (int i = 0; i < n.Parts.Count; i++)
            {
                if (n.Parts[i].Ref == reference)
                    return true;
            }
            return false;
        }

        /// <summary>
        /// The page's data taken from the cards and the catalogue beside the tests: the card list
        /// and the catalogue zip are made as the publish step makes them, a card or picture is
        /// read from the sheets folder. The page keeps what it fetched in a folder of its own
        /// under the test work folder, removed by <see cref="Remove"/>.
        /// </summary>
        private sealed class FolderPageData : IPageData
        {
            private static readonly string Source = TestContext.CurrentContext.TestDirectory;

            // made once: reading every card of the library takes a while
            private static byte[]? _cards;
            private static byte[]? _catalog;

            public FolderPageData(string query)
            {
                Query = query;
                Root = Path.Combine(TestContext.CurrentContext.WorkDirectory, "pagedata", Guid.NewGuid().ToString("N")).Replace('\\', '/');
            }

            public string Root { get; }

            public string Query { get; }

            public string DownloadName { get; private set; } = "";

            public string DownloadText { get; private set; } = "";

            // a file whose name under data/ has this text in it is not on the page's site (the page build left it out)
            public string? LeftOut { get; init; }

            // what the other web site hands over: full address to the file with the bytes
            public Dictionary<string, string> WebFiles { get; } = new(System.StringComparer.Ordinal);

            // every address asked for at another web site, in order
            public List<string> WebAsked { get; } = new();

            public Task<byte[]> FetchWebAsync(string address)
            {
                WebAsked.Add(address);
                if (!WebFiles.TryGetValue(address, out string? file))
                    return Task.FromException<byte[]>(new System.Net.Http.HttpRequestException("the other site did not hand the file over"));
                return Task.FromResult(File.ReadAllBytes(file));
            }

            public Task<byte[]> FetchAsync(string relative)
            {
                if (relative == "cards.txt")
                    return Task.FromResult(_cards ??= Cards());
                if (relative == "catalog.zip")
                    return Task.FromResult(_catalog ??= Catalog());
                if (LeftOut != null && relative.Contains(LeftOut, StringComparison.Ordinal))
                    return Task.FromException<byte[]>(new FileNotFoundException(relative + " is not on the page's site"));
                // a file that is not there fails as a fetch of a missing file does: the page reports it
                return Task.FromResult(File.ReadAllBytes(Path.Combine(Source, relative)));
            }

            public void Download(string name, string text)
            {
                DownloadName = name;
                DownloadText = text;
                Downloads.Add(name);
            }

            // every name handed over, in order (KiCad hands over two files)
            public List<string> Downloads { get; } = new();

            public byte[] DownloadBytes { get; private set; } = System.Array.Empty<byte>();

            public void Download(string name, byte[] bytes)
            {
                DownloadName = name;
                DownloadBytes = bytes;
                Downloads.Add(name);
            }

            // what the page handed over to keep for the next visit, by name
            public Dictionary<string, string> KeptTexts { get; } = new(System.StringComparer.Ordinal);

            public string? Kept(string name) => KeptTexts.TryGetValue(name, out string? text) ? text : null;

            public string? Keep(string name, string text)
            {
                KeptTexts[name] = text;
                return null;
            }

            public void Remove()
            {
                if (Directory.Exists(Root))
                    Directory.Delete(Root, true);
            }

            private static byte[] Cards()
            {
                string sheets = Path.Combine(Source, "sheets");
                List<string> problems = new();
                List<CardEntry> cards = CardLibrary.Scan(sheets, problems);
                return Encoding.UTF8.GetBytes(CardIndex.Write(cards, sheets));
            }

            // every catalogue JSON file under its path in catalog/, as the publish step zips them
            private static byte[] Catalog()
            {
                string folder = Path.Combine(Source, "catalog");
                string[] files = Directory.GetFiles(folder, "*.json", SearchOption.AllDirectories);
                using MemoryStream ms = new();
                using (ZipArchive zip = new(ms, ZipArchiveMode.Create, leaveOpen: true))
                {
                    for (int i = 0; i < files.Length; i++)
                    {
                        string name = Path.GetRelativePath(folder, files[i]).Replace('\\', '/');
                        if (name.StartsWith("symbols/", StringComparison.Ordinal))
                            continue;
                        ZipArchiveEntry entry = zip.CreateEntry(name);
                        using Stream to = entry.Open();
                        byte[] bytes = File.ReadAllBytes(files[i]);
                        to.Write(bytes, 0, bytes.Length);
                    }
                }
                return ms.ToArray();
            }
        }
    }
}

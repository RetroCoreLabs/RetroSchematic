//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Text;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Bus use, all cards: every backplane signal each card uses (ND-100 plugs A, B and C,
    /// NORD-10 card-edge fingers), and for the picked signal every chip pin it reaches through the
    /// card's blocks, with what the pin does. Clicking a chip opens its card, goes into its block
    /// and picks it. The list can be saved as a Markdown report.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The content of the desktop program's Bus use window, and of the web page's Bus use panel
    /// under the drawing. What differs between the two is asked of the host
    /// (<see cref="IBusUseHost"/>).
    /// </para>
    /// </remarks>
    public sealed class BusUsePanel : UserControl
    {
        private readonly IBusUseHost _host;
        private readonly ComboBox _bus = new() { Width = 220 };
        private readonly ListBox _signals = UiFonts.Mono(new ListBox());
        private readonly ListBox _chips = UiFonts.Mono(new ListBox());
        private readonly TextBlock _status = new() { TextWrapping = TextWrapping.Wrap };
        private readonly Button _save = new() { Content = "Save report as Markdown..." };
        private readonly Button _reload = new() { Content = "Read the cards again" };
        private readonly List<BusSignalUse> _all = new();
        private readonly List<BusSignalUse> _shown = new();

        /// <summary>
        /// Builds the panel and reads the cards.
        /// </summary>
        /// <param name="host">
        /// The window or page the panel is in.
        /// </param>
        public BusUsePanel(IBusUseHost host)
        {
            _host = host;
            _bus.ItemsSource = new[] { "All buses", "ND-100 (plugs A, B, C)", "NORD-10 (edge fingers)", "ND-500 (plugs A, B, C, D)" };
            _bus.SelectedIndex = 0;
            _bus.SelectionChanged += OnBusPicked;
            _host.BindButton(_save, "ui.bus-use.save-report", OnSave);
            _host.BindButton(_reload, "ui.bus-use.read-again", OnReload);
            StackPanel bar = new() { Orientation = Orientation.Horizontal, Spacing = 10, Margin = new Avalonia.Thickness(10) };
            bar.Children.Add(_bus);
            bar.Children.Add(_reload);
            bar.Children.Add(_save);

            _signals.SelectionChanged += OnSignalPicked;
            _chips.DoubleTapped += OnChipTapped;
            _chips.Tapped += OnChipTapped;

            Grid grid = new() { RowDefinitions = new RowDefinitions("Auto,Auto,*,Auto,*,Auto"), Margin = new Avalonia.Thickness(10, 0, 10, 10) };
            TextBlock head1 = new() { Text = "Signals: card, label as printed, backplane pin(s), bus catalogue name, D = the card drives it, R = the card reads it", Margin = new Avalonia.Thickness(0, 0, 0, 4) };
            TextBlock head2 = new() { Text = "Chip pins of the picked signal (click one to show it on its card): block, part, type, pin, pin name, what it does", Margin = new Avalonia.Thickness(0, 8, 0, 4) };
            Grid.SetRow(bar, 0);
            Grid.SetRow(head1, 1);
            Grid.SetRow(_signals, 2);
            Grid.SetRow(head2, 3);
            Grid.SetRow(_chips, 4);
            Grid.SetRow(_status, 5);
            grid.Children.Add(bar);
            grid.Children.Add(head1);
            grid.Children.Add(_signals);
            grid.Children.Add(head2);
            grid.Children.Add(_chips);
            grid.Children.Add(_status);
            Content = grid;
            Load();
        }

        /// <summary>
        /// Gets every signal found, all cards and buses.
        /// </summary>
        public IReadOnlyList<BusSignalUse> All => _all;

        /// <summary>
        /// Gets the signals listed now (after the bus filter).
        /// </summary>
        public IReadOnlyList<BusSignalUse> Shown => _shown;

        /// <summary>
        /// Gets the status line's text.
        /// </summary>
        public string Status => _status.Text ?? "";

        /// <summary>
        /// Picks the bus filter.
        /// </summary>
        /// <param name="index">
        /// 0 = all buses, 1 = ND-100, 2 = NORD-10.
        /// </param>
        public void PickBus(int index) => _bus.SelectedIndex = index;

        /// <summary>
        /// Reads the cards and fills the list.
        /// </summary>
        public void Load()
        {
            _all.Clear();
            StringBuilder note = new();
            SheetSession? open = _host.Session;
            string? catalogFolder = open?.Editor.Catalog?.Folder ?? _host.CatalogFolder;
            ChipCatalog? catalog = catalogFolder == null ? null : new ChipCatalog(catalogFolder);
            // the library beside the catalogue, with the open sheet as it is on screen in place
            // of its file (BusUse.OfLibrary, shared with the MCP server)
            _all.AddRange(BusUse.OfLibrary(CardLibrary.FolderBeside(catalogFolder), catalog, open?.Editor.Root, open?.SheetPath, note, out int cardCount));
            _status.Text = cardCount + " card(s), " + _all.Count + " backplane signals. " + note;
            Fill();
        }

        /// <summary>
        /// Opens the picked chip's card, goes into its block and picks the chip.
        /// </summary>
        public void GoToChip()
        {
            int i = _signals.SelectedIndex, k = _chips.SelectedIndex;
            if (i < 0 || i >= _shown.Count || k < 0 || k >= _shown[i].Chips.Count)
                return;
            BusSignalUse u = _shown[i];
            _host.ShowBusChip(u.SheetFile, u.Chips[k].Path, u.Chips[k].Part);
        }

        /// <summary>
        /// Picks a signal and one of its chip pins.
        /// </summary>
        /// <param name="signal">
        /// The signal's place in the list shown.
        /// </param>
        /// <param name="chip">
        /// The chip pin's place in the signal's list.
        /// </param>
        public void Pick(int signal, int chip)
        {
            _signals.SelectedIndex = signal;
            _chips.SelectedIndex = chip;
        }

        /// <summary>
        /// Shows a chip of the report on the sheet shown: back to the card's top level, into the
        /// chip's blocks, and the chip picked.
        /// </summary>
        /// <param name="session">
        /// The sheet shown, the chip's card.
        /// </param>
        /// <param name="path">
        /// The blocks down to the chip, separated by <c>/</c>; empty for the top level.
        /// </param>
        /// <param name="part">
        /// The chip's reference.
        /// </param>
        /// <returns>
        /// The words for the status line: where the chip is, or why a block could not be opened.
        /// </returns>
        public static string ShowChip(SheetSession session, string path, string part)
        {
            while (session.LevelNames().Count > 1)
                session.LeaveInstance();
            try
            {
                if (path.Length > 0)
                {
                    string[] steps = path.Split('/');
                    for (int i = 0; i < steps.Length; i++)
                        session.OpenInstance(steps[i]);
                }
            }
            catch (SheetEditException ex)
            {
                // the block path came from the report, which may be older than the sheet
                return "Bus use: " + ex.Message;
            }
            session.Select("part:" + part);
            return "Bus use: part " + part + (path.Length > 0 ? " inside " + path : "") + ".";
        }

        /// <summary>
        /// Takes the panel's buttons off the host's named commands; called when the window or
        /// panel it is in goes away.
        /// </summary>
        public void Release() => _host.UnbindButtons(new Control[] { _save, _reload });

        private void OnBusPicked(object? sender, SelectionChangedEventArgs e) => Fill();

        private void OnSignalPicked(object? sender, SelectionChangedEventArgs e) => ShowChips();

        private void OnChipTapped(object? sender, TappedEventArgs e) => GoToChip();

        private void OnReload(object? sender, RoutedEventArgs e) => Load();

        private async void OnSave(object? sender, RoutedEventArgs e)
        {
            string? said = await _host.SaveReportAsync("BUS-USE.md", BusUse.ToMarkdown(new List<BusSignalUse>(_shown)));
            if (said != null)
                _status.Text = said;
        }

        private void Fill()
        {
            _shown.Clear();
            List<string> lines = new();
            int pick = _bus.SelectedIndex;
            for (int i = 0; i < _all.Count; i++)
            {
                BusSignalUse u = _all[i];
                if ((pick == 1 && u.Bus != MachineBus.Nd100) || (pick == 2 && u.Bus != MachineBus.Nord10) || (pick == 3 && u.Bus != MachineBus.Nd500))
                    continue;
                _shown.Add(u);
                lines.Add(string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0,-6} {1,-12} {2,-22} {3,-12} {4}{5}",
                    u.Card, u.Signal, string.Join(" ", u.BackplanePins), u.CatalogueName ?? "", u.Driven ? "D" : "-", u.Received ? "R" : "-"));
            }
            _signals.ItemsSource = lines;
            _chips.ItemsSource = Array.Empty<string>();
        }

        private void ShowChips()
        {
            int i = _signals.SelectedIndex;
            if (i < 0 || i >= _shown.Count)
            {
                _chips.ItemsSource = Array.Empty<string>();
                return;
            }
            List<string> lines = new();
            BusSignalUse u = _shown[i];
            for (int k = 0; k < u.Chips.Count; k++)
            {
                BusChipPin c = u.Chips[k];
                lines.Add(string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0,-28} {1,-7} {2,-12} {3,-4} {4,-7} {5}",
                    c.Path.Length == 0 ? "(top)" : c.Path, c.Part, c.Type + (c.ReadFrom != null ? "*" : ""), c.Pin, c.PinName, BusUse.RoleText(c)));
            }
            if (u.Chips.Count == 0)
                lines.Add("No chip pin on this signal (a supply, or not read yet).");
            _chips.ItemsSource = lines;
        }
    }
}

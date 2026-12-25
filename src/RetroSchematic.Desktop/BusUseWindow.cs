//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Platform.Storage;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Bus use, all cards: every backplane signal each card uses (ND-100 plugs A, B and C,
    /// NORD-10 card-edge fingers), and for the picked signal every chip pin it reaches through the
    /// card's blocks, with what the pin does. Clicking a chip opens its card, goes into its block
    /// and picks it. The list can be saved as a Markdown report.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The window is a frame: its content is <see cref="BusUsePanel"/>, which the web page shows
    /// too. The window gives the panel what a desktop program has: the main window's named
    /// commands and a place on disk for the report.
    /// </para>
    /// </remarks>
    public sealed class BusUseWindow : Window, IBusUseHost
    {
        private readonly MainWindow _main;
        private readonly BusUsePanel _panel;

        /// <summary>
        /// Builds the window and reads the cards.
        /// </summary>
        /// <param name="main">
        /// The main window: its open sheet, its catalogue, and where a clicked chip is shown.
        /// </param>
        public BusUseWindow(MainWindow main)
        {
            _main = main;
            Title = "Bus use - all cards";
            Icon = new WindowIcon(Avalonia.Platform.AssetLoader.Open(new Uri("avares://RetroSchematic/Assets/RetroSchematic.ico")));
            Width = 1100;
            Height = 820;
            this.Bind(BackgroundProperty, this.GetResourceObservable("UiWindowBrush"));
            _panel = new BusUsePanel(this);
            Content = _panel;
            // the buttons carry the main window's named commands while this window is open
            Closed += (s, e) => _panel.Release();
        }

        /// <summary>
        /// Gets every signal found, all cards and buses.
        /// </summary>
        public IReadOnlyList<BusSignalUse> All => _panel.All;

        /// <summary>
        /// Gets the signals listed now (after the bus filter).
        /// </summary>
        public IReadOnlyList<BusSignalUse> Shown => _panel.Shown;

        /// <summary>
        /// Gets the status line's text.
        /// </summary>
        public string Status => _panel.Status;

        /// <inheritdoc/>
        SheetSession? IBusUseHost.Session => _main.Session;

        /// <inheritdoc/>
        string? IBusUseHost.CatalogFolder => ChipCatalog.Find(AppContext.BaseDirectory);

        /// <summary>
        /// Picks the bus filter.
        /// </summary>
        /// <param name="index">
        /// 0 = all buses, 1 = ND-100, 2 = NORD-10.
        /// </param>
        public void PickBus(int index) => _panel.PickBus(index);

        /// <summary>
        /// Reads the cards and fills the list.
        /// </summary>
        public void Load() => _panel.Load();

        /// <summary>
        /// Opens the picked chip's card, goes into its block and picks the chip.
        /// </summary>
        public void GoToChip() => _panel.GoToChip();

        /// <summary>
        /// Picks a signal and one of its chip pins.
        /// </summary>
        /// <param name="signal">
        /// The signal's place in the list shown.
        /// </param>
        /// <param name="chip">
        /// The chip pin's place in the signal's list.
        /// </param>
        public void Pick(int signal, int chip) => _panel.Pick(signal, chip);

        /// <inheritdoc/>
        void IBusUseHost.BindButton(Button button, string command, EventHandler<RoutedEventArgs> click)
            => _main.Bind(command, button, (s, e) => click(s, e));

        /// <inheritdoc/>
        void IBusUseHost.UnbindButtons(Control[] buttons) => _main.Unbind(buttons);

        /// <inheritdoc/>
        void IBusUseHost.ShowBusChip(string sheetFile, string path, string part) => _main.ShowBusChip(sheetFile, path, part);

        /// <inheritdoc/>
        async Task<string?> IBusUseHost.SaveReportAsync(string suggestedName, string markdown)
        {
            IStorageFile? file = await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions
            {
                Title = "Save the bus use report",
                SuggestedFileName = suggestedName,
                DefaultExtension = "md",
                FileTypeChoices = new[] { new FilePickerFileType("Markdown") { Patterns = new[] { "*.md" } } },
            });
            string? path = file?.TryGetLocalPath();
            if (path == null)
                return null;
            try
            {
                File.WriteAllText(path, markdown);
                return "Saved " + path;
            }
            catch (Exception ex) when (ex is IOException || ex is UnauthorizedAccessException)
            {
                return "Could not save " + path + ": " + ex.Message;
            }
        }
    }
}

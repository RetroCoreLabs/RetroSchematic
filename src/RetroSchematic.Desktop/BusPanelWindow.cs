//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia;
using Avalonia.Controls;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The bus panel in a window of its own: drives the simulated card's bus from address and
    /// value boxes. The panel itself is <see cref="BusPanel"/>, which the web page shows too;
    /// this window puts the main window's named commands on its buttons.
    /// </summary>
    public sealed class BusPanelWindow : Window
    {
        private readonly MainWindow _main;
        private readonly BusPanel _panel;

        /// <summary>
        /// Opens over the main window for the sheet shown; the bus starts as the sheet's bus field.
        /// </summary>
        /// <param name="main">
        /// The main window: its simulation is the one driven.
        /// </param>
        public BusPanelWindow(MainWindow main)
        {
            _main = main;
            Title = "Bus panel";
            Icon = new WindowIcon(Avalonia.Platform.AssetLoader.Open(new Uri("avares://RetroSchematic/Assets/RetroSchematic.ico")));
            Width = 760;
            Height = 520;
            this.Bind(BackgroundProperty, this.GetResourceObservable("UiWindowBrush"));

            _panel = new BusPanel(main);
            _main.Bind("ui.bus-panel.write", _panel.WriteButton, (s, e) => DoWrite());
            _main.Bind("ui.bus-panel.read", _panel.ReadButton, (s, e) => DoRead());
            _main.Bind("ui.bus-panel.set-address", _panel.SetAddressButton, (s, e) => DoSetAddress());
            _main.Bind("ui.bus-panel.set-data", _panel.SetDataButton, (s, e) => DoSetData());
            _main.Bind("ui.bus-panel.let-data-go", _panel.LetDataGoButton, (s, e) => Steps("set BD = Z"));
            _main.Bind("ui.bus-panel.read-data", _panel.ReadDataButton, (s, e) => Steps("read BD"));
            _main.Bind("ui.bus-panel.strobe", _panel.StrobeButton, (s, e) => DoStrobe());
            // the buttons carry the main window's named commands while this window is open
            Closed += (s, e) => _main.Unbind(_panel.WriteButton, _panel.ReadButton, _panel.SetAddressButton, _panel.SetDataButton, _panel.LetDataGoButton, _panel.ReadDataButton, _panel.StrobeButton);
            Content = _panel;
        }

        /// <summary>
        /// The address box: 0x, 0o, 0b or decimal.
        /// </summary>
        public TextBox Address => _panel.Address;

        /// <summary>
        /// The value box: 0x, 0o, 0b or decimal.
        /// </summary>
        public TextBox Value => _panel.Value;

        /// <summary>
        /// The bus signal the Strobe button pulses.
        /// </summary>
        public TextBox Strobe => _panel.Strobe;

        /// <summary>
        /// How long the strobe is active, in ns.
        /// </summary>
        public TextBox StrobeNs => _panel.StrobeNs;

        /// <summary>
        /// What the last button did, or why it was refused.
        /// </summary>
        public TextBox Output => _panel.Output;

        /// <summary>
        /// The bus picked: NORD-10 or ND-100.
        /// </summary>
        public MachineBus Bus => _panel.Bus;

        /// <summary>
        /// Picks the bus, as the box would.
        /// </summary>
        /// <param name="bus">
        /// NORD-10 or ND-100.
        /// </param>
        public void PickBus(MachineBus bus) => _panel.PickBus(bus);

        /// <summary>
        /// Write: an IOX write of the value to the address.
        /// </summary>
        public void DoWrite() => _panel.DoWrite();

        /// <summary>
        /// Read: an IOX read of the address.
        /// </summary>
        public void DoRead() => _panel.DoRead();

        /// <summary>
        /// Set address: the address lines get the address.
        /// </summary>
        public void DoSetAddress() => _panel.DoSetAddress();

        /// <summary>
        /// Set data: BD gets the value.
        /// </summary>
        public void DoSetData() => _panel.DoSetData();

        /// <summary>
        /// Strobe: the signal is active for the time given.
        /// </summary>
        public void DoStrobe() => _panel.DoStrobe();

        /// <summary>
        /// Runs steps on the main window's simulation with the bus picked, and shows what they did.
        /// </summary>
        /// <param name="script">
        /// The steps.
        /// </param>
        public void Steps(string script) => _panel.Steps(script);
    }
}

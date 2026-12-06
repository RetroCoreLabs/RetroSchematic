//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The bus panel: drives the simulated card's bus from address and value boxes. Write and
    /// Read play the IOX cycle of the bus catalogue; Set address, Set data, Let data go and Read
    /// data drive or read whole line groups; Strobe pulses one bus signal. Every button runs
    /// simulator script steps, so the drawing colours and the signal plot follow.
    /// </summary>
    public sealed class BusPanelWindow : Window
    {
        private readonly MainWindow _main;
        private readonly ComboBox _bus = new() { ItemsSource = new[] { "NORD-10", "ND-100" }, MinWidth = 110 };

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
            MachineBus sheetBus = main.Session?.Netlist.Sheet.Bus ?? MachineBus.Unknown;
            _bus.SelectedIndex = sheetBus == MachineBus.Nd100 ? 1 : 0;

            Address = new TextBox { Text = "0o100", Width = 120 };
            Value = new TextBox { Text = "0", Width = 120 };
            Strobe = new TextBox { Text = "IOXE", Width = 120 };
            StrobeNs = new TextBox { Text = "500", Width = 70 };
            Output = new TextBox { IsReadOnly = true, AcceptsReturn = true, TextWrapping = TextWrapping.Wrap, FontFamily = new FontFamily("Consolas,Menlo,monospace") };

            Button write = Make("Write", "IOX write: plays the bus catalogue's IOX write cycle with the address and value");
            _main.Bind("ui.bus-panel.write", write, (s, e) => DoWrite());
            Button read = Make("Read", "IOX read: plays the bus catalogue's IOX read cycle with the address; the value read is shown");
            _main.Bind("ui.bus-panel.read", read, (s, e) => DoRead());
            Button setAddress = Make("Set address", "Drive the address lines (BA on NORD-10, BD on ND-100) with the address");
            _main.Bind("ui.bus-panel.set-address", setAddress, (s, e) => DoSetAddress());
            Button setData = Make("Set data", "Drive the data lines BD with the value");
            _main.Bind("ui.bus-panel.set-data", setData, (s, e) => DoSetData());
            Button letGo = Make("Let data go", "Stop driving BD (Z), so the card's own drive can be read");
            _main.Bind("ui.bus-panel.let-data-go", letGo, (s, e) => Steps("set BD = Z"));
            Button readData = Make("Read data", "Read BD as a number; X and Z bits are named");
            _main.Bind("ui.bus-panel.read-data", readData, (s, e) => Steps("read BD"));
            Button strobe = Make("Strobe", "Pulse the bus signal: its active level for the time in ns, then not active");
            _main.Bind("ui.bus-panel.strobe", strobe, (s, e) => DoStrobe());

            StackPanel row1 = Row();
            // the buttons carry the main window's named commands while this window is open
            Closed += (s, e) => _main.Unbind(write, read, setAddress, setData, letGo, readData, strobe);
            row1.Children.Add(Label("Bus"));
            row1.Children.Add(_bus);
            row1.Children.Add(Label("Address"));
            row1.Children.Add(Address);
            row1.Children.Add(Label("Value"));
            row1.Children.Add(Value);
            StackPanel row2 = Row();
            row2.Children.Add(write);
            row2.Children.Add(read);
            row2.Children.Add(setAddress);
            row2.Children.Add(setData);
            row2.Children.Add(letGo);
            row2.Children.Add(readData);
            StackPanel row3 = Row();
            row3.Children.Add(Label("Signal"));
            row3.Children.Add(Strobe);
            row3.Children.Add(Label("ns"));
            row3.Children.Add(StrobeNs);
            row3.Children.Add(strobe);

            DockPanel root = new();
            StackPanel top = new() { Orientation = Orientation.Vertical };
            top.Children.Add(row1);
            top.Children.Add(row2);
            top.Children.Add(row3);
            DockPanel.SetDock(top, Dock.Top);
            root.Children.Add(top);
            root.Children.Add(new Border { Margin = new Thickness(10), Child = Output });
            Content = root;
        }

        /// <summary>
        /// The address box: 0x, 0o, 0b or decimal.
        /// </summary>
        public TextBox Address { get; }

        /// <summary>
        /// The value box: 0x, 0o, 0b or decimal.
        /// </summary>
        public TextBox Value { get; }

        /// <summary>
        /// The bus signal the Strobe button pulses.
        /// </summary>
        public TextBox Strobe { get; }

        /// <summary>
        /// How long the strobe is active, in ns.
        /// </summary>
        public TextBox StrobeNs { get; }

        /// <summary>
        /// What the last button did, or why it was refused.
        /// </summary>
        public TextBox Output { get; }

        /// <summary>
        /// The bus picked: NORD-10 or ND-100.
        /// </summary>
        public MachineBus Bus => _bus.SelectedIndex == 1 ? MachineBus.Nd100 : MachineBus.Nord10;

        /// <summary>
        /// Picks the bus, as the box would.
        /// </summary>
        /// <param name="bus">
        /// NORD-10 or ND-100.
        /// </param>
        public void PickBus(MachineBus bus) => _bus.SelectedIndex = bus == MachineBus.Nd100 ? 1 : 0;

        /// <summary>
        /// Write: an IOX write of the value to the address.
        /// </summary>
        public void DoWrite() => Steps("iox write " + Address.Text + " " + Value.Text);

        /// <summary>
        /// Read: an IOX read of the address.
        /// </summary>
        public void DoRead() => Steps("iox read " + Address.Text);

        /// <summary>
        /// Set address: the address lines get the address.
        /// </summary>
        public void DoSetAddress() => Steps("set " + AddressGroup() + " = " + Address.Text + "\nstable");

        /// <summary>
        /// Set data: BD gets the value.
        /// </summary>
        public void DoSetData() => Steps("set BD = " + Value.Text + "\nstable");

        /// <summary>
        /// Strobe: the signal is active for the time given.
        /// </summary>
        public void DoStrobe() => Steps("pulse " + Strobe.Text + " " + StrobeNs.Text + " ns\nstable");

        /// <summary>
        /// Runs steps on the main window's simulation with the bus picked, and shows what they did.
        /// </summary>
        /// <param name="script">
        /// The steps.
        /// </param>
        public void Steps(string script)
        {
            Output.Text = _main.BusSteps(Bus, script);
        }

        // ND-100 has no separate address lines: the address goes on BD (ND-06.016.01 Appendix F)
        private string AddressGroup() => Bus == MachineBus.Nd100 ? "BD" : "BA";

        private static Button Make(string text, string tip)
        {
            Button b = new() { Content = text };
            ToolTip.SetTip(b, tip);
            return b;
        }

        private static StackPanel Row() => new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(10, 8, 10, 0) };

        private static TextBlock Label(string text) => new() { Text = text, VerticalAlignment = VerticalAlignment.Center };
    }
}

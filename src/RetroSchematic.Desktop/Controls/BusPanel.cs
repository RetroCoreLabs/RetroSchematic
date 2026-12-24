//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The bus panel: drives the simulated card's bus from address and value boxes. Write and
    /// Read play the IOX cycle of the bus catalogue; Set address, Set data, Let data go and Read
    /// data drive or read whole line groups; Strobe pulses one bus signal. Every button runs
    /// simulator script steps, so the drawing colours and the signal plot follow.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop program shows it in a window of its own (BusPanelWindow), the web page under
    /// the drawing. The buttons do nothing until the host gives them their work: the desktop
    /// window puts its named commands on them, the web page calls <see cref="WireButtons"/>.
    /// </para>
    /// </remarks>
    public sealed class BusPanel : DockPanel
    {
        private readonly ISimulationHost _host;
        private readonly ComboBox _bus = new() { ItemsSource = new[] { "NORD-10", "ND-100" }, MinWidth = 110 };

        /// <summary>
        /// Builds the panel for the sheet the host shows; the bus starts as the sheet's bus field.
        /// </summary>
        /// <param name="host">
        /// The window or page: its simulation is the one driven.
        /// </param>
        public BusPanel(ISimulationHost host)
        {
            _host = host;
            Address = new TextBox { Text = "0o100", Width = 120 };
            Value = new TextBox { Text = "0", Width = 120 };
            Strobe = new TextBox { Text = "IOXE", Width = 120 };
            StrobeNs = new TextBox { Text = "500", Width = 70 };
            Output = UiFonts.Mono(new TextBox { IsReadOnly = true, AcceptsReturn = true, TextWrapping = TextWrapping.Wrap });

            WriteButton = Make("Write", "IOX write: plays the bus catalogue's IOX write cycle with the address and value");
            ReadButton = Make("Read", "IOX read: plays the bus catalogue's IOX read cycle with the address; the value read is shown");
            SetAddressButton = Make("Set address", "Drive the address lines (BA on NORD-10, BD on ND-100) with the address");
            SetDataButton = Make("Set data", "Drive the data lines BD with the value");
            LetDataGoButton = Make("Let data go", "Stop driving BD (Z), so the card's own drive can be read");
            ReadDataButton = Make("Read data", "Read BD as a number; X and Z bits are named");
            StrobeButton = Make("Strobe", "Pulse the bus signal: its active level for the time in ns, then not active");

            StackPanel row1 = Row();
            row1.Children.Add(Label("Bus"));
            row1.Children.Add(_bus);
            row1.Children.Add(Label("Address"));
            row1.Children.Add(Address);
            row1.Children.Add(Label("Value"));
            row1.Children.Add(Value);
            StackPanel row2 = Row();
            row2.Children.Add(WriteButton);
            row2.Children.Add(ReadButton);
            row2.Children.Add(SetAddressButton);
            row2.Children.Add(SetDataButton);
            row2.Children.Add(LetDataGoButton);
            row2.Children.Add(ReadDataButton);
            StackPanel row3 = Row();
            row3.Children.Add(Label("Signal"));
            row3.Children.Add(Strobe);
            row3.Children.Add(Label("ns"));
            row3.Children.Add(StrobeNs);
            row3.Children.Add(StrobeButton);

            StackPanel top = new() { Orientation = Orientation.Vertical };
            top.Children.Add(row1);
            top.Children.Add(row2);
            top.Children.Add(row3);
            SetDock(top, Dock.Top);
            Children.Add(top);
            Children.Add(new Border { Margin = new Thickness(10), Child = Output });
            Reload();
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
        /// The Write button.
        /// </summary>
        public Button WriteButton { get; }

        /// <summary>
        /// The Read button.
        /// </summary>
        public Button ReadButton { get; }

        /// <summary>
        /// The Set address button.
        /// </summary>
        public Button SetAddressButton { get; }

        /// <summary>
        /// The Set data button.
        /// </summary>
        public Button SetDataButton { get; }

        /// <summary>
        /// The Let data go button.
        /// </summary>
        public Button LetDataGoButton { get; }

        /// <summary>
        /// The Read data button.
        /// </summary>
        public Button ReadDataButton { get; }

        /// <summary>
        /// The Strobe button.
        /// </summary>
        public Button StrobeButton { get; }

        /// <summary>
        /// The bus picked: NORD-10 or ND-100.
        /// </summary>
        public MachineBus Bus => _bus.SelectedIndex == 1 ? MachineBus.Nd100 : MachineBus.Nord10;

        /// <summary>
        /// Gives the seven buttons their work as plain clicks, for a host without named commands
        /// (the web page). The desktop window puts its named commands on them instead; doing
        /// both would run each click twice.
        /// </summary>
        public void WireButtons()
        {
            WriteButton.Click += OnWrite;
            ReadButton.Click += OnRead;
            SetAddressButton.Click += OnSetAddress;
            SetDataButton.Click += OnSetData;
            LetDataGoButton.Click += OnLetDataGo;
            ReadDataButton.Click += OnReadData;
            StrobeButton.Click += OnStrobe;
        }

        /// <summary>
        /// Picks the bus of the sheet the host shows now (its bus field) and empties the output;
        /// called when another sheet is shown.
        /// </summary>
        public void Reload()
        {
            MachineBus sheetBus = _host.Session?.Netlist.Sheet.Bus ?? MachineBus.Unknown;
            _bus.SelectedIndex = sheetBus == MachineBus.Nd100 ? 1 : 0;
            Output.Text = "";
        }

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
        /// Runs steps on the host's simulation with the bus picked, and shows what they did.
        /// </summary>
        /// <param name="script">
        /// The steps.
        /// </param>
        public void Steps(string script)
        {
            Output.Text = _host.BusSteps(Bus, script);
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

        private void OnWrite(object? sender, RoutedEventArgs e) => DoWrite();

        private void OnRead(object? sender, RoutedEventArgs e) => DoRead();

        private void OnSetAddress(object? sender, RoutedEventArgs e) => DoSetAddress();

        private void OnSetData(object? sender, RoutedEventArgs e) => DoSetData();

        private void OnLetDataGo(object? sender, RoutedEventArgs e) => Steps("set BD = Z");

        private void OnReadData(object? sender, RoutedEventArgs e) => Steps("read BD");

        private void OnStrobe(object? sender, RoutedEventArgs e) => DoStrobe();
    }
}

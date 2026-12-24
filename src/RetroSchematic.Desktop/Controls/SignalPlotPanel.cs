//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Interactivity;
using Avalonia.Layout;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The signal plot (logic analyser view): pick signals on the left, run or step the
    /// simulation, and see each one's level over time from the simulator's change record (the
    /// record the VCD file is written from). Zoom and scroll move through time.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop program shows it in a window of its own (SignalPlotWindow), the web page
    /// under the drawing. The buttons do nothing until the host gives them their work: the
    /// desktop window puts its named commands on them, the web page calls
    /// <see cref="WireButtons"/>.
    /// </para>
    /// </remarks>
    public sealed class SignalPlotPanel : DockPanel
    {
        private readonly ISimulationHost _host;
        private readonly ListBox _signals = UiFonts.Mono(new ListBox { SelectionMode = SelectionMode.Multiple | SelectionMode.Toggle });
        private readonly ScrollBar _time = new() { Orientation = Orientation.Horizontal, Minimum = 0 };
        private readonly TextBlock _status = new() { VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(10, 0, 0, 0) };
        private readonly List<string> _keys = new();
        private bool _follow = true;
        private bool _scrolling;

        /// <summary>
        /// Builds the panel, listing the signals of the sheet the host shows.
        /// </summary>
        /// <param name="host">
        /// The window or page: its simulation is the one plotted.
        /// </param>
        public SignalPlotPanel(ISimulationHost host)
        {
            _host = host;
            RunButton = new Button { Content = "Run" };
            PauseButton = new Button { Content = "Pause" };
            StepButton = new Button { Content = "Step" };
            ZoomInButton = new Button { Content = "Zoom in" };
            ZoomOutButton = new Button { Content = "Zoom out" };
            FitButton = new Button { Content = "Fit" };
            StackPanel bar = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(10) };
            bar.Children.Add(RunButton);
            bar.Children.Add(PauseButton);
            bar.Children.Add(StepButton);
            bar.Children.Add(ZoomInButton);
            bar.Children.Add(ZoomOutButton);
            bar.Children.Add(FitButton);
            bar.Children.Add(_status);

            _signals.SelectionChanged += (s, e) => Refresh();
            _time.Scroll += (s, e) => OnScroll();

            Plot = new WaveView();
            ScrollViewer rows = new() { Content = Plot, HorizontalScrollBarVisibility = ScrollBarVisibility.Disabled };
            DockPanel right = new();
            SetDock(_time, Dock.Bottom);
            right.Children.Add(_time);
            right.Children.Add(rows);

            Grid body = new() { ColumnDefinitions = new ColumnDefinitions("220,4,*") };
            Border list = new() { Child = _signals };
            Grid.SetColumn(list, 0);
            GridSplitter split = new();
            Grid.SetColumn(split, 1);
            Grid.SetColumn(right, 2);
            body.Children.Add(list);
            body.Children.Add(split);
            body.Children.Add(right);

            SetDock(bar, Dock.Top);
            Children.Add(bar);
            Children.Add(body);
            Reload();
        }

        /// <summary>
        /// The Run button.
        /// </summary>
        public Button RunButton { get; }

        /// <summary>
        /// The Pause button.
        /// </summary>
        public Button PauseButton { get; }

        /// <summary>
        /// The Step button.
        /// </summary>
        public Button StepButton { get; }

        /// <summary>
        /// The Zoom in button.
        /// </summary>
        public Button ZoomInButton { get; }

        /// <summary>
        /// The Zoom out button.
        /// </summary>
        public Button ZoomOutButton { get; }

        /// <summary>
        /// The Fit button.
        /// </summary>
        public Button FitButton { get; }

        /// <summary>
        /// The waveform view, for tests.
        /// </summary>
        public WaveView Plot { get; }

        /// <summary>
        /// The signal list, for tests: one item per signal key of the sheet.
        /// </summary>
        public ListBox Signals => _signals;

        /// <summary>
        /// Gives the six buttons their work as plain clicks, for a host without named commands
        /// (the web page). The desktop window puts its named commands on them instead; doing
        /// both would run each click twice.
        /// </summary>
        public void WireButtons()
        {
            RunButton.Click += OnRun;
            PauseButton.Click += OnPause;
            StepButton.Click += OnStep;
            ZoomInButton.Click += OnZoomIn;
            ZoomOutButton.Click += OnZoomOut;
            FitButton.Click += OnFit;
        }

        /// <summary>
        /// Lists the signals of the sheet the host shows now and draws again; called when another
        /// sheet is shown. Nothing stays picked.
        /// </summary>
        public void Reload()
        {
            FillSignals();
            Refresh();
        }

        /// <summary>
        /// Picks a signal to plot by its key, as a click in the list would.
        /// </summary>
        /// <param name="key">
        /// The signal's key (NAME, NAME_1, NAME_0).
        /// </param>
        /// <returns>
        /// False when the sheet has no such signal.
        /// </returns>
        public bool Pick(string key)
        {
            int i = _keys.IndexOf(key);
            if (i < 0)
                return false;
            _signals.Selection.Select(i);
            return true;
        }

        /// <summary>
        /// Reads the picked signals' waveforms from the simulation again and redraws; the host
        /// calls this after every step. While the view shows the latest time it follows on.
        /// </summary>
        public void Refresh()
        {
            SheetSimulation? sim = _host.Simulation;
            List<string> names = new();
            List<List<WaveStep>> waves = new();
            IReadOnlyList<int> picked = _signals.Selection.SelectedIndexes;
            for (int i = 0; i < picked.Count; i++)
            {
                string key = _keys[picked[i]];
                names.Add(key);
                waves.Add(sim == null ? new List<WaveStep>() : SignalWaves.Of(sim.Sim.Changes, key));
            }
            long end = sim == null ? 0 : sim.Sim.NowPs;
            Plot.EndPs = end;
            Plot.SetRows(names, waves);
            double span = Plot.PlotWidth * Plot.PsPerPixel;
            _time.Maximum = Math.Max(0, end - span);
            _time.ViewportSize = span;
            if (_follow)
                Plot.StartPs = (long)_time.Maximum;
            _scrolling = true;
            _time.Value = Plot.StartPs;
            _scrolling = false;
            _status.Text = sim == null ? "No simulation running: press Run or Step." : sim.TimeText() + ", " + names.Count + " signals shown";
            Plot.InvalidateVisual();
        }

        /// <summary>
        /// Zooms the time axis: each pixel stands for this many times the time it stood for.
        /// </summary>
        /// <param name="factor">
        /// 0.5 zooms in, 2 zooms out.
        /// </param>
        public void Zoom(double factor)
        {
            Plot.PsPerPixel = Math.Clamp(Plot.PsPerPixel * factor, 1, 1e9);
            Refresh();
        }

        /// <summary>
        /// Shows the whole run from time 0, and follows the time on from there.
        /// </summary>
        public void Fit()
        {
            SheetSimulation? sim = _host.Simulation;
            long end = sim == null ? 0 : sim.Sim.NowPs;
            Plot.PsPerPixel = Math.Max(1, end / Plot.PlotWidth);
            Plot.StartPs = 0;
            _follow = true;
            Refresh();
        }

        private void FillSignals()
        {
            _keys.Clear();
            SheetSession? s = _host.Session;
            List<string> items = new();
            for (int i = 0; s != null && i < s.Netlist.Nets.Count; i++)
            {
                string key = LogicSim.KeyOf(s.Netlist.Nets[i]);
                if (_keys.Contains(key))
                    continue;
                _keys.Add(key);
                items.Add(key);
            }
            _signals.ItemsSource = items;
        }

        private void OnScroll()
        {
            if (_scrolling)
                return;
            Plot.StartPs = (long)_time.Value;
            // scrolled to the end: follow the time on again
            _follow = _time.Value >= _time.Maximum - 1;
            Plot.InvalidateVisual();
        }

        private void OnRun(object? sender, RoutedEventArgs e) => _host.SimRun();

        private void OnPause(object? sender, RoutedEventArgs e) => _host.SimPause();

        private void OnStep(object? sender, RoutedEventArgs e) => _host.SimStep();

        private void OnZoomIn(object? sender, RoutedEventArgs e) => Zoom(0.5);

        private void OnZoomOut(object? sender, RoutedEventArgs e) => Zoom(2);

        private void OnFit(object? sender, RoutedEventArgs e) => Fit();
    }
}

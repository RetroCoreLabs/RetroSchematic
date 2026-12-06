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
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The signal plot (logic analyser view): pick signals on the left, run or step the
    /// simulation, and see each one's level over time from the simulator's change record (the
    /// record the VCD file is written from). Zoom and scroll move through time.
    /// </summary>
    public sealed class SignalPlotWindow : Window
    {
        private readonly MainWindow _main;
        private readonly ListBox _signals = new() { SelectionMode = SelectionMode.Multiple | SelectionMode.Toggle, FontFamily = new FontFamily("Consolas,Menlo,monospace") };
        private readonly ScrollBar _time = new() { Orientation = Orientation.Horizontal, Minimum = 0 };
        private readonly TextBlock _status = new() { VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(10, 0, 0, 0) };
        private readonly List<string> _keys = new();
        private bool _follow = true;
        private bool _scrolling;

        /// <summary>
        /// Opens over the main window, listing the signals of the sheet shown.
        /// </summary>
        /// <param name="main">
        /// The main window: its simulation is the one plotted, and its Run, Pause and Step are
        /// the ones the buttons here call.
        /// </param>
        public SignalPlotWindow(MainWindow main)
        {
            _main = main;
            Title = "Signal plot";
            Icon = new WindowIcon(Avalonia.Platform.AssetLoader.Open(new Uri("avares://RetroSchematic/Assets/RetroSchematic.ico")));
            Width = 1100;
            Height = 600;
            this.Bind(BackgroundProperty, this.GetResourceObservable("UiWindowBrush"));

            Button run = new() { Content = "Run" };
            _main.Bind("ui.signal-plot.run", run, (s, e) => _main.SimRun());
            Button pause = new() { Content = "Pause" };
            _main.Bind("ui.signal-plot.pause", pause, (s, e) => _main.SimPause());
            Button step = new() { Content = "Step" };
            _main.Bind("ui.signal-plot.step", step, (s, e) => _main.SimStep());
            Button zoomIn = new() { Content = "Zoom in" };
            _main.Bind("ui.signal-plot.zoom-in", zoomIn, (s, e) => Zoom(0.5));
            Button zoomOut = new() { Content = "Zoom out" };
            _main.Bind("ui.signal-plot.zoom-out", zoomOut, (s, e) => Zoom(2));
            Button fit = new() { Content = "Fit" };
            _main.Bind("ui.signal-plot.fit", fit, (s, e) => Fit());
            StackPanel bar = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(10) };
            bar.Children.Add(run);
            bar.Children.Add(pause);
            bar.Children.Add(step);
            bar.Children.Add(zoomIn);
            bar.Children.Add(zoomOut);
            bar.Children.Add(fit);
            bar.Children.Add(_status);
            // the buttons carry the main window's named commands while this window is open
            Closed += (s, e) => _main.Unbind(run, pause, step, zoomIn, zoomOut, fit);

            _signals.SelectionChanged += (s, e) => Refresh();
            _time.Scroll += (s, e) => OnScroll();

            Plot = new WaveView();
            ScrollViewer rows = new() { Content = Plot, HorizontalScrollBarVisibility = ScrollBarVisibility.Disabled };
            DockPanel right = new();
            DockPanel.SetDock(_time, Dock.Bottom);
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

            DockPanel root = new();
            DockPanel.SetDock(bar, Dock.Top);
            root.Children.Add(bar);
            root.Children.Add(body);
            Content = root;
            FillSignals();
            Refresh();
        }

        /// <summary>
        /// The waveform view, for tests.
        /// </summary>
        public WaveView Plot { get; }

        /// <summary>
        /// The signal list, for tests: one item per signal key of the sheet.
        /// </summary>
        public ListBox Signals => _signals;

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
        /// Reads the picked signals' waveforms from the simulation again and redraws; the main
        /// window calls this after every step. While the view shows the latest time it follows on.
        /// </summary>
        public void Refresh()
        {
            SheetSimulation? sim = _main.Simulation;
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

        private void FillSignals()
        {
            _keys.Clear();
            SheetSession? s = _main.Session;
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

        private void Zoom(double factor)
        {
            Plot.PsPerPixel = Math.Clamp(Plot.PsPerPixel * factor, 1, 1e9);
            Refresh();
        }

        private void Fit()
        {
            SheetSimulation? sim = _main.Simulation;
            long end = sim == null ? 0 : sim.Sim.NowPs;
            Plot.PsPerPixel = Math.Max(1, end / Plot.PlotWidth);
            Plot.StartPs = 0;
            _follow = true;
            Refresh();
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
    }
}

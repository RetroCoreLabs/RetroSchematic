//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia;
using Avalonia.Controls;
using RetroSchematic.Desktop.Controls;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The signal plot (logic analyser view) in a window of its own: pick signals on the left,
    /// run or step the simulation, and see each one's level over time. The plot itself is
    /// <see cref="SignalPlotPanel"/>, which the web page shows too; this window puts the main
    /// window's named commands on its buttons.
    /// </summary>
    public sealed class SignalPlotWindow : Window
    {
        private readonly MainWindow _main;
        private readonly SignalPlotPanel _panel;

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

            _panel = new SignalPlotPanel(main);
            _main.Bind("ui.signal-plot.run", _panel.RunButton, (s, e) => _main.SimRun());
            _main.Bind("ui.signal-plot.pause", _panel.PauseButton, (s, e) => _main.SimPause());
            _main.Bind("ui.signal-plot.step", _panel.StepButton, (s, e) => _main.SimStep());
            _main.Bind("ui.signal-plot.zoom-in", _panel.ZoomInButton, (s, e) => _panel.Zoom(0.5));
            _main.Bind("ui.signal-plot.zoom-out", _panel.ZoomOutButton, (s, e) => _panel.Zoom(2));
            _main.Bind("ui.signal-plot.fit", _panel.FitButton, (s, e) => _panel.Fit());
            // the buttons carry the main window's named commands while this window is open
            Closed += (s, e) => _main.Unbind(_panel.RunButton, _panel.PauseButton, _panel.StepButton, _panel.ZoomInButton, _panel.ZoomOutButton, _panel.FitButton);
            Content = _panel;
        }

        /// <summary>
        /// The waveform view, for tests.
        /// </summary>
        public WaveView Plot => _panel.Plot;

        /// <summary>
        /// The signal list, for tests: one item per signal key of the sheet.
        /// </summary>
        public ListBox Signals => _panel.Signals;

        /// <summary>
        /// Picks a signal to plot by its key, as a click in the list would.
        /// </summary>
        /// <param name="key">
        /// The signal's key (NAME, NAME_1, NAME_0).
        /// </param>
        /// <returns>
        /// False when the sheet has no such signal.
        /// </returns>
        public bool Pick(string key) => _panel.Pick(key);

        /// <summary>
        /// Reads the picked signals' waveforms from the simulation again and redraws; the main
        /// window calls this after every step. While the view shows the latest time it follows on.
        /// </summary>
        public void Refresh() => _panel.Refresh();
    }
}

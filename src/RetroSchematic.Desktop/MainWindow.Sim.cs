//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia.Interactivity;
using Avalonia.Threading;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The window's part of the logic simulator: the Run, Pause, Step and Reset buttons, clicks
    /// that set inputs, the value line in Details, the signal plot window, the mode (Simulate >
    /// Logic only) and the bus panel. All the logic is in
    /// <see cref="SheetSimulation"/> (Render library); this only calls it.
    /// </summary>
    public partial class MainWindow
    {
        // while running, one step each tick
        private DispatcherTimer? _simTimer;
        private SheetSimulation? _simulation;
        private SignalPlotWindow? _plot;
        private BusPanelWindow? _busPanel;

        /// <summary>
        /// The simulation running on the sheet shown, or null when none is.
        /// </summary>
        public SheetSimulation? Simulation => _simulation;

        /// <summary>
        /// True while time goes on by itself (Run pressed, not paused).
        /// </summary>
        public bool SimRunning => _simTimer != null && _simTimer.IsEnabled;

        /// <summary>
        /// The mode the next run uses, and the running one: with delays, or logic only.
        /// </summary>
        public SimMode SimModeChoice { get; private set; } = SimMode.Delays;

        /// <summary>
        /// Chooses logic only (every gate at once) or delays. A running simulation starts again
        /// at 0 in the new mode.
        /// </summary>
        /// <param name="logicOnly">
        /// True for logic only.
        /// </param>
        public void SetLogicOnly(bool logicOnly)
        {
            SimModeChoice = logicOnly ? SimMode.LogicOnly : SimMode.Delays;
            SimLogicOnlyItem.IsChecked = logicOnly;
            if (_simulation != null)
            {
                _simulation.Sim.SetMode(SimModeChoice);
                // starts again at 0 and clears the change and conflict records the colours read
                _simulation.Reset();
                AfterSimChange();
            }
        }

        /// <summary>
        /// Opens the bus panel (or brings it forward).
        /// </summary>
        /// <returns>
        /// The window.
        /// </returns>
        public BusPanelWindow OpenBusPanel()
        {
            if (_busPanel == null)
            {
                _busPanel = new BusPanelWindow(this);
                _busPanel.Closed += (s, e) => _busPanel = null;
                // it drives the open sheet's run: closed when another sheet is shown
                KeepForSheet(_busPanel);
                ShowTool(_busPanel, "bus-panel");
            }
            else
            {
                _busPanel.Activate();
            }
            return _busPanel;
        }

        /// <summary>
        /// Runs simulator steps for the bus panel: starts the simulation if none runs, names the
        /// bus when it is not named yet, runs the steps, and updates colours, Details and the plot.
        /// </summary>
        /// <param name="bus">
        /// The bus picked in the panel.
        /// </param>
        /// <param name="script">
        /// The steps.
        /// </param>
        /// <returns>
        /// What the steps did, or why they were refused.
        /// </returns>
        public string BusSteps(MachineBus bus, string script)
        {
            if (!EnsureSimulation())
                return "No sheet is open.";
            string said;
            try
            {
                string head = _simulation!.Sim.Bus == null || _simulation.Sim.Bus.Machine != bus ? "bus " + (bus == MachineBus.Nd100 ? "nd-100" : "nord-10") + "\n" : "";
                SimScriptResult r = _simulation.RunSteps(head + script);
                said = r.Steps + (r.Failures.Count > 0 ? "FAILED:\n" + string.Join("\n", r.Failures) : "");
                // every limit broken so far is shown in the panel too, not only counted
                for (int i = 0; i < _simulation.Sim.TimingFaults.Count; i++)
                    said += "\n" + _simulation.Sim.TimingFaults[i].ToString();
            }
            catch (ArgumentException e)
            {
                // a refused step is shown in the panel, not hidden
                said = "Refused: " + e.Message;
            }
            AfterSimChange();
            StatusText.Text = _simulation!.Status();
            return said;
        }

        /// <summary>
        /// Run: starts the simulation if none is running and lets time go on by itself, one step
        /// every 100 ms.
        /// </summary>
        public void SimRun()
        {
            if (!EnsureSimulation())
                return;
            if (_simTimer == null)
            {
                _simTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(100) };
                _simTimer.Tick += OnSimTick;
            }
            _simTimer.Start();
            ShowSimState();
        }

        /// <summary>
        /// Pause: time stops; the values stay on the drawing.
        /// </summary>
        public void SimPause()
        {
            _simTimer?.Stop();
            ShowSimState();
        }

        /// <summary>
        /// Step: starts the simulation if none is running, then moves time on by one step.
        /// </summary>
        public void SimStep()
        {
            if (!EnsureSimulation())
                return;
            _simulation!.Step();
            AfterSimChange();
        }

        /// <summary>
        /// Reset: ends the simulation. The colours go, editing comes back as it was, and the next
        /// Run or Step starts again from time 0.
        /// </summary>
        public void SimReset()
        {
            _simTimer?.Stop();
            if (_simulation != null)
            {
                _simulation.Stop();
                _simulation = null;
            }
            Canvas.SimulationClicks = false;
            ShowSimState();
            ShowEditState();
            _plot?.Refresh();
            if (_session != null)
                ShowDetails(_session, _session.Selected);
            StatusText.Text = "Simulation ended.";
        }

        /// <summary>
        /// Opens the signal plot window (or brings it forward).
        /// </summary>
        /// <returns>
        /// The window.
        /// </returns>
        public SignalPlotWindow OpenSignalPlot()
        {
            if (_plot == null)
            {
                _plot = new SignalPlotWindow(this);
                _plot.Closed += (s, e) => _plot = null;
                // it plots the open sheet's run: closed when another sheet is shown
                KeepForSheet(_plot);
                ShowTool(_plot, "signal-plot");
            }
            else
            {
                _plot.Activate();
            }
            return _plot;
        }

        /// <summary>
        /// Sets the input a simulation click hit (a connector pin or a signal) and selects the
        /// signal, so Details shows its value.
        /// </summary>
        /// <param name="owner">
        /// What the click hit.
        /// </param>
        public void SimClick(string owner)
        {
            if (_simulation == null || _session == null)
                return;
            string said = _simulation.Toggle(owner);
            if (said.Length == 0)
            {
                StatusText.Text = "Not an input: click a connector pin or a signal to set it.";
                return;
            }
            StatusText.Text = said;
            // the signal that was set is picked ("net:KEY", as a click on its wire picks it), so
            // Details shows the value. A pin is no chip and no block: asking for "the whole thing
            // it is part of" gave nothing and cleared what was picked (found 2026-12-24)
            string key = _session.SignalAt(owner);
            _session.Select(key.Length == 0 ? "" : "net:" + key);
            AfterSimChange();
        }

        private bool EnsureSimulation()
        {
            if (_session == null)
                return false;
            if (_simulation != null)
                return true;
            if (Canvas.Tool != null)
                Canvas.Tool.Cancel();
            _simulation = new SheetSimulation(_session, SimModeChoice);
            Canvas.SimulationClicks = true;
            ShowEditState();
            AfterSimChange();
            return true;
        }

        private void OnSimTick(object? sender, EventArgs e)
        {
            if (_simulation == null)
            {
                _simTimer?.Stop();
                return;
            }
            _simulation.Step();
            AfterSimChange();
        }

        // after time moved or an input was set: status line, Details, plot window
        private void AfterSimChange()
        {
            if (_simulation == null)
                return;
            StatusText.Text = _simulation.Status();
            if (_session != null && _session.Selected.Length > 0)
                ShowDetails(_session, _session.Selected);
            _plot?.Refresh();
            ShowSimState();
        }

        private void ShowSimState()
        {
            bool sheet = _session != null;
            TbRun.IsEnabled = sheet && !SimRunning;
            TbPause.IsEnabled = SimRunning;
            TbStep.IsEnabled = sheet;
            TbReset.IsEnabled = _simulation != null;
            TbPlot.IsEnabled = sheet;
            BusPanelItem.IsEnabled = sheet;
        }

        // the simulation's card under a signal shown in Details
        private void ShowSimulationDetails(string key)
        {
            if (_simulation == null || key.Length == 0)
                return;
            SignalValue v = _simulation.ValueOf(key);
            if (v == SignalValue.NotSimulated)
                return;
            string word = v switch
            {
                SignalValue.Zero => "0",
                SignalValue.One => "1",
                SignalValue.NotDriven => "Z (nothing drives it)",
                SignalValue.Conflict => "X (two drivers fight)",
                _ => "X (not known)",
            };
            Details.AddSimulation(word + " at " + _simulation.TimeText(), _simulation.WhyUnknown(key));
        }

        private void OnSimRun(object? sender, RoutedEventArgs e) => SimRun();

        private void OnSimPause(object? sender, RoutedEventArgs e) => SimPause();

        private void OnSimStep(object? sender, RoutedEventArgs e) => SimStep();

        private void OnSimReset(object? sender, RoutedEventArgs e) => SimReset();

        private void OnSignalPlot(object? sender, RoutedEventArgs e) => OpenSignalPlot();

        private void OnBusPanel(object? sender, RoutedEventArgs e) => OpenBusPanel();

        private void OnToggleLogicOnly(object? sender, RoutedEventArgs e) => SetLogicOnly(SimLogicOnlyItem.IsChecked);
    }
}

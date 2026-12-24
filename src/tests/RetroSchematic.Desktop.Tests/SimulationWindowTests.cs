//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The window's simulation: the Run, Pause, Step and Reset buttons drive the simulator on the
    /// open sheet, a click sets an input, Details shows the value and why it is unknown, and the
    /// signal plot window draws the waveforms.
    /// </summary>
    [TestFixture]
    public class SimulationWindowTests
    {
        private static readonly string Demo = System.IO.Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "demo", "demo-gates.rsc");

        [AvaloniaTest]
        public void TheButtons_AreOnOnlyWithASheet_AndStepStartsTheSimulation()
        {
            MainWindow w = new();
            w.Show();
            Assert.That(w.FindControl<Button>("TbStep")!.IsEnabled, Is.False);
            w.OpenSheet(Demo);
            Assert.That(w.FindControl<Button>("TbRun")!.IsEnabled, Is.True);
            Assert.That(w.FindControl<Button>("TbStep")!.IsEnabled, Is.True);
            Assert.That(w.FindControl<Button>("TbReset")!.IsEnabled, Is.False, "nothing to reset before a run");
            w.SimStep();
            Assert.That(w.Simulation, Is.Not.Null);
            Assert.That(w.Simulation!.Sim.NowPs, Is.EqualTo(10_000));
            Assert.That(w.FindControl<Button>("TbReset")!.IsEnabled, Is.True);
            Assert.That(w.Canvas.SimulationClicks, Is.True, "a click sets an input while simulating");
            w.Close();
        }

        [AvaloniaTest]
        public void RunAndPause_SwitchTheButtons()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            w.SimRun();
            Assert.That(w.SimRunning, Is.True);
            Assert.That(w.FindControl<Button>("TbPause")!.IsEnabled, Is.True);
            Assert.That(w.FindControl<Button>("TbRun")!.IsEnabled, Is.False);
            w.SimPause();
            Assert.That(w.SimRunning, Is.False);
            Assert.That(w.FindControl<Button>("TbRun")!.IsEnabled, Is.True);
            w.Close();
        }

        [AvaloniaTest]
        public void WhileSimulating_TheSheetIsReadOnly_AndResetGivesEditingBack()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            w.SetEditMode(true);
            w.SimStep();
            Assert.That(w.Session!.EditMode, Is.False);
            w.SetEditMode(true);
            Assert.That(w.Session!.EditMode, Is.False, "edit mode is refused while simulating");
            w.SimReset();
            Assert.That(w.Simulation, Is.Null);
            Assert.That(w.Session!.EditMode, Is.True);
            Assert.That(w.Session!.ValueOf("NAB_0"), Is.EqualTo(SignalValue.NotSimulated));
            w.Close();
        }

        [AvaloniaTest]
        public void AClick_SetsAConnectorPin_AndDetailsShowsTheValueAndWhyUnknown()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            w.SimStep();
            w.Session!.Select("net:NAB_0");
            Assert.That(w.Details.PlainText, Does.Contain("Value: X"), w.Details.PlainText);
            Assert.That(w.Details.PlainText, Does.Contain("Why unknown:"), w.Details.PlainText);
            w.SimClick("pin:P.10");
            w.SimClick("pin:P.11");
            w.SimStep();
            w.SimStep();
            w.Session!.Select("net:NAB_0");
            Assert.That(w.Session!.ValueOf("NAB_0"), Is.EqualTo(SignalValue.Zero));
            Assert.That(w.Details.PlainText, Does.Contain("Value: 0"), w.Details.PlainText);
            Assert.That(w.Details.PlainText, Does.Not.Contain("Why unknown:"));
            w.Close();
        }

        [AvaloniaTest]
        public void AClick_OnAConnectorPin_PicksItsSignal_SoDetailsShowsTheValueSet()
        {
            // 2026-12-24: the click cleared what was picked instead (a pin is no chip or block),
            // so Details went back to the board and the value just set was not shown
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            w.SimStep();
            w.SimClick("pin:P.10");
            string key = w.Session!.SignalAt("pin:P.10");
            Assert.That(key, Is.Not.Empty, "the demo card's pin P.10 is on a signal");
            Assert.That(w.Session!.Selected, Is.EqualTo("net:" + key));
            Assert.That(w.Details.PlainText, Does.Contain("Value: 1"), w.Details.PlainText);
            w.Close();
        }

        [AvaloniaTest]
        public void OpeningAnotherSheet_ClosesTheOldSheetsSideWindows()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            SignalPlotWindow plot = w.OpenSignalPlot();
            BoardWindow? board = w.OpenBoardWindow();
            Assert.That(board, Is.Not.Null);
            bool plotClosed = false, boardClosed = false;
            plot.Closed += (s, e) => plotClosed = true;
            board!.Closed += (s, e) => boardClosed = true;
            w.OpenSheet(Demo);
            Assert.That(plotClosed, Is.True, "the signal plot of the old sheet is closed");
            Assert.That(boardClosed, Is.True, "the Board window of the old sheet is closed");
            Assert.That(w.OpenSignalPlot(), Is.Not.SameAs(plot), "a new plot opens for the new sheet");
        }

        [AvaloniaTest]
        public void ThePlotWindow_DrawsThePickedSignalsWaveform()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            SignalPlotWindow plot = w.OpenSignalPlot();
            Assert.That(plot.Pick("NAB_0"), Is.True);
            Assert.That(plot.Pick("NO_SUCH_SIGNAL"), Is.False);
            w.SimClick("pin:P.10");
            Assert.That(w.Simulation, Is.Null, "a click before Run or Step sets nothing");
            w.SimStep();
            w.SimClick("pin:P.10");
            w.SimClick("pin:P.11");
            w.SimStep();
            w.SimStep();
            Assert.That(plot.Plot.Rows, Is.EqualTo(1));
            Assert.That(plot.Plot.EndPs, Is.EqualTo(30_000));
            // X from power on, then 0 once both inputs are high
            Assert.That(plot.Plot.WaveOf(0).Count, Is.EqualTo(2));
            Assert.That(plot.Plot.WaveOf(0)[1].Value, Is.EqualTo(SimValue.Low));
            plot.Close();
            w.Close();
        }
    }
}

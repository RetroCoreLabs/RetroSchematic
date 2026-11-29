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
    /// The bus panel and the logic-only choice: the panel's buttons drive the 2A50 card's bus
    /// lines, the drawing colours and the signal plot follow, and a refused IOX cycle is shown.
    /// </summary>
    [TestFixture]
    public class BusPanelWindowTests
    {
        private static readonly string Sheet2A50 = System.IO.Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        [AvaloniaTest]
        public void SetAddress_DrivesBA_TheColoursAndThePlotFollow()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            Assert.That(w.FindControl<MenuItem>("BusPanelItem")!.IsEnabled, Is.True);
            SignalPlotWindow plot = w.OpenSignalPlot();
            Assert.That(plot.Pick("BA0_0"), Is.True);
            BusPanelWindow panel = w.OpenBusPanel();
            Assert.That(panel.Bus, Is.EqualTo(MachineBus.Nord10), "the sheet's bus field picks the bus");
            panel.Address.Text = "0o103";
            panel.DoSetAddress();
            Assert.That(panel.Output.Text, Does.Contain("BA = 0o103 (0x43) on 10 lines"), panel.Output.Text);
            // bit 0 is 1, so the active-low line BA0 is low; bit 2 is 0, so BA2 is high
            Assert.That(w.Session!.ValueOf("BA0_0"), Is.EqualTo(SignalValue.Zero));
            Assert.That(w.Session!.ValueOf("BA2_0"), Is.EqualTo(SignalValue.One));
            Assert.That(plot.Plot.Rows, Is.EqualTo(1));
            Assert.That(plot.Plot.WaveOf(0)[plot.Plot.WaveOf(0).Count - 1].Value, Is.EqualTo(SimValue.Low));
            panel.DoRead();
            // the Read button plays the catalogue's IOX read cycle (ND-06.004.01 Fig. 3). This card
            // was never master-cleared and its address switch is not set, so CONNECT is X and the
            // cycle fails at the 5 us timeout (ND-06.004.01 6-1), shown in the panel
            Assert.That(panel.Output.Text, Does.Contain("cycle from ND-06.004.01").And.Contain("BCON did not go active (0) within 5 us"), panel.Output.Text);
            panel.Strobe.Text = "IOXE";
            panel.StrobeNs.Text = "500";
            panel.DoStrobe();
            Assert.That(panel.Output.Text, Does.Contain("BIOXE active (0) for 500 ns, then not active (1)"), panel.Output.Text);
            panel.Close();
            plot.Close();
            w.Close();
        }

        [AvaloniaTest]
        public void AWrongBus_IsRefusedInThePanel()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            BusPanelWindow panel = w.OpenBusPanel();
            panel.PickBus(MachineBus.Nd100);
            panel.DoSetData();
            Assert.That(panel.Output.Text, Does.StartWith("Refused:").And.Contain("is for the NORD-10 bus"));
            panel.Close();
            w.Close();
        }

        [AvaloniaTest]
        public void LogicOnly_IsTheModeOfTheRun()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            w.SetLogicOnly(true);
            Assert.That(w.FindControl<MenuItem>("SimLogicOnlyItem")!.IsChecked, Is.True);
            w.SimStep();
            Assert.That(w.Simulation!.Sim.Mode, Is.EqualTo(SimMode.LogicOnly));
            w.SetLogicOnly(false);
            Assert.That(w.Simulation!.Sim.Mode, Is.EqualTo(SimMode.Delays));
            Assert.That(w.Simulation!.Sim.NowPs, Is.EqualTo(0), "a mode change starts again at 0");
            w.Close();
        }
    }
}

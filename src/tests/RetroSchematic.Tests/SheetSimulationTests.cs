//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The simulator run on an open sheet (what the window's Run, Pause, Step and Reset call):
    /// read-only while it runs, inputs set by a click, value colours, the "why unknown" line, and
    /// the waveforms the signal plot draws.
    /// </summary>
    [TestFixture]
    public class SheetSimulationTests
    {
        private static SheetSession Demo() => new(DemoSheetLayoutTests.Demo, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);

        [Test]
        public void Starting_MakesTheSheetReadOnly_AndStopGivesEditingBack()
        {
            SheetSession s = Demo();
            s.SetEditMode(true);
            SheetSimulation sim = new(s);
            Assert.That(s.EditMode, Is.False, "the sheet must be read-only while simulated");
            Assert.That(s.ValueOf("NAB_0"), Is.Not.EqualTo(SignalValue.NotSimulated), "every signal takes a value colour");
            sim.Stop();
            Assert.That(s.EditMode, Is.True);
            Assert.That(s.ValueOf("NAB_0"), Is.EqualTo(SignalValue.NotSimulated), "the colours go when it ends");
        }

        [Test]
        public void ClickingTheConnectorPins_SetsTheInputs_AndAStepShowsTheNandOutput()
        {
            SheetSession s = Demo();
            SheetSimulation sim = new(s);
            // AIN and BIN come in on P.10 and P.11 into 7400 1A gate 1; NAB is its output
            Assert.That(sim.Toggle("pin:P.10"), Is.Not.Empty);
            Assert.That(sim.Toggle("pin:P.11"), Is.Not.Empty);
            Assert.That(s.ValueOf("AIN_1"), Is.EqualTo(SignalValue.One));
            Assert.That(s.ValueOf("BIN_1"), Is.EqualTo(SignalValue.One));
            // from X the 7400 takes the larger of its two typical delays (tPLH 11 ns), so two steps
            sim.Step();
            sim.Step();
            Assert.That(s.ValueOf("NAB_0"), Is.EqualTo(SignalValue.Zero), sim.Sim.Explain("NAB_0"));
            // a second click sets the pin back to 0, and the output goes high again
            sim.Toggle("pin:P.10");
            sim.Step();
            sim.Step();
            Assert.That(s.ValueOf("AIN_1"), Is.EqualTo(SignalValue.Zero));
            Assert.That(s.ValueOf("NAB_0"), Is.EqualTo(SignalValue.One));
        }

        [Test]
        public void AChipPartIsNotAnInput_AndTheClickSaysNothingWasSet()
        {
            SheetSimulation sim = new(Demo());
            Assert.That(sim.Toggle("part:1A"), Is.Empty);
        }

        [Test]
        public void AnXSignal_SaysWhyItIsUnknown()
        {
            SheetSession s = Demo();
            SheetSimulation sim = new(s);
            sim.Step();
            // nothing drives AIN and BIN yet, so the NAND output is X
            Assert.That(s.ValueOf("NAB_0"), Is.EqualTo(SignalValue.Unknown));
            string why = sim.WhyUnknown("NAB_0");
            Assert.That(why, Is.Not.Empty);
            Assert.That(why, Does.Contain("AIN").Or.Contain("BIN"), why);
            sim.Toggle("pin:P.10");
            sim.Toggle("pin:P.11");
            sim.Step();
            sim.Step();
            Assert.That(sim.WhyUnknown("NAB_0"), Is.Empty, "a known value has no cause to give");
        }

        [Test]
        public void Reset_StartsAgainFromTimeZero_WithNothingSet()
        {
            SheetSession s = Demo();
            SheetSimulation sim = new(s);
            sim.Toggle("pin:P.10");
            sim.Step();
            Assert.That(sim.Sim.NowPs, Is.EqualTo(10_000));
            sim.Reset();
            Assert.That(sim.Sim.NowPs, Is.EqualTo(0));
            Assert.That(s.ValueOf("AIN_1"), Is.Not.EqualTo(SignalValue.One));
        }

        [Test]
        public void TheWaveform_OfASignal_HasOneStepPerChange()
        {
            SheetSession s = Demo();
            SheetSimulation sim = new(s);
            sim.Toggle("pin:P.10");
            sim.Toggle("pin:P.11");
            sim.Step();
            sim.Step();
            sim.Toggle("pin:P.10");
            sim.Step();
            sim.Step();
            List<WaveStep> nab = SignalWaves.Of(sim.Sim.Changes, "NAB_0");
            // X at power on, 0 after AIN and BIN went high, 1 after AIN went low again
            Assert.That(nab.Count, Is.EqualTo(3), Describe(nab));
            Assert.That(nab[0].Value, Is.EqualTo(SimValue.Unknown));
            Assert.That(nab[1].Value, Is.EqualTo(SimValue.Low));
            Assert.That(nab[2].Value, Is.EqualTo(SimValue.High));
            // 7400.json typical delays: from X the larger one (tPLH 11 ns), then 0 -> 1 tPLH 11 ns
            Assert.That(nab[1].TimePs, Is.EqualTo(11_000));
            Assert.That(nab[2].TimePs, Is.EqualTo(20_000 + 11_000));
            Assert.That(SignalWaves.At(nab, 12_000), Is.EqualTo(SimValue.Low));
        }

        [Test]
        public void Waves_DropRepeats_AndKeepTheLastChangeOfAMoment()
        {
            List<SimChange> c = new()
            {
                new SimChange(0, "A", SimValue.Unknown),
                new SimChange(0, "B", SimValue.Low),
                new SimChange(5, "A", SimValue.Low),
                new SimChange(5, "A", SimValue.High),
                new SimChange(9, "A", SimValue.High),
                new SimChange(12, "A", SimValue.Low),
            };
            List<WaveStep> a = SignalWaves.Of(c, "A");
            Assert.That(a.Count, Is.EqualTo(3), Describe(a));
            Assert.That(a[1].TimePs, Is.EqualTo(5));
            Assert.That(a[1].Value, Is.EqualTo(SimValue.High));
            Assert.That(a[2].TimePs, Is.EqualTo(12));
        }

        private static string Describe(List<WaveStep> w)
        {
            System.Text.StringBuilder sb = new();
            for (int i = 0; i < w.Count; i++)
                sb.Append(w[i].TimePs).Append(':').Append(w[i].Value).Append(' ');
            return sb.ToString();
        }
    }
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// The logic simulator (<see cref="LogicSim"/>) run on the sheet a <see cref="SheetSession"/>
    /// shows: steps time on, sets inputs from clicks, and gives every signal its value colour.
    /// While it runs the sheet is read-only; <see cref="Stop"/> gives back the edit state it had.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The window's Run, Pause, Step and Reset buttons call this; it holds all the logic, so a
    /// test can drive it without a window.
    /// </para>
    /// </remarks>
    public sealed class SheetSimulation
    {
        private readonly SheetSession _session;
        private readonly bool _editBefore;
        private readonly List<string> _sessionKeys = new();
        private readonly List<string> _simKeys = new();
        private readonly List<SignalValue> _values = new();
        // the last change time of each line and the last conflict time on it, read from the
        // simulator's records as they grow
        private readonly Dictionary<string, long> _lastChange = new(StringComparer.Ordinal);
        private readonly Dictionary<string, long> _lastConflict = new(StringComparer.Ordinal);
        private int _changesRead;
        private int _conflictsRead;

        /// <summary>
        /// Starts a simulation of the session's sheet at time 0 and makes the sheet read-only.
        /// </summary>
        /// <param name="session">
        /// The sheet.
        /// </param>
        public SheetSimulation(SheetSession session)
            : this(session, SimMode.Delays)
        {
        }

        /// <summary>
        /// Starts a simulation of the session's sheet at time 0 in a mode and makes the sheet
        /// read-only.
        /// </summary>
        /// <param name="session">
        /// The sheet.
        /// </param>
        /// <param name="mode">
        /// With delays, or logic only.
        /// </param>
        public SheetSimulation(SheetSession session, SimMode mode)
        {
            _session = session;
            _editBefore = session.EditMode;
            session.SetEditMode(false);
            Sim = new LogicSim(session.Netlist, session.Editor.Catalog, mode);
            List<Net> nets = session.Netlist.Nets;
            for (int i = 0; i < nets.Count; i++)
            {
                _sessionKeys.Add(SheetLayout.NetKey(nets[i]));
                _simKeys.Add(LogicSim.KeyOf(nets[i]));
                _values.Add(SignalValue.NotSimulated);
            }
            Publish();
        }

        /// <summary>
        /// How far one step moves time on, in picoseconds (10 ns at first).
        /// </summary>
        public long StepPs { get; set; } = 10_000;

        /// <summary>
        /// The simulator itself, for its notes, its change record and its time.
        /// </summary>
        public LogicSim Sim { get; }

        /// <summary>
        /// Moves time on by <see cref="StepPs"/> and colours the signals by their new values.
        /// </summary>
        public void Step()
        {
            Sim.RunFor(StepPs);
            Publish();
        }

        /// <summary>
        /// Starts again from time 0 (every stored bit X, nothing set by a click).
        /// </summary>
        public void Reset()
        {
            Sim.Reset();
            _lastChange.Clear();
            _lastConflict.Clear();
            _changesRead = 0;
            _conflictsRead = 0;
            Publish();
        }

        /// <summary>
        /// Runs simulator script steps on this simulation (the bus panel's buttons make them) and
        /// colours the signals by their new values.
        /// </summary>
        /// <param name="script">
        /// The steps, one per line (SimScript).
        /// </param>
        /// <returns>
        /// The run's result: a line per step and the failed checks.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// A step cannot be read or is refused; the message says why. Steps before it have run.
        /// </exception>
        public SimScriptResult RunSteps(string script)
        {
            try
            {
                return SimScript.Run(Sim, script);
            }
            finally
            {
                // whatever ran before a refused step is shown
                Publish();
            }
        }

        /// <summary>
        /// Runs simulator steps for the bus panel: names the bus first when it is not named yet,
        /// runs the steps, and says in words what they did.
        /// </summary>
        /// <param name="bus">
        /// The bus picked in the panel.
        /// </param>
        /// <param name="script">
        /// The steps.
        /// </param>
        /// <returns>
        /// What the steps did, with every failed check and every timing limit broken so far; or
        /// why a step was refused.
        /// </returns>
        public string RunBusSteps(MachineBus bus, string script)
        {
            string said;
            try
            {
                string head = Sim.Bus == null || Sim.Bus.Machine != bus ? "bus " + (bus == MachineBus.Nd100 ? "nd-100" : bus == MachineBus.Nd500 ? "nd-500" : "nord-10") + "\n" : "";
                SimScriptResult r = RunSteps(head + script);
                said = r.Steps + (r.Failures.Count > 0 ? "FAILED:\n" + string.Join("\n", r.Failures) : "");
                // every limit broken so far is shown in the panel too, not only counted
                for (int i = 0; i < Sim.TimingFaults.Count; i++)
                    said += "\n" + Sim.TimingFaults[i].ToString();
            }
            catch (ArgumentException e)
            {
                // a refused step is shown in the panel, not hidden
                said = "Refused: " + e.Message;
            }
            return said;
        }

        /// <summary>
        /// Ends the simulation: the colours go and the sheet gets back the edit state it had.
        /// </summary>
        public void Stop()
        {
            _session.ClearValues();
            _session.SetEditMode(_editBefore);
        }

        /// <summary>
        /// Toggles what a click hit: a connector pin or a signal goes to 1, or to 0 when it was
        /// set to 1 before. Chips, gates and chip pins are not inputs and are refused.
        /// </summary>
        /// <param name="owner">
        /// What was clicked (pin:REF.N or net:KEY, as the drawing names it).
        /// </param>
        /// <returns>
        /// What was done, in words; empty when the click hit nothing that can be set.
        /// </returns>
        public string Toggle(string owner)
        {
            string target;
            if (owner.StartsWith("pin:", StringComparison.Ordinal))
                target = owner.Substring(4);
            else if (owner.StartsWith("net:", StringComparison.Ordinal))
                target = SimKeyOf(owner.Substring(4));
            else
                return "";
            if (target.Length == 0)
                return "";
            SimValue now = Sim.SetValueOf(target);
            SimValue next = now == SimValue.High ? SimValue.Low : SimValue.High;
            string said;
            try
            {
                said = Sim.Set(target, next);
            }
            catch (ArgumentException ex)
            {
                // a chip pin: the simulator says why it cannot be set; the window shows it
                return ex.Message;
            }
            Sim.RunFor(0);
            Publish();
            return said;
        }

        /// <summary>
        /// The value of a signal, as the window shows it.
        /// </summary>
        /// <param name="sessionKey">
        /// The signal's key in the drawing (NAME, NAME_1, NAME_0).
        /// </param>
        /// <returns>
        /// Its value, or <see cref="SignalValue.NotSimulated"/> when the sheet has no such signal.
        /// </returns>
        public SignalValue ValueOf(string sessionKey)
        {
            int i = _sessionKeys.IndexOf(sessionKey);
            return i < 0 ? SignalValue.NotSimulated : _values[i];
        }

        /// <summary>
        /// Why a signal is X: the first causes the simulator finds walking back from it (a part
        /// with no model, an open connection, a line nothing drives, a conflict).
        /// </summary>
        /// <param name="sessionKey">
        /// The signal's key in the drawing.
        /// </param>
        /// <returns>
        /// One line per cause; empty when the signal is not X or not on the sheet.
        /// </returns>
        public string WhyUnknown(string sessionKey)
        {
            string key = SimKeyOf(sessionKey);
            if (key.Length == 0 || Sim.Read(key) != SimValue.Unknown)
                return "";
            return Sim.RootCauses(key);
        }

        /// <summary>
        /// The simulated time now, in words (12.5 ns).
        /// </summary>
        /// <returns>
        /// The time.
        /// </returns>
        public string TimeText() => LogicSim.TimeText(Sim.NowPs);

        /// <summary>
        /// One line for the status bar: time, signals at X, conflicts and timing faults so far.
        /// </summary>
        /// <returns>
        /// The line.
        /// </returns>
        public string Status()
        {
            int unknown = 0;
            for (int i = 0; i < _values.Count; i++)
            {
                if (_values[i] == SignalValue.Unknown || _values[i] == SignalValue.Conflict)
                    unknown++;
            }
            return "Simulating: " + TimeText() + ", " + unknown.ToString(CultureInfo.InvariantCulture) + " of "
                + _values.Count.ToString(CultureInfo.InvariantCulture) + " signals X, "
                + Sim.Conflicts.Count.ToString(CultureInfo.InvariantCulture) + " conflicts, "
                + Sim.TimingFaults.Count.ToString(CultureInfo.InvariantCulture) + " timing faults so far.";
        }

        private string SimKeyOf(string sessionKey)
        {
            int i = _sessionKeys.IndexOf(sessionKey);
            return i < 0 ? "" : _simKeys[i];
        }

        // reads every signal's value and gives the colours to the drawing in one go
        private void Publish()
        {
            IReadOnlyList<SimChange> changes = Sim.Changes;
            for (; _changesRead < changes.Count; _changesRead++)
                _lastChange[changes[_changesRead].Net] = changes[_changesRead].TimePs;
            IReadOnlyList<SimConflict> conflicts = Sim.Conflicts;
            for (; _conflictsRead < conflicts.Count; _conflictsRead++)
                _lastConflict[conflicts[_conflictsRead].Net] = conflicts[_conflictsRead].TimePs;
            for (int i = 0; i < _simKeys.Count; i++)
            {
                SimValue v = Sim.Read(_simKeys[i]);
                SignalValue shown = v switch
                {
                    SimValue.Low => SignalValue.Zero,
                    SimValue.High => SignalValue.One,
                    SimValue.NotDriven => SignalValue.NotDriven,
                    _ => SignalValue.Unknown,
                };
                // an X that came from two drivers fighting, and nothing changed the line since
                if (shown == SignalValue.Unknown && _lastConflict.TryGetValue(_simKeys[i], out long fought)
                    && (!_lastChange.TryGetValue(_simKeys[i], out long changed) || fought >= changed))
                    shown = SignalValue.Conflict;
                _values[i] = shown;
            }
            _session.SetValues(_sessionKeys, _values);
        }
    }
}

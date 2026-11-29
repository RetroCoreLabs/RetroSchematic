//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Waveforms for the signal plot window, made from the simulator's change record
    /// (<see cref="LogicSim.Changes"/>, the same record the VCD file is written from).
    /// </summary>
    public static class SignalWaves
    {
        /// <summary>
        /// The waveform of one line: one step per change of its value, in time order. A change
        /// to the value it already has is left out.
        /// </summary>
        /// <param name="changes">
        /// The simulator's change record.
        /// </param>
        /// <param name="key">
        /// The line's key (NAME, NAME_1, NAME_0), as the record names it.
        /// </param>
        /// <returns>
        /// The steps; empty when the record never names the line.
        /// </returns>
        public static List<WaveStep> Of(IReadOnlyList<SimChange> changes, string key)
        {
            List<WaveStep> steps = new();
            for (int i = 0; i < changes.Count; i++)
            {
                SimChange c = changes[i];
                if (!string.Equals(c.Net, key, StringComparison.Ordinal))
                    continue;
                // a reset starts the record again at time 0: the earlier steps are dropped
                if (steps.Count > 0 && c.TimePs < steps[steps.Count - 1].TimePs)
                    steps.Clear();
                if (steps.Count > 0 && steps[steps.Count - 1].Value == c.Value)
                    continue;
                if (steps.Count > 0 && steps[steps.Count - 1].TimePs == c.TimePs)
                {
                    // two changes at one moment: the later one is what the line settles to
                    steps[steps.Count - 1] = new WaveStep(c.TimePs, c.Value);
                    if (steps.Count > 1 && steps[steps.Count - 2].Value == c.Value)
                        steps.RemoveAt(steps.Count - 1);
                    continue;
                }
                steps.Add(new WaveStep(c.TimePs, c.Value));
            }
            return steps;
        }

        /// <summary>
        /// The value of a waveform at a moment.
        /// </summary>
        /// <param name="steps">
        /// The waveform, from <see cref="Of"/>.
        /// </param>
        /// <param name="timePs">
        /// The moment, in picoseconds.
        /// </param>
        /// <returns>
        /// The value; X before the first step.
        /// </returns>
        public static SimValue At(List<WaveStep> steps, long timePs)
        {
            SimValue v = SimValue.Unknown;
            for (int i = 0; i < steps.Count && steps[i].TimePs <= timePs; i++)
                v = steps[i].Value;
            return v;
        }
    }
}

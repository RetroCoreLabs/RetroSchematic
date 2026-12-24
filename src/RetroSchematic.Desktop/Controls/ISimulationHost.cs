//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the signal plot and the bus panel need from the window (or web page) they sit in: the
    /// sheet shown, its simulation, and the simulation's Run, Pause, Step and bus steps.
    /// </summary>
    public interface ISimulationHost
    {
        /// <summary>
        /// The sheet shown, or null when none is open.
        /// </summary>
        SheetSession? Session { get; }

        /// <summary>
        /// The simulation running on the sheet shown, or null when none is.
        /// </summary>
        SheetSimulation? Simulation { get; }

        /// <summary>
        /// Run: starts the simulation if none is running and lets time go on by itself.
        /// </summary>
        void SimRun();

        /// <summary>
        /// Pause: time stops; the values stay on the drawing.
        /// </summary>
        void SimPause();

        /// <summary>
        /// Step: starts the simulation if none is running, then moves time on by one step.
        /// </summary>
        void SimStep();

        /// <summary>
        /// Runs simulator steps for the bus panel: starts the simulation if none runs, runs the
        /// steps, and updates the drawing's colours, Details and the signal plot.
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
        string BusSteps(MachineBus bus, string script);
    }
}

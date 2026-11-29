//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// Which Verilog the export writes.
    /// </summary>
    public enum VerilogForm
    {
        /// <summary>
        /// For simulation: four values (0, 1, x, z) and the simulator's delays, step for step
        /// as the RetroSchematic simulator; run with Icarus Verilog.
        /// </summary>
        Simulation,

        /// <summary>
        /// For an FPGA tool: two values, no delays, stored bits as clocked registers, buses as
        /// multiplexers of their enabled drivers; checked with Verilator and Yosys.
        /// </summary>
        Synthesis,
    }
}
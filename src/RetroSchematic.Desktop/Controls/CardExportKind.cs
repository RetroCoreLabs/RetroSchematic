//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The text files a card can be exported as (<see cref="CardExports"/>).
    /// </summary>
    public enum CardExportKind
    {
        /// <summary>
        /// The drawing shown, as an SVG picture.
        /// </summary>
        Svg,

        /// <summary>
        /// A KiCad netlist with a schematic beside it.
        /// </summary>
        KiCad,

        /// <summary>
        /// A Logisim circuit.
        /// </summary>
        Logisim,

        /// <summary>
        /// Verilog for a simulator.
        /// </summary>
        Verilog,

        /// <summary>
        /// Verilog for an FPGA.
        /// </summary>
        VerilogFpga,
    }
}

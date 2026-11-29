//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    // What the Verilog export (Export/VerilogExport.cs) reads from a built simulation: the very
    // lines, drivers, pulls and chips the simulator runs, so the two cannot drift apart.
    public sealed partial class LogicSim
    {
        internal SimNet[] ExportNets => _nets;

        internal SimChip[] ExportChips => _chips;

        internal int[] ExportDriverNet => _driverNet;

        internal byte[] ExportDriverType => _driverType;

        internal int[] ExportDriverChip => _driverChip;

        internal string[] ExportDriverName => _driverName;

        internal Dictionary<string, int> ExportExternalByPin => _externalByPin;

        internal Dictionary<string, int> ExportNetByPin => _netByPin;

        internal ChipCatalog? ExportCatalog => _catalog;

        /// <summary>
        /// The driver of a chip output pin (REF.N), or -1 when the target is not one.
        /// </summary>
        internal int ExportOutputDriver(string target)
            => TryChipOutput(target, out _, out SimOut? o) ? o!.Driver : -1;

        /// <summary>
        /// True when the target names a pin of a simulated chip (input or output): such a pin
        /// reads X where its line floats (<see cref="Read"/>).
        /// </summary>
        internal bool ExportIsChipPin(string target)
        {
            int dot = target.LastIndexOf('.');
            return dot > 0 && _chipByRef.ContainsKey(target.Substring(0, dot));
        }

        /// <summary>
        /// The line a target (connector pin, chip pin or signal) is on.
        /// </summary>
        internal int ExportNetOf(string target)
            => _netByPin.TryGetValue(target, out int pn) ? pn : NetIndex(target);
    }
}

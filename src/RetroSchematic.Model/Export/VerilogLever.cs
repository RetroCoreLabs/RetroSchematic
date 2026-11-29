//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// One switch lever set for a Verilog export: on joins its two lines, off keeps them apart.
    /// </summary>
    /// <param name="Ref">
    /// The switch block's board position, such as 15E.
    /// </param>
    /// <param name="Lever">
    /// The lever number, from 1.
    /// </param>
    /// <param name="On">
    /// True for on (contact closed).
    /// </param>
    public sealed record VerilogLever(string Ref, int Lever, bool On);
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Text.Json.Serialization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The sheet file's JSON code, written by the compiler instead of found by reflection when
    /// the program runs, so a trimmed download still reads and writes sheets.
    /// </summary>
    /// <remarks>
    /// Every type reached from a listed type is included. The naming, comments, enum and escape
    /// rules are set where the options are made (<see cref="NetlistReader"/>), not here.
    /// A type missing from this list fails loudly when it is read or written.
    /// </remarks>
    [JsonSerializable(typeof(Netlist))]
    [JsonSerializable(typeof(BoardTemplate))]
    [JsonSerializable(typeof(CardFactsFile))]
    internal sealed partial class SheetJsonContext : JsonSerializerContext
    {
    }
}

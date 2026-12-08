//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The JSON code for the review export and training files, written by the compiler so a
    /// trimmed download still writes them.
    /// </summary>
    /// <remarks>
    /// The training round file is a name-to-value table whose values are text or whole numbers;
    /// both kinds are listed so they can be written from an <c>object</c> slot.
    /// </remarks>
    [JsonSourceGenerationOptions(WriteIndented = true)]
    [JsonSerializable(typeof(string))]
    [JsonSerializable(typeof(int))]
    [JsonSerializable(typeof(Dictionary<string, object>))]
    internal sealed partial class ReviewJsonContext : JsonSerializerContext
    {
    }
}

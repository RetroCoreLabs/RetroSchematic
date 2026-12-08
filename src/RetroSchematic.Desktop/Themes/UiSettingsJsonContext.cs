//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Text.Json.Serialization;

namespace RetroSchematic.Desktop.Themes
{
    /// <summary>
    /// The window settings file's JSON code, written by the compiler instead of found by
    /// reflection, so a trimmed download still reads and saves the settings.
    /// </summary>
    /// <remarks>
    /// The same file as before: names as in the code, written indented.
    /// </remarks>
    [JsonSourceGenerationOptions(WriteIndented = true)]
    [JsonSerializable(typeof(UiSettings))]
    internal sealed partial class UiSettingsJsonContext : JsonSerializerContext
    {
    }
}

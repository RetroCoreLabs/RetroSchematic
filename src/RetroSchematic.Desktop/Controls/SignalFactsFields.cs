//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The fields of the signal facts editor.
    /// </summary>
    public sealed class SignalFactsFields
    {
        /// <summary>
        /// The signal's name, without subscript.
        /// </summary>
        public TextBox Name { get; } = FactsEditor.Box(null, "name, e.g. BD3");

        /// <summary>
        /// The subscript: 1 (active high), 0 (active low) or none.
        /// </summary>
        public ComboBox Level { get; } = FactsEditor.Combo(FactsEditor.Levels, "The ND subscript: 1 = active when high, 0 = active when low");

        /// <summary>
        /// What drives the line; the first item is "not known".
        /// </summary>
        public ComboBox Drive { get; } = FactsEditor.Combo(FactsEditor.Drives, "What kind of output drives the line");

        /// <summary>
        /// How sure the drive is; the first item is "not written".
        /// </summary>
        public ComboBox DriveConfidence { get; } = FactsEditor.Combo(FactsEditor.DriveConfidences, "How sure the drive is");

        /// <summary>
        /// The pull-up resistor (only on an open-collector line).
        /// </summary>
        public TextBox PullUp { get; } = FactsEditor.Box(null, "pull-up, e.g. 1k to +5V (open-collector only)");
    }
}

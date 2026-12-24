//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia.Controls;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The fields of the part editor.
    /// </summary>
    public sealed class PartFactsFields
    {
        /// <summary>
        /// How sure the part's reading is.
        /// </summary>
        public ComboBox Confidence { get; } = FactsEditor.Combo(FactsEditor.Confidences, "How sure the part's reading is");

        /// <summary>
        /// One of the part's pins that is on a signal.
        /// </summary>
        public ComboBox Pin { get; } = FactsEditor.Combo(Array.Empty<string>(), "The pin to set");

        /// <summary>
        /// How sure the picked pin's reading is.
        /// </summary>
        public ComboBox PinConfidence { get; } = FactsEditor.Combo(FactsEditor.Confidences, "How sure the pin's reading is");

        /// <summary>
        /// The part's note (free text; empty removes it).
        /// </summary>
        public TextBox Note { get; } = FactsEditor.Box(null, "note on the part");

        /// <summary>
        /// The picked pin's note (free text; empty removes it).
        /// </summary>
        public TextBox PinNote { get; } = FactsEditor.Box(null, "note on the pin");
    }
}

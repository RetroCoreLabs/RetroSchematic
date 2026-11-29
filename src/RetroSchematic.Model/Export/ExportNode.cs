//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One pin on a net in an export.
    /// </summary>
    public sealed class ExportNode
    {
        /// <summary>
        /// The part reference.
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// The pin number.
        /// </summary>
        public string Pin { get; set; } = "";
    }
}

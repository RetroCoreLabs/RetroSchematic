//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// An export that cannot be made: the lines say why (every OPEN connection and problem).
    /// </summary>
    public sealed class ExportException : Exception
    {
        /// <summary>
        /// Makes the exception from its lines.
        /// </summary>
        /// <param name="lines">
        /// One line per OPEN connection or problem.
        /// </param>
        public ExportException(List<string> lines)
            : base("The export cannot be made:" + Environment.NewLine + string.Join(Environment.NewLine, lines))
        {
            Lines = lines;
        }

        /// <summary>
        /// One line per OPEN connection or problem.
        /// </summary>
        public List<string> Lines { get; }
    }
}

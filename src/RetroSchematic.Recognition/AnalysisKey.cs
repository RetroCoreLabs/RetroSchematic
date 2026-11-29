//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// What a page analysis depends on (<see cref="StoredAnalysis.KeyFor"/>): two runs with the same
    /// key give the same finds.
    /// </summary>
    public sealed class AnalysisKey
    {
        /// <summary>
        /// Gets or sets the SHA-256 of the picture analysed, lower-case hex.
        /// </summary>
        public string Image { get; set; } = "";

        /// <summary>
        /// Gets or sets the dpi a PDF page was rendered at, or null for a picture source.
        /// </summary>
        public int? Dpi { get; set; }

        /// <summary>
        /// Gets or sets the model files and their SHA-256, "name:hash" each.
        /// </summary>
        public string[] Models { get; set; } = Array.Empty<string>();

        /// <summary>
        /// Gets or sets the analyser version (<see cref="StoredAnalysis.AnalyserVersion"/>).
        /// </summary>
        public int Analyser { get; set; }

        /// <summary>
        /// Gets or sets the board grid: <c>nord-10</c> or <c>nd-100</c>.
        /// </summary>
        public string Board { get; set; } = "";

        /// <summary>
        /// Gets or sets the drawing style asked for (<c>hand</c>, <c>cad</c>), or null when the
        /// page-style rule decided.
        /// </summary>
        public string? Style { get; set; }

        /// <summary>
        /// Gets or sets the detector threshold.
        /// </summary>
        public double Threshold { get; set; }

        /// <summary>
        /// Gets or sets whether the page turn was looked for.
        /// </summary>
        public bool FindTurn { get; set; }

        /// <summary>
        /// Gets or sets the SHA-256 of the catalogue's chip names (sorted, one per line).
        /// </summary>
        public string Catalogue { get; set; } = "";
    }
}

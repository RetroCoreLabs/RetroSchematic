//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Where the original scan goes when it is shown behind the drawing to compare. A sheet file
    /// keeps no corners or scale that tie a source page to the drawing (the drawing is laid out
    /// afresh, not traced over the page), so the page is fitted into the drawing's frame: as large
    /// as fits, its shape kept, centred. That is only roughly lined up, and <see cref="Note"/>
    /// says so.
    /// </summary>
    public static class ScanUnderlay
    {
        /// <summary>
        /// The text for the status bar that says how the scan is lined up.
        /// </summary>
        public const string Note = "The scan is fitted to the drawing's frame (its shape kept, centred): the sheet stores no corners or scale for its pages, so the lining up is approximate.";

        /// <summary>
        /// The box the scan is drawn in, in drawing units: fitted into the drawing's frame with
        /// its shape kept, and centred.
        /// </summary>
        /// <param name="d">
        /// The drawing shown.
        /// </param>
        /// <param name="imageWidth">
        /// The scan's width in pixels.
        /// </param>
        /// <param name="imageHeight">
        /// The scan's height in pixels.
        /// </param>
        /// <returns>
        /// The box.
        /// </returns>
        /// <exception cref="ArgumentOutOfRangeException">
        /// A size that is not more than 0.
        /// </exception>
        public static PartFrame Fit(SchematicDrawing d, double imageWidth, double imageHeight)
        {
            if (imageWidth <= 0 || imageHeight <= 0)
                throw new ArgumentOutOfRangeException(nameof(imageWidth), "A picture has a size above 0.");
            double scale = Math.Min(d.Width / imageWidth, d.Height / imageHeight);
            double w = imageWidth * scale, h = imageHeight * scale;
            return new PartFrame((d.Width - w) / 2, (d.Height - h) / 2, w, h);
        }
    }
}

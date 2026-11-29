//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;

namespace RetroSchematic.Recognition;

/// <summary>
/// Pre-marks the chip boxes of an original page for a person to check (docs/CARD-LIBRARY.md,
/// "Checking the chip boxes"): the page analyser runs on the page, and every find of kind
/// <c>chip</c> becomes a review box, not checked. Nothing is learned here; training waits for
/// the checked boxes.
/// </summary>
public static class BoxPremark
{
    /// <summary>
    /// The finds of one kind the review takes from an analysis.
    /// </summary>
    public const string ReviewKind = "chip";

    /// <summary>
    /// Turns the chip finds of an analysis into review boxes, not checked, in the order found.
    /// </summary>
    /// <param name="analysis">
    /// The page analysis.
    /// </param>
    /// <param name="source">
    /// The source page analysed, 1 = first.
    /// </param>
    /// <param name="made">
    /// When the analysis was made (written into each box's finder text).
    /// </param>
    /// <returns>
    /// The boxes.
    /// </returns>
    public static List<ReviewBox> FromAnalysis(PageAnalysis analysis, int source, DateTimeOffset made)
    {
        List<ReviewBox> boxes = new List<ReviewBox>();
        string finder = analysis.Detector + ", " + made.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        for (int i = 0; i < analysis.Finds.Count; i++)
        {
            PageFind f = analysis.Finds[i];
            if (f.Kind != ReviewKind || f.Width <= 0 || f.Height <= 0)
                continue;
            boxes.Add(new ReviewBox
            {
                Source = source,
                X = f.X,
                Y = f.Y,
                Width = f.Width,
                Height = f.Height,
                Kind = f.Kind,
                Code = f.Code,
                Type = f.TypeId,
                // the detector's score is 0..1; rounded so the file stays readable
                Score = Math.Round(Math.Clamp(f.Score, 0, 1), 3),
                Finder = finder,
                State = ReviewState.NotChecked,
            });
        }
        return boxes;
    }

    /// <summary>
    /// Runs the analyser on a page picture and returns its chip boxes, not checked.
    /// </summary>
    /// <param name="analyser">
    /// The page analyser.
    /// </param>
    /// <param name="picture">
    /// The page picture (PNG or JPEG bytes).
    /// </param>
    /// <param name="range">
    /// The position code range of the card's board.
    /// </param>
    /// <param name="chipIds">
    /// The catalogue's chip names.
    /// </param>
    /// <param name="source">
    /// The source page, 1 = first.
    /// </param>
    /// <param name="made">
    /// When it runs.
    /// </param>
    /// <returns>
    /// The boxes.
    /// </returns>
    public static List<ReviewBox> Run(PageAnalyser analyser, byte[] picture, CodeRange range, IReadOnlyCollection<string> chipIds, int source, DateTimeOffset made)
        => FromAnalysis(analyser.Analyse(GreyImage.FromEncoded(picture), range, chipIds), source, made);
}

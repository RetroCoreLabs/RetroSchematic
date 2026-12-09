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
/// <c>chip</c> (a whole chip) or <c>gate</c> (one gate symbol) becomes a review box, not
/// checked. Nothing is learned here; training waits for the checked boxes.
/// </summary>
public static class BoxPremark
{
    /// <summary>
    /// Turns the chip and gate finds of an analysis into review boxes, not checked, in the order found.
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
    /// <param name="kinds">
    /// The kinds to take (<c>chip</c>, <c>gate</c>), or null for both.
    /// </param>
    /// <returns>
    /// The boxes.
    /// </returns>
    public static List<ReviewBox> FromAnalysis(PageAnalysis analysis, int source, DateTimeOffset made, IReadOnlyList<string>? kinds = null)
    {
        List<ReviewBox> boxes = new List<ReviewBox>();
        string finder = analysis.Detector + ", " + made.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        for (int i = 0; i < analysis.Finds.Count; i++)
        {
            PageFind f = analysis.Finds[i];
            bool chip = f.Kind == ReviewBoxes.KindChip, gate = f.Kind == ReviewBoxes.KindGate;
            if ((!chip && !gate) || f.Width <= 0 || f.Height <= 0)
                continue;
            if (kinds != null && !Contains(kinds, f.Kind))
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
                Gate = gate ? f.GateKind : null,
                // the detector's score is 0..1; rounded so the file stays readable
                Score = Math.Round(Math.Clamp(f.Score, 0, 1), 3),
                Finder = finder,
                State = ReviewState.NotChecked,
            });
        }
        return boxes;
    }

    /// <summary>
    /// Runs the analyser on a page picture and returns its chip and gate boxes, not checked.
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
    /// <param name="kinds">
    /// The kinds to take, or null for both.
    /// </param>
    /// <returns>
    /// The boxes.
    /// </returns>
    public static List<ReviewBox> Run(PageAnalyser analyser, byte[] picture, CodeRange range, IReadOnlyCollection<string> chipIds, int source, DateTimeOffset made, IReadOnlyList<string>? kinds = null)
    {
        GreyImage page = GreyImage.FromEncoded(picture);
        List<ReviewBox> boxes = FromAnalysis(analyser.Analyse(page, range, chipIds), source, made, kinds);
        // chips drawn side by side in one body: the analyser boxes the first, SideBySide the rest
        int found = boxes.Count;
        for (int i = 0; i < found; i++)
        {
            ReviewBox b = boxes[i];
            if (b.Kind != ReviewBoxes.KindChip)
                continue;
            List<(int X, int Width)> cells = SideBySide.Right(page, (int)b.X, (int)b.Y, (int)b.Width, (int)b.Height);
            for (int k = 0; k < cells.Count; k++)
            {
                boxes.Add(new ReviewBox
                {
                    Source = source,
                    X = cells[k].X,
                    Y = b.Y,
                    Width = cells[k].Width,
                    Height = b.Height,
                    Kind = ReviewBoxes.KindChip,
                    Finder = "side by side, " + made.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture),
                    State = ReviewState.NotChecked,
                });
            }
        }
        return boxes;
    }

    // a plain search (no LINQ)
    private static bool Contains(IReadOnlyList<string> kinds, string kind)
    {
        for (int i = 0; i < kinds.Count; i++)
        {
            if (kinds[i] == kind)
                return true;
        }
        return false;
    }
}

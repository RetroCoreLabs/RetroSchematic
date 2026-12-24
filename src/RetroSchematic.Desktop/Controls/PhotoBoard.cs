//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Avalonia;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Where the board is in a photo of it: the board type a card names, and the board's four
    /// corners in the photo's pixels. The chip boxes, the grid and the edge fingers are all placed
    /// from those corners.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The one copy of these rules. The desktop window (MainWindow.RefreshPcb and MainWindow.Side)
    /// and the web page (RetroSchematic.Browser, which links this file) both call it, so a photo
    /// gets the same corners in both. It was inside MainWindow until 2026-12-24.
    /// </para>
    /// </remarks>
    public static class PhotoBoard
    {
        /// <summary>
        /// The corners were set by hand and are stored in the card (<see cref="BoardPhoto.Corners"/>).
        /// </summary>
        public const string Saved = "saved";

        /// <summary>
        /// The board's outline was found in the photo (<see cref="FindCorners"/>).
        /// </summary>
        public const string Found = "found";

        /// <summary>
        /// No corners are stored and the board was not found: the whole picture is taken as the board.
        /// </summary>
        public const string WholePicture = "whole picture";

        /// <summary>
        /// The name of the board type file (catalog/boards/NAME.json) for a card: the one the card
        /// names, else the standard card of the card's machine.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// The board type's name, or null when the card names none and its machine has no standard card.
        /// </returns>
        public static string? TemplateId(Netlist n)
            => n.Pcb?.Template ?? (n.Board?.NdSystem == "NORD-10" ? "nord10-card" : n.Board?.NdSystem == "ND-100" ? "nd100-card" : null);

        /// <summary>
        /// Why a card's photos get no chip boxes: it has no board type, or the board type has no
        /// column grid for the card.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="template">
        /// The board type found for it (<see cref="TemplateId"/>), or null when there is none.
        /// </param>
        /// <returns>
        /// The reason as a sentence, or an empty text when the board type has a grid for the card.
        /// </returns>
        public static string Problem(Netlist n, BoardTemplate? template)
        {
            if (template == null)
            {
                string? id = TemplateId(n);
                return id == null ? "The sheet names no board type (pcb.template, or the board's ND machine)." : "There is no board type file catalog/boards/" + id + ".json.";
            }

            if (template.ColumnsFor(n.Pcb?.Generation) == null)
            {
                return n.Pcb?.Generation == null && template.Generations != null
                    ? "The board type " + template.Id + " has several grids: the sheet names none (pcb.generation)."
                    : "The board type " + template.Id + " has no columns" + (n.Pcb?.Generation == null ? "" : " for generation " + n.Pcb.Generation) + " (open).";
            }

            return "";
        }

        /// <summary>
        /// Finds the board's outline in a photo, on a copy of it at most 600 pixels wide.
        /// </summary>
        /// <param name="bitmap">
        /// The photo.
        /// </param>
        /// <param name="size">
        /// The board's size, from its board type.
        /// </param>
        /// <returns>
        /// The four corners in the photo's own pixels, or null when no board was found.
        /// </returns>
        public static GridPoint[]? FindCorners(Bitmap bitmap, BoardSize size)
        {
            GridPoint[]? result = null;
            PixelSize full = bitmap.PixelSize;
            int w = Math.Min(600, full.Width);
            int h = Math.Max(1, (int)Math.Round((double)full.Height * w / full.Width));
            using (Bitmap small = bitmap.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.LowQuality))
            {
                int stride = w * 4;
                byte[] pixels = new byte[stride * h];
                GCHandle pin = GCHandle.Alloc(pixels, GCHandleType.Pinned);
                try
                {
                    small.CopyPixels(new PixelRect(0, 0, w, h), pin.AddrOfPinnedObject(), pixels.Length, stride);
                }
                finally
                {
                    pin.Free();
                }
                GridPoint[]? c = PcbGrid.FindOutline(pixels, w, h, stride, size);
                if (c != null)
                {
                    double k = (double)full.Width / w;
                    result = new GridPoint[4];
                    for (int i = 0; i < 4; i++)
                        result[i] = new GridPoint(c[i].X * k, c[i].Y * k);
                }
            }
            return result;
        }

        /// <summary>
        /// The board's corners in a photo: the ones stored in the card, else the outline found in
        /// the photo, else the whole picture.
        /// </summary>
        /// <param name="photo">
        /// The photo's entry in the card.
        /// </param>
        /// <param name="bitmap">
        /// The photo.
        /// </param>
        /// <param name="template">
        /// The card's board type, or null when it has none: the board is then not looked for.
        /// </param>
        /// <param name="found">
        /// What <see cref="FindCorners"/> gave for each photo file so far (null for a photo with no
        /// board found), so a photo is searched once. Filled here.
        /// </param>
        /// <param name="from">
        /// Where the corners came from: <see cref="Saved"/>, <see cref="Found"/> or
        /// <see cref="WholePicture"/>.
        /// </param>
        /// <returns>
        /// The four corners in the photo's pixels: top left, top right, bottom right, bottom left
        /// for the whole picture; in the stored or found order otherwise.
        /// </returns>
        public static GridPoint[] Corners(BoardPhoto photo, Bitmap bitmap, BoardTemplate? template, Dictionary<string, GridPoint[]?> found, out string from)
        {
            if (photo.Corners != null && photo.Corners.Count == 4)
            {
                GridPoint[] saved = new GridPoint[4];
                for (int i = 0; i < 4; i++)
                    saved[i] = new GridPoint(photo.Corners[i].X, photo.Corners[i].Y);
                from = Saved;
                return saved;
            }

            if (template != null)
            {
                if (!found.TryGetValue(photo.File, out GridPoint[]? known))
                {
                    known = FindCorners(bitmap, template.Size);
                    found[photo.File] = known;
                }

                if (known != null)
                {
                    from = Found;
                    return known;
                }
            }

            PixelSize s = bitmap.PixelSize;
            from = WholePicture;
            return new[] { new GridPoint(0, 0), new GridPoint(s.Width, 0), new GridPoint(s.Width, s.Height), new GridPoint(0, s.Height) };
        }
    }
}

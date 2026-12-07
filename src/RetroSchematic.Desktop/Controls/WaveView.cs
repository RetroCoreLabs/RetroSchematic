//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Media;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;
using Point = Avalonia.Point;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Draws waveforms, one row per signal, like a logic analyser: 1 high, 0 low, Z on the middle
    /// line, X as a filled band. Time runs left to right from <see cref="StartPs"/> at
    /// <see cref="PsPerPixel"/>; the colours are the theme's value colours, as on the drawing.
    /// </summary>
    public sealed class WaveView : Control
    {
        // the shared monospace font of the theme (UiMonoFont, UI guide section 10), looked up on
        // every paint so a change of the font setting follows
        private Typeface MonoFace => new(this.TryFindResource("UiMonoFont", ActualThemeVariant, out object? f) && f is FontFamily ff ? ff : FontFamily.Default);

        private readonly List<string> _names = new();
        private readonly List<List<WaveStep>> _waves = new();

        /// <summary>
        /// Height of one signal's row, in pixels.
        /// </summary>
        public const double RowHeight = 30;

        /// <summary>
        /// Width of the name column on the left, in pixels.
        /// </summary>
        public const double NameWidth = 150;

        /// <summary>
        /// Creates the view; it repaints when the theme changes.
        /// </summary>
        public WaveView()
        {
            ClipToBounds = true;
            ActualThemeVariantChanged += (s, e) => InvalidateVisual();
        }

        /// <summary>
        /// The time at the left edge of the plot, in picoseconds.
        /// </summary>
        public long StartPs { get; set; }

        /// <summary>
        /// How much time one pixel shows, in picoseconds.
        /// </summary>
        public double PsPerPixel { get; set; } = 100;

        /// <summary>
        /// The time now (the end of the record), in picoseconds; the plot stops there.
        /// </summary>
        public long EndPs { get; set; }

        /// <summary>
        /// The number of rows shown.
        /// </summary>
        public int Rows => _names.Count;

        /// <summary>
        /// The width in pixels the plot has for time (the control less the name column).
        /// </summary>
        public double PlotWidth => Math.Max(1, Bounds.Width - NameWidth);

        /// <summary>
        /// Sets the rows to show.
        /// </summary>
        /// <param name="names">
        /// The signal names, one per row.
        /// </param>
        /// <param name="waves">
        /// Their waveforms, in the same order.
        /// </param>
        public void SetRows(List<string> names, List<List<WaveStep>> waves)
        {
            _names.Clear();
            _names.AddRange(names);
            _waves.Clear();
            _waves.AddRange(waves);
            Height = Math.Max(RowHeight, _names.Count * RowHeight);
            InvalidateVisual();
        }

        /// <summary>
        /// The waveform of a row, for tests.
        /// </summary>
        /// <param name="row">
        /// The row.
        /// </param>
        /// <returns>
        /// Its steps.
        /// </returns>
        public List<WaveStep> WaveOf(int row) => _waves[row];

        /// <inheritdoc/>
        public override void Render(DrawingContext context)
        {
            IBrush paper = Brush(DrawingColours.Key(SchematicColour.Paper));
            IBrush ink = Brush(DrawingColours.Key(SchematicColour.Title));
            IBrush grid = Brush(DrawingColours.Key(SchematicColour.ChipOutline));
            IBrush zero = Brush(DrawingColours.Key(SchematicColour.ValueZero));
            IBrush one = Brush(DrawingColours.Key(SchematicColour.ValueOne));
            IBrush unknown = Brush(DrawingColours.Key(SchematicColour.ValueUnknown));
            IBrush floating = Brush(DrawingColours.Key(SchematicColour.ValueNotDriven));
            context.FillRectangle(paper, new Rect(Bounds.Size));
            double w = PlotWidth;
            Pen gridPen = new(grid, 0.5, new DashStyle(new double[] { 2, 4 }, 0));
            // a time mark every 100 pixels, with the time written at the top
            for (double x = 0; x < w; x += 100)
            {
                long t = StartPs + (long)(x * PsPerPixel);
                context.DrawLine(gridPen, new Point(NameWidth + x, 0), new Point(NameWidth + x, Bounds.Height));
                FormattedText ft = new(LogicSim.TimeText(t), CultureInfo.InvariantCulture, FlowDirection.LeftToRight, MonoFace, 9, grid);
                context.DrawText(ft, new Point(NameWidth + x + 2, 0));
            }
            for (int r = 0; r < _names.Count; r++)
            {
                double top = r * RowHeight;
                FormattedText name = new(_names[r], CultureInfo.InvariantCulture, FlowDirection.LeftToRight, MonoFace, 11, ink);
                context.DrawText(name, new Point(4, top + 8));
                double hi = top + 8, lo = top + RowHeight - 6, mid = (hi + lo) / 2;
                List<WaveStep> steps = _waves[r];
                double lastY = -1;
                for (int i = 0; i < steps.Count; i++)
                {
                    long from = steps[i].TimePs;
                    long to = i + 1 < steps.Count ? steps[i + 1].TimePs : EndPs;
                    double x1 = NameWidth + Math.Max(0, (from - StartPs) / PsPerPixel);
                    double x2 = NameWidth + Math.Min(w, (to - StartPs) / PsPerPixel);
                    if (x2 < NameWidth || x1 > NameWidth + w || x2 < x1)
                        continue;
                    SimValue v = steps[i].Value;
                    if (v == SimValue.Unknown)
                    {
                        // X: a band across the row, so it cannot be taken for a level
                        context.FillRectangle(unknown, new Rect(x1, hi, Math.Max(1, x2 - x1), lo - hi));
                        lastY = -1;
                        continue;
                    }
                    double y = v == SimValue.High ? hi : v == SimValue.Low ? lo : mid;
                    IBrush b = v == SimValue.High ? one : v == SimValue.Low ? zero : floating;
                    Pen pen = new(b, 2);
                    if (lastY >= 0 && lastY != y)
                        context.DrawLine(pen, new Point(x1, lastY), new Point(x1, y));
                    context.DrawLine(pen, new Point(x1, y), new Point(x2, y));
                    lastY = y;
                }
                context.DrawLine(new Pen(grid, 0.5), new Point(0, top + RowHeight), new Point(Bounds.Width, top + RowHeight));
            }
        }

        private IBrush Brush(string key)
        {
            if (this.TryFindResource(key, ActualThemeVariant, out object? found) && found is IBrush b)
                return b;
            // a missing theme colour shows loudly, as on the drawing (SchematicCanvas)
            return Brushes.Magenta;
        }
    }
}

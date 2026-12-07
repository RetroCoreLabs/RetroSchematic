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
using Avalonia.Input;
using Avalonia.Media;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;
using Point = Avalonia.Point;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Draws one chip with its pins (<see cref="ChipDiagram"/>), coloured by what they are for:
    /// input blue, output green, power red, other grey. The wheel zooms, dragging moves, a
    /// double-click fits.
    /// </summary>
    public sealed class ChipView : Control
    {
        // the shared monospace font of the theme (UiMonoFont, UI guide section 10), looked up on
        // every paint so a change of the font setting follows
        private Typeface MonoFace => new(this.TryFindResource("UiMonoFont", ActualThemeVariant, out object? f) && f is FontFamily ff ? ff : FontFamily.Default);

        private Typeface MonoBoldFace => new(this.TryFindResource("UiMonoFont", ActualThemeVariant, out object? f) && f is FontFamily ff ? ff : FontFamily.Default, FontStyle.Normal, FontWeight.Bold);

        private const double RowHeight = 26;
        private const double ColumnWidth = 70;
        private const double PinLength = 44;
        private const double FontSize = 13;

        // the theme's colour of each pin group, in PinGroup order (Themes/DrawingColours.cs); looked up on every
        // paint, never kept, so a theme change re-colours the picture
        private static readonly string[] s_groupKeys =
        {
            DrawingColours.Key(DrawingColours.PinInput),
            DrawingColours.Key(DrawingColours.PinOutput),
            DrawingColours.Key(DrawingColours.PinPower),
            DrawingColours.Key(DrawingColours.PinOther),
        };


        private ChipDiagram? _diagram;
        private List<ShortPin> _marked = new();
        private readonly List<(Rect Area, int Number)> _areas = new();
        private string _title = "";
        private double _zoom = 1;
        private Vector _offset;
        private Point? _dragFrom;

        /// <summary>
        /// Creates the control; it repaints when the theme changes.
        /// </summary>
        public ChipView()
        {
            ClipToBounds = true;
            ActualThemeVariantChanged += (s, e) => InvalidateVisual();
        }

        /// <summary>
        /// The picture shown, or null.
        /// </summary>
        public ChipDiagram? Diagram => _diagram;

        /// <summary>
        /// The zoom factor (1 = one drawing unit per screen pixel).
        /// </summary>
        public double Zoom => _zoom;

        /// <summary>
        /// Shows a chip, fitted.
        /// </summary>
        /// <param name="diagram">
        /// The picture, or null for none.
        /// </param>
        /// <param name="title">
        /// The text over it.
        /// </param>
        public void Show(ChipDiagram? diagram, string title)
        {
            _diagram = diagram;
            _title = title;
            FitToWindow();
        }

        /// <summary>
        /// Marks the pins not settled on the page: <c>*</c> no box yet, the word unsure for a doubtful reading. The zoom
        /// stays.
        /// </summary>
        /// <param name="pins">
        /// The pins.
        /// </param>
        public void Mark(List<ShortPin> pins)
        {
            _marked = pins;
            InvalidateVisual();
        }

        /// <summary>
        /// Scales and centres the whole chip in the control.
        /// </summary>
        public void FitToWindow()
        {
            if (_diagram != null && Bounds.Width > 0 && Bounds.Height > 0)
            {
                Size size = Measure(_diagram, out _, out _);
                _zoom = Math.Clamp(Math.Min(Bounds.Width / size.Width, Bounds.Height / size.Height), 0.1, 20);
                _offset = new Vector((Bounds.Width - (size.Width * _zoom)) / 2, (Bounds.Height - (size.Height * _zoom)) / 2);
            }
            InvalidateVisual();
        }

        /// <inheritdoc/>
        public override void Render(DrawingContext context)
        {
            context.FillRectangle(Brush(DrawingColours.Key(SchematicColour.Paper)), new Rect(Bounds.Size));
            if (_diagram == null)
                return;
            using (context.PushTransform(Matrix.CreateScale(_zoom, _zoom) * Matrix.CreateTranslation(_offset)))
                DrawChip(context, _diagram);
        }

        /// <inheritdoc/>
        protected override void OnSizeChanged(SizeChangedEventArgs e)
        {
            base.OnSizeChanged(e);
            FitToWindow();
        }

        /// <inheritdoc/>
        protected override void OnPointerWheelChanged(PointerWheelEventArgs e)
        {
            base.OnPointerWheelChanged(e);
            Point at = e.GetPosition(this);
            double z = Math.Clamp(_zoom * (e.Delta.Y > 0 ? 1.2 : 1 / 1.2), 0.1, 20);
            // the point under the pointer stays under it
            _offset = new Vector(at.X - ((at.X - _offset.X) / _zoom * z), at.Y - ((at.Y - _offset.Y) / _zoom * z));
            _zoom = z;
            InvalidateVisual();
            e.Handled = true;
        }

        /// <inheritdoc/>
        protected override void OnPointerPressed(PointerPressedEventArgs e)
        {
            base.OnPointerPressed(e);
            if (e.ClickCount == 2)
            {
                FitToWindow();
            }
            else
            {
                _dragFrom = e.GetPosition(this);
                e.Pointer.Capture(this);
            }
            e.Handled = true;
        }

        /// <inheritdoc/>
        protected override void OnPointerMoved(PointerEventArgs e)
        {
            base.OnPointerMoved(e);
            ToolTip.SetTip(this, HintAt(e.GetPosition(this)));
            if (_dragFrom is not Point from)
                return;
            Point now = e.GetPosition(this);
            _offset += now - from;
            _dragFrom = now;
            InvalidateVisual();
        }

        /// <inheritdoc/>
        protected override void OnPointerReleased(PointerReleasedEventArgs e)
        {
            base.OnPointerReleased(e);
            _dragFrom = null;
            e.Pointer.Capture(null);
        }

        // the whole picture's size, the body in it, and how much the rows are moved down
        private Size Measure(ChipDiagram d, out Rect body, out double rowsFrom)
        {
            double left = 0, right = 0;
            int bottom = 0;
            for (int i = 0; i < d.Pins.Count; i++)
            {
                DiagramPin p = d.Pins[i];
                double w = Text(p.Label, MonoFace, Brush(DrawingColours.Key(SchematicColour.Paper)), FontSize).Width;
                if (p.Edge == PinEdge.Left)
                    left = Math.Max(left, w);
                else if (p.Edge == PinEdge.Right)
                    right = Math.Max(right, w);
                else
                    bottom++;
            }
            // the side margin holds the word unsure beside a pin
            const double Margin = 10, Side = 42, Title = 30;
            double width = Math.Max(Math.Max(left + right + 50, 110), (bottom * ColumnWidth) + 10);
            // room inside for the names of the bottom pins
            double upper = 10, lower = bottom > 0 ? 30 : 10;
            body = new Rect(Side + PinLength, Margin + Title, width, upper + (d.Rows * RowHeight) + lower);
            rowsFrom = body.Y + upper;
            return new Size(width + (2 * (Side + PinLength)), body.Bottom + (bottom > 0 ? PinLength : 0) + Margin);
        }

        private static FormattedText Text(string s, Typeface face, IBrush brush, double size)
            => new(s, CultureInfo.InvariantCulture, FlowDirection.LeftToRight, face, size, brush);

        // what to show when the mouse rests there: the pin under it, else how to use the picture
        private string HintAt(Point at)
        {
            Point p = new((at.X - _offset.X) / _zoom, (at.Y - _offset.Y) / _zoom);
            for (int i = 0; i < _areas.Count; i++)
            {
                if (!_areas[i].Area.Contains(p))
                    continue;
                for (int k = 0; k < _marked.Count; k++)
                {
                    if (_marked[k].Number == _areas[i].Number)
                        return _marked[k].Hint;
                }
                return "Pin " + _areas[i].Number.ToString(CultureInfo.InvariantCulture) + " is settled on the page.";
            }
            return "Wheel zooms, dragging moves, double-click fits. * = no box has this pin yet; unsure = read, but not certain";
        }

        private void DrawChip(DrawingContext context, ChipDiagram d)
        {
            Size size = Measure(d, out Rect body, out double rowsFrom);
            IBrush ink = Brush(DrawingColours.Key(SchematicColour.Title));
            FormattedText title = Text(_title, MonoBoldFace, ink, 18);
            context.DrawText(title, new Point((size.Width - title.Width) / 2, 8));
            context.DrawRectangle(null, new Pen(ink, 2), body, 4, 4);
            if (d.IsPhysical)
            {
                // the notch of the case: between pin 1 and the last pin
                Point c = new(body.Center.X, body.Y);
                StreamGeometry notch = new();
                using (StreamGeometryContext g = notch.Open())
                {
                    g.BeginFigure(new Point(c.X - 9, c.Y), false);
                    g.ArcTo(new Point(c.X + 9, c.Y), new Size(9, 9), 0, false, SweepDirection.CounterClockwise);
                }
                context.DrawGeometry(null, new Pen(ink, 2), notch);
            }
            _areas.Clear();
            int bottomCount = 0;
            for (int i = 0; i < d.Pins.Count; i++)
            {
                bottomCount += d.Pins[i].Edge == PinEdge.Bottom ? 1 : 0;
            }
            for (int i = 0; i < d.Pins.Count; i++)
            {
                DiagramPin p = d.Pins[i];
                IBrush colour = Brush(s_groupKeys[(int)p.Group]);
                FormattedText name = Text(p.Label, MonoFace, colour, FontSize);
                FormattedText number = Text(p.Number.ToString(CultureInfo.InvariantCulture), MonoBoldFace, Brush(DrawingColours.Key(SchematicColour.Paper)), FontSize);
                Point from, box, label;
                if (p.Edge is PinEdge.Left or PinEdge.Right)
                {
                    bool left = p.Edge == PinEdge.Left;
                    double y = rowsFrom + ((p.Place + 0.5) * RowHeight);
                    from = new Point(left ? body.X : body.Right, y);
                    box = new Point(left ? body.X - 28 : body.Right + 28, y);
                    label = new Point(left ? body.X + 8 : body.Right - 8 - name.Width, y - (name.Height / 2));
                }
                else
                {
                    double x = body.Center.X + ((p.Place - ((bottomCount - 1) / 2.0)) * ColumnWidth);
                    from = new Point(x, body.Bottom);
                    box = new Point(x, body.Bottom + 24);
                    label = new Point(x - (name.Width / 2), body.Bottom - 4 - name.Height);
                }
                context.DrawLine(new Pen(colour, 3), from, box);
                // the number in a filled box at the end of the pin
                context.DrawRectangle(colour, null, new Rect(box.X - 14, box.Y - 10, 28, 20), 3, 3);
                context.DrawText(number, new Point(box.X - (number.Width / 2), box.Y - (number.Height / 2)));
                context.DrawText(name, label);
                // where the mouse gets this pin's hint: the number box, its mark and the line
                _areas.Add((new Rect(box.X - 56, box.Y - 12, 112, 24).Intersect(p.Edge == PinEdge.Left ? new Rect(0, 0, body.X, size.Height) : p.Edge == PinEdge.Right ? new Rect(body.Right, 0, size.Width, size.Height) : new Rect(box.X - 16, body.Bottom, 56, size.Height)), p.Number));
                // the mark of a pin not settled, outside its number box
                for (int k = 0; k < _marked.Count; k++)
                {
                    if (_marked[k].Number != p.Number)
                        continue;
                    FormattedText mark = Text(_marked[k].Mark, MonoBoldFace, Brush(DrawingColours.Key(SchematicColour.Open)), _marked[k].Found ? 11 : 20);
                    double mx = p.Edge == PinEdge.Left ? box.X - 16 - mark.Width : box.X + 16;
                    context.DrawText(mark, new Point(mx, box.Y - (mark.Height / 2)));
                }
            }
        }

        private IBrush Brush(string key)
            => this.TryFindResource(key, ActualThemeVariant, out object? value) && value is IBrush b ? b : Brushes.Magenta;
    }
}

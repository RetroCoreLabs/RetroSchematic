//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Render;
using Point = Avalonia.Point;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Shows one picture - an original schematic page or a photo of the board - and zooms and
    /// pans it the way the drawing does: the wheel zooms round the mouse, a drag moves it, and
    /// <see cref="Fit"/> fits it to the window. Each view keeps its own zoom and place, so going
    /// back to a view finds it as it was left. The picture is drawn on the theme's paper colour;
    /// its own colours are never changed (a photo is a photo).
    /// </summary>
    public sealed class ImageView : Control
    {
        private const double MinZoom = 0.02;
        private const double MaxZoom = 16;

        private Bitmap? _bitmap;
        private double _zoom = 1;
        private Vector _offset;
        private bool _fitted;
        // a box to zoom to once the control has a size (ZoomTo before the first layout)
        private Rect? _zoomTarget;
        // the box ZoomTo showed last and the control size it was centred for: when the size changes (a panel
        // opens beside the view right after the pick) it is centred again, until the user moves or zooms
        private Rect? _shown;
        private Size _shownFor;
        // quarter turns clockwise the picture is shown at (0-3); the picture itself is unchanged
        private int _turns;
        private Point? _dragFrom;
        private Point _pressAt;
        private bool _editing;
        private bool _moved;

        // picture pixels per picture unit (a JPEG that says 72 or 300 dpi has a Size in
        // device-independent units that differs from its pixel count)
        private double _pxPerUnit = 1;

        /// <summary>
        /// The size of a corner handle on screen, pixels.
        /// </summary>
        public const double HandleSize = 12;

        /// <summary>
        /// The chip boxes on the photo (picture pixels), or null.
        /// </summary>
        public IReadOnlyList<PcbBox>? Boxes { get; set; }

        /// <summary>
        /// The page analyser's finds drawn on the picture (the Original view), or null: a sure
        /// find has a solid edge in the success colour, an unsure one a dashed edge in the warning
        /// colour, the picked one the selection colour. Each shows its label (the code read).
        /// </summary>
        public IReadOnlyList<FindMark>? Finds { get; set; }

        /// <summary>
        /// True to draw <see cref="Boxes"/>: see-through boxes with their position names.
        /// </summary>
        public bool ShowBoxes { get; set; }

        /// <summary>
        /// The box under the mouse (drawn stronger, even when the boxes are off), or null.
        /// </summary>
        public string? HotRef { get; set; }

        /// <summary>
        /// The picked part's box (drawn in the pick colour), or null.
        /// </summary>
        public string? PickedRef { get; set; }

        /// <summary>
        /// The board's outline in the picture (four corners, pixels), drawn with handles when
        /// <see cref="ShowOutline"/> is on.
        /// </summary>
        public IReadOnlyList<GridPoint>? Outline { get; set; }

        /// <summary>
        /// True to draw the board outline and its corner handles.
        /// </summary>
        public bool ShowOutline { get; set; }

        /// <summary>
        /// The board grid's lines on the photo (picture pixels): the edges between columns and
        /// between rows, drawn when <see cref="ShowGrid"/> is on.
        /// </summary>
        public IReadOnlyList<(GridPoint From, GridPoint To)>? GridLines { get; set; }

        /// <summary>
        /// The board rows' lines on the photo (picture pixels), drawn solid and thicker than the
        /// column lines so a person can see and drag them; drawn when <see cref="ShowGrid"/> is on.
        /// </summary>
        public IReadOnlyList<(GridPoint From, GridPoint To)>? GridRowLines { get; set; }

        /// <summary>
        /// The board grid's names (column numbers above and below the board, row letters left and
        /// right of it) at their places on the photo, drawn when <see cref="ShowGrid"/> is on.
        /// </summary>
        public IReadOnlyList<(GridPoint At, string Text)>? GridLabels { get; set; }

        /// <summary>
        /// True to draw the board grid: <see cref="GridLines"/> and <see cref="GridLabels"/>.
        /// </summary>
        public bool ShowGrid { get; set; }

        /// <summary>
        /// The distance between two neighbouring columns on the photo, in picture pixels: the grid
        /// names are sized to it so neighbouring numbers never cover each other.
        /// </summary>
        public double GridPitch { get; set; }

        /// <summary>
        /// The gold fingers of the board edge on the photo (picture pixels), or null.
        /// </summary>
        public IReadOnlyList<EdgeFinger>? Fingers { get; set; }

        /// <summary>
        /// True to draw <see cref="Fingers"/>: each finger outlined and named with its pin
        /// number and signal.
        /// </summary>
        public bool ShowFingers { get; set; }

        /// <summary>
        /// The pin of the finger under the mouse (drawn stronger), or -1.
        /// </summary>
        public int HotPin { get; set; } = -1;

        /// <summary>
        /// The owner name of the picked signal ("net:BA0_0"): its fingers are drawn in the pick
        /// colour. Null for none.
        /// </summary>
        public string? PickedNet { get; set; }

        /// <summary>
        /// Handles a point on the picture.
        /// </summary>
        /// <param name="point">
        /// The point, in picture pixels.
        /// </param>
        public delegate void PicturePointHandler(GridPoint point);

        /// <summary>
        /// The mouse moved over the picture (picture pixels).
        /// </summary>
        public event PicturePointHandler? PictureMoved;

        /// <summary>
        /// A click (press and release without a drag) on the picture (picture pixels).
        /// </summary>
        public event PicturePointHandler? PictureClicked;

        /// <summary>
        /// Asked when a drag starts at a picture point: true takes the drag for editing (a
        /// box or a corner), false lets it move the view. The second value says Shift is held.
        /// </summary>
        public Func<GridPoint, bool, bool>? EditStart { get; set; }

        /// <summary>
        /// The editing drag moved to a picture point.
        /// </summary>
        public Action<GridPoint>? EditMove { get; set; }

        /// <summary>
        /// The editing drag ended.
        /// </summary>
        public Action? EditEnd { get; set; }

        /// <summary>
        /// Screen pixels per picture pixel, for distances given on screen.
        /// </summary>
        public double ScreenPerPixel => _zoom / _pxPerUnit;

        /// <summary>
        /// A screen point as a picture point in pixels.
        /// </summary>
        /// <param name="screen">
        /// The point on the control.
        /// </param>
        /// <returns>
        /// The picture point.
        /// </returns>
        public GridPoint ToPicture(Point screen)
        {
            // screen -> the turned picture (units) -> the picture as stored
            double rx = (screen.X - _offset.X) / _zoom, ry = (screen.Y - _offset.Y) / _zoom;
            Size s = PictureSize;
            double u = rx, v = ry;
            if (_turns == 1)
            {
                u = ry;
                v = s.Height - rx;
            }
            else if (_turns == 2)
            {
                u = s.Width - rx;
                v = s.Height - ry;
            }
            else if (_turns == 3)
            {
                u = s.Width - ry;
                v = rx;
            }
            return new GridPoint(u * _pxPerUnit, v * _pxPerUnit);
        }

        /// <summary>
        /// A picture point in pixels as a screen point.
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        /// <returns>
        /// The point on the control.
        /// </returns>
        public Point ToScreen(GridPoint p)
        {
            // the picture as stored -> the turned picture (units) -> screen
            double u = p.X / _pxPerUnit, v = p.Y / _pxPerUnit;
            Size s = PictureSize;
            double rx = u, ry = v;
            if (_turns == 1)
            {
                rx = s.Height - v;
                ry = u;
            }
            else if (_turns == 2)
            {
                rx = s.Width - u;
                ry = s.Height - v;
            }
            else if (_turns == 3)
            {
                rx = v;
                ry = s.Width - u;
            }
            return new Point((rx * _zoom) + _offset.X, (ry * _zoom) + _offset.Y);
        }

        /// <summary>
        /// Gets the quarter turns clockwise the picture is shown at (0 to 3).
        /// </summary>
        public int Turns => _turns;

        /// <summary>
        /// Turns the shown picture by quarter turns and fits it to the window again. The
        /// picture, its boxes and every stored point stay as they are; only the view turns.
        /// </summary>
        /// <param name="quarters">
        /// Quarter turns: 1 clockwise, -1 anticlockwise, 2 half a turn.
        /// </param>
        public void Turn(int quarters)
        {
            _turns = (((_turns + quarters) % 4) + 4) % 4;
            _fitted = false;
            _shown = null;
            FitValues();
            InvalidateVisual();
        }

        // the stored picture's size in units (0 without a picture)
        private Size PictureSize => _bitmap?.Size ?? default;

        // the size the picture takes on screen at zoom 1, after turning
        private Size TurnedSize
        {
            get
            {
                Size s = PictureSize;
                return (_turns & 1) == 1 ? new Size(s.Height, s.Width) : s;
            }
        }

        /// <summary>
        /// Simulates a click at a picture point (tests).
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        public void ClickAt(GridPoint p) => PictureClicked?.Invoke(p);

        /// <summary>
        /// Simulates the mouse moving to a picture point (tests).
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        public void HoverAt(GridPoint p) => PictureMoved?.Invoke(p);

        /// <summary>
        /// The text shown when there is no picture, such as "No photo of the solder side".
        /// </summary>
        public string EmptyText { get; set; } = "";

        /// <summary>
        /// The picture shown, or null.
        /// </summary>
        public Bitmap? Bitmap => _bitmap;

        /// <summary>
        /// The zoom: screen pixels per picture pixel.
        /// </summary>
        public double Zoom => _zoom;

        /// <summary>
        /// Shows a picture from its file bytes, or nothing. A new picture is fitted to the window
        /// the first time it is drawn.
        /// </summary>
        /// <param name="bytes">
        /// A PNG or JPEG file's bytes, or null.
        /// </param>
        /// <param name="emptyText">
        /// What to say when there is no picture.
        /// </param>
        public void SetPicture(byte[]? bytes, string emptyText)
        {
            _bitmap?.Dispose();
            _bitmap = null;
            EmptyText = emptyText;
            if (bytes != null)
            {
                try
                {
                    using MemoryStream ms = new(bytes, writable: false);
                    _bitmap = new Bitmap(ms);
                    _pxPerUnit = _bitmap.Size.Width > 0 ? _bitmap.PixelSize.Width / _bitmap.Size.Width : 1;
                }
                catch (Exception ex) when (ex is ArgumentException || ex is InvalidOperationException || ex is IOException || ex is NotSupportedException)
                {
                    // a file that is not a picture this program can read: the view says why
                    _bitmap = null;
                    EmptyText = "The picture cannot be shown: " + ex.Message;
                }
            }
            _fitted = false;
            _shown = null;
            InvalidateVisual();
        }

        /// <summary>
        /// Fits the whole picture into the window, centred.
        /// </summary>
        public void Fit()
        {
            if (FitValues())
                InvalidateVisual();
        }

        /// <summary>
        /// Fits the whole picture, as <see cref="Fit"/> does, unless a box asked for with <see cref="ZoomTo"/> is
        /// waiting or shown: the automatic fit after a view or page change must not undo a pick made just after.
        /// </summary>
        public void FitUnlessZoomedTo()
        {
            if (_zoomTarget == null && _shown == null)
                Fit();
        }

        // the zoom and place that fit the picture; no redraw is asked for, so the drawing pass
        // itself can use it (asking for a redraw while drawing is refused by Avalonia)
        private bool FitValues()
        {
            if (_bitmap == null || Bounds.Width <= 0 || Bounds.Height <= 0)
                return false;
            Size s = TurnedSize;
            _zoom = Math.Clamp(Math.Min(Bounds.Width / s.Width, Bounds.Height / s.Height), MinZoom, MaxZoom);
            _offset = new Vector((Bounds.Width - (s.Width * _zoom)) / 2, (Bounds.Height - (s.Height * _zoom)) / 2);
            _fitted = true;
            _shown = null;
            return true;
        }

        /// <summary>
        /// Zooms by a factor, keeping the picture point under <paramref name="screen"/> still.
        /// </summary>
        /// <param name="screen">
        /// The point on the control.
        /// </param>
        /// <param name="factor">
        /// Above 1 zooms in.
        /// </param>
        public void ZoomAt(Point screen, double factor)
        {
            double z = Math.Clamp(_zoom * factor, MinZoom, MaxZoom);
            double px = (screen.X - _offset.X) / _zoom;
            double py = (screen.Y - _offset.Y) / _zoom;
            _zoom = z;
            _offset = new Vector(screen.X - (px * z), screen.Y - (py * z));
            _shown = null;
            InvalidateVisual();
        }

        /// <summary>
        /// Zooms round the middle of the control (the toolbar's zoom buttons).
        /// </summary>
        /// <param name="factor">
        /// Above 1 zooms in.
        /// </param>
        public void ZoomCentre(double factor) => ZoomAt(new Point(Bounds.Width / 2, Bounds.Height / 2), factor);

        /// <summary>
        /// Zooms so a box of the picture fills about a third of the control, centred on it (the
        /// chip-box review). Before the control has a size, the zoom is made at the first drawing.
        /// </summary>
        /// <param name="x">
        /// Left edge, picture pixels.
        /// </param>
        /// <param name="y">
        /// Top edge, picture pixels.
        /// </param>
        /// <param name="width">
        /// Width, picture pixels.
        /// </param>
        /// <param name="height">
        /// Height, picture pixels.
        /// </param>
        public void ZoomTo(double x, double y, double width, double height)
        {
            _zoomTarget = new Rect(x, y, Math.Max(1, width), Math.Max(1, height));
            if (ZoomToTarget())
                InvalidateVisual();
        }

        // makes the zoom asked for by ZoomTo; false while there is no picture or no size yet
        private bool ZoomToTarget()
        {
            if (_zoomTarget == null || _bitmap == null || Bounds.Width <= 0 || Bounds.Height <= 0)
                return false;
            Rect r = _zoomTarget.Value;
            _zoomTarget = null;
            // the box in units; a quarter turn swaps its sides on screen, so the larger side is
            // used both ways
            double side = Math.Max(r.Width, r.Height) / _pxPerUnit;
            _zoom = Math.Clamp(Math.Min(Bounds.Width, Bounds.Height) / (3 * side), MinZoom, MaxZoom);
            _offset = default;
            Point c = ToScreen(new GridPoint(r.X + (r.Width / 2), r.Y + (r.Height / 2)));
            _offset = new Vector((Bounds.Width / 2) - c.X, (Bounds.Height / 2) - c.Y);
            _fitted = true;
            _shown = r;
            _shownFor = Bounds.Size;
            return true;
        }

        /// <inheritdoc/>
        protected override void OnSizeChanged(SizeChangedEventArgs e)
        {
            base.OnSizeChanged(e);
            // a zoom asked for before the control had a size is made now; a box shown by ZoomTo stays in the
            // middle when the control is made smaller or larger (a panel opening beside it right after the pick)
            if (_zoomTarget == null && _shown != null && e.NewSize != _shownFor)
                _zoomTarget = _shown;
            if (ZoomToTarget())
                InvalidateVisual();
        }

        /// <inheritdoc/>
        public override void Render(DrawingContext context)
        {
            IBrush paper = Brush("UiPanelBrush");
            context.FillRectangle(paper, new Rect(Bounds.Size));
            if (_bitmap == null)
            {
                FormattedText t = new(EmptyText, System.Globalization.CultureInfo.CurrentCulture, FlowDirection.LeftToRight,
                    Typeface.Default, 13, Brush("UiTextSecondaryBrush"));
                context.DrawText(t, new Point(Math.Max(8, (Bounds.Width - t.Width) / 2), Math.Max(8, (Bounds.Height - t.Height) / 2)));
                return;
            }
            if (!ZoomToTarget() && !_fitted)
                FitValues();
            Size s = _bitmap.Size;
            using (context.PushClip(new Rect(Bounds.Size)))
            {
                // turn (in picture units), then zoom and place
                Matrix turn = _turns switch
                {
                    1 => new Matrix(0, 1, -1, 0, s.Height, 0),
                    2 => new Matrix(-1, 0, 0, -1, s.Width, s.Height),
                    3 => new Matrix(0, -1, 1, 0, 0, s.Width),
                    _ => Matrix.Identity,
                };
                Matrix place = turn * Matrix.CreateScale(_zoom, _zoom) * Matrix.CreateTranslation(_offset.X, _offset.Y);
                using (context.PushTransform(place))
                    context.DrawImage(_bitmap, new Rect(s), new Rect(s));
                DrawOverlay(context);
            }
        }

        // the chip boxes (see-through, theme coloured, named) and the board outline; a box
        // from the grid is dashed, a box set by hand is solid
        private void DrawOverlay(DrawingContext context)
        {
            IBrush accent = Brush("UiAccentBrush");
            IBrush pick = Brush("UiSelectedBrush");
            Color ac = (accent is ISolidColorBrush sa ? sa.Color : Colors.Magenta);
            Color pc = (pick is ISolidColorBrush sp ? sp.Color : Colors.Magenta);
            IBrush paper = Brush("UiWindowBrush");
            IBrush ink = Brush("UiTextBrush");
            for (int i = 0; Boxes != null && i < Boxes.Count; i++)
            {
                PcbBox b = Boxes[i];
                bool hot = b.Ref == HotRef, picked = b.Ref == PickedRef;
                if (!ShowBoxes && !hot && !picked)
                    continue;
                Color c = picked ? pc : ac;
                StreamGeometry g = new();
                using (StreamGeometryContext gc = g.Open())
                {
                    gc.BeginFigure(ToScreen(b.Corners[0]), true);
                    for (int k = 1; k < b.Corners.Length; k++)
                        gc.LineTo(ToScreen(b.Corners[k]));
                    gc.EndFigure(true);
                }
                byte alpha = (byte)(hot || picked ? 0x70 : 0x38);
                Pen edge = new(new SolidColorBrush(c), hot || picked ? 2.5 : 1.5, b.ByHand ? null : new DashStyle(new double[] { 4, 2 }, 0));
                context.DrawGeometry(new SolidColorBrush(Color.FromArgb(alpha, c.R, c.G, c.B)), edge, g);
                // the position name on a small paper tag at the box's top left
                FormattedText t = new(b.Ref, System.Globalization.CultureInfo.InvariantCulture, FlowDirection.LeftToRight, Typeface.Default, 12, ink);
                Point at = TopLeftOnScreen(b.Corners);
                Rect tag = new(at.X + 2, at.Y + 2, t.Width + 6, t.Height + 2);
                context.FillRectangle(paper, tag, 3);
                context.DrawText(t, new Point(tag.X + 3, tag.Y + 1));
            }
            if (ShowGrid)
                DrawGrid(context, ac, paper, ink);
            if (ShowBoxes)
                DrawFinds(context, paper, ink, pc);
            if (ShowFingers)
                DrawFingers(context, ac, pc, paper, ink);
            if (ShowOutline && Outline != null && Outline.Count == 4)
            {
                Pen line = new(pick, 2, new DashStyle(new double[] { 6, 3 }, 0));
                for (int i = 0; i < 4; i++)
                    context.DrawLine(line, ToScreen(Outline[i]), ToScreen(Outline[(i + 1) % 4]));
                for (int i = 0; i < 4; i++)
                {
                    Point p = ToScreen(Outline[i]);
                    context.DrawRectangle(paper, new Pen(pick, 2), new Rect(p.X - (HandleSize / 2), p.Y - (HandleSize / 2), HandleSize, HandleSize));
                }
            }
        }

        // the analyser's finds: an accepted one is drawn by its symbol box instead (Boxes), so
        // only the open ones come here
        private void DrawFinds(DrawingContext context, IBrush paper, IBrush ink, Color pickColour)
        {
            if (Finds == null)
                return;
            Color sure = ThemeBrushes.GetColor(this, "UiSuccessBrush");
            Color unsure = ThemeBrushes.GetColor(this, "UiWarningBrush");
            // the picked one is drawn last, on top, so nothing covers it
            int picked = -1;
            for (int i = 0; i < Finds.Count; i++)
            {
                if (Finds[i].Picked)
                    picked = i;
            }
            for (int k = 0; k <= Finds.Count; k++)
            {
                int i = k < Finds.Count ? k : picked;
                if (i < 0 || (k < Finds.Count && i == picked))
                    continue;
                FindMark f = Finds[i];
                Color c = f.Picked ? pickColour : f.Sure ? sure : unsure;
                // the find's corners on screen: on a turned photo the picture's top left is no longer
                // the screen's top left, so the rectangle is made from the smaller and larger values.
                // Before this a turned photo gave a negative width, and the tag (drawn only when the
                // width is at least 14) vanished at 90 and 180 degrees (Ronny, 2026-12-09)
                Rect r = FindOnScreen(f);
                if (f.Picked)
                {
                    // a wide paper halo under a thick pick-coloured frame: stands out on any photo;
                    // while the box is being fixed the frame is dashed, so it looks unlike a
                    // plain pick (Ronny, 2026-12-11: "the frame should change so we can see its
                    // active")
                    Rect around = r.Inflate(4);
                    context.DrawRectangle(null, new Pen(paper, 7), around);
                    context.DrawRectangle(null, new Pen(new SolidColorBrush(c), 4, f.Editing ? new DashStyle(new double[] { 2, 1.5 }, 0) : null), around);
                }
                Pen edge = new(new SolidColorBrush(c), f.Picked ? 2.5 : 1.5, f.Sure || f.Picked ? null : new DashStyle(new double[] { 3, 2 }, 0));
                context.DrawRectangle(new SolidColorBrush(Color.FromArgb((byte)(f.Picked ? 0x50 : 0x20), c.R, c.G, c.B)), edge, r);
                if (f.Editing)
                {
                    // a handle at each corner, the places a drag sizes the box from (the same
                    // paper square with a pick-coloured edge as the board outline's corners)
                    Pen handleEdge = new(new SolidColorBrush(c), 2);
                    Point[] corners = { r.TopLeft, r.TopRight, r.BottomRight, r.BottomLeft };
                    for (int n = 0; n < corners.Length; n++)
                        context.DrawRectangle(paper, handleEdge, new Rect(corners[n].X - (HandleSize / 2), corners[n].Y - (HandleSize / 2), HandleSize, HandleSize));
                }
                if (f.Label.Length == 0 || r.Width < 14)
                    continue;
                FormattedText t = new(f.Label, System.Globalization.CultureInfo.InvariantCulture, FlowDirection.LeftToRight, Typeface.Default, 11, ink);
                Rect tag = new(r.X, r.Y - t.Height - 2, t.Width + 6, t.Height + 2);
                context.FillRectangle(paper, tag, 3);
                context.DrawRectangle(null, new Pen(new SolidColorBrush(c), 1), tag, 3);
                context.DrawText(t, new Point(tag.X + 3, tag.Y + 1));
            }
        }

        /// <summary>
        /// Gives the screen rectangle of a find at the photo's present turn and zoom.
        /// </summary>
        /// <param name="f">
        /// The find, in picture pixels.
        /// </param>
        /// <returns>
        /// The rectangle on the control, never of negative size.
        /// </returns>
        public Rect FindOnScreen(FindMark f)
            => Upright(ToScreen(new GridPoint(f.X, f.Y)), ToScreen(new GridPoint(f.X + f.Width, f.Y + f.Height)));

        // the rectangle with two opposite corners, whichever way round they come
        private static Rect Upright(Point a, Point b)
            => new(Math.Min(a.X, b.X), Math.Min(a.Y, b.Y), Math.Abs(b.X - a.X), Math.Abs(b.Y - a.Y));

        // the board grid: thin lines between the columns and rows, the column numbers above and
        // below the board and the row letters left and right of it, each on a paper tag
        private void DrawGrid(DrawingContext context, Color accent, IBrush paper, IBrush ink)
        {
            Pen line = new(new SolidColorBrush(Color.FromArgb(0xB0, accent.R, accent.G, accent.B)), 1.2, new DashStyle(new double[] { 5, 3 }, 0));
            for (int i = 0; GridLines != null && i < GridLines.Count; i++)
                context.DrawLine(line, ToScreen(GridLines[i].From), ToScreen(GridLines[i].To));
            // the row lines: 2 px and solid (a UX review, 2026-12-11: dashed 1 px rows were hard
            // to follow across the board and to grab)
            Pen rowLine = new(new SolidColorBrush(accent), 2);
            for (int i = 0; GridRowLines != null && i < GridRowLines.Count; i++)
                context.DrawLine(rowLine, ToScreen(GridRowLines[i].From), ToScreen(GridRowLines[i].To));
            Pen frame = new(new SolidColorBrush(accent), 1.5);
            // the column spacing on screen decides the text size: two digits and the tag's edges
            // fit in one column: 15, 13 or 11 (the UI guide's sizes, section 10); when the columns
            // are too close even for 11, only every second column number is written
            double pitch = Math.Abs(GridPitch > 0 ? ToScreen(new GridPoint(GridPitch, 0)).X - ToScreen(new GridPoint(0, 0)).X : 30);
            double size = pitch >= 26 ? 15 : pitch >= 23 ? 13 : 11;
            bool everyOther = pitch < 20;
            Typeface bold = new(Typeface.Default.FontFamily, FontStyle.Normal, FontWeight.Bold);
            for (int i = 0; GridLabels != null && i < GridLabels.Count; i++)
            {
                if (everyOther && int.TryParse(GridLabels[i].Text, out int column) && column % 2 == 0)
                    continue;
                FormattedText t = new(GridLabels[i].Text, System.Globalization.CultureInfo.InvariantCulture, FlowDirection.LeftToRight, bold, size, ink);
                Point p = ToScreen(GridLabels[i].At);
                // kept inside the view, like a ruler along its edges, when the board edge is out of sight
                double half = (t.Width / 2) + 4, halfH = (t.Height / 2) + 1;
                p = new Point(Math.Clamp(p.X, half, Math.Max(half, Bounds.Width - half)), Math.Clamp(p.Y, halfH, Math.Max(halfH, Bounds.Height - halfH)));
                Rect tag = new(p.X - half, p.Y - halfH, t.Width + 8, t.Height + 2);
                context.FillRectangle(paper, tag, 3);
                context.DrawRectangle(null, frame, tag, 3);
                context.DrawText(t, new Point(tag.X + 4, tag.Y + 1));
            }
        }

        // the gold fingers: each outlined (accent when the card uses the pin, muted when not,
        // the pick colour for the picked signal) with "pin signal" written down the board from
        // its inner end on a paper tag, turned a quarter so 50 fingers side by side stay readable
        private void DrawFingers(DrawingContext context, Color accent, Color pick, IBrush paper, IBrush ink)
        {
            if (Fingers == null)
                return;
            IBrush mutedInk = Brush("UiTextSecondaryBrush");
            Color muted = (mutedInk is ISolidColorBrush sm ? sm.Color : Colors.Magenta);
            for (int i = 0; i < Fingers.Count; i++)
            {
                EdgeFinger f = Fingers[i];
                bool hot = f.Pin == HotPin, picked = f.NetOwner != null && f.NetOwner == PickedNet;
                Color c = picked ? pick : f.NetOwner != null ? accent : muted;
                StreamGeometry g = new();
                using (StreamGeometryContext gc = g.Open())
                {
                    gc.BeginFigure(ToScreen(f.Corners[0]), true);
                    for (int k = 1; k < f.Corners.Length; k++)
                        gc.LineTo(ToScreen(f.Corners[k]));
                    gc.EndFigure(true);
                }
                byte alpha = (byte)(hot || picked ? 0x80 : 0x30);
                context.DrawGeometry(new SolidColorBrush(Color.FromArgb(alpha, c.R, c.G, c.B)), new Pen(new SolidColorBrush(c), hot || picked ? 2.5 : 1.2), g);
                // the label starts at the middle of the finger's inner end (board corners 2 and 3)
                // and runs along the finger's direction, away from the board edge
                Point tip = ToScreen(Mid(f.Corners[0], f.Corners[1]));
                Point inner = ToScreen(Mid(f.Corners[2], f.Corners[3]));
                double angle = Math.Atan2(inner.Y - tip.Y, inner.X - tip.X);
                double size = Math.Clamp(Distance(ToScreen(f.Corners[0]), ToScreen(f.Corners[1])) * 1.6, 7, 13);
                FormattedText t = new(f.Pin.ToString(System.Globalization.CultureInfo.InvariantCulture) + " " + f.Signal,
                    System.Globalization.CultureInfo.InvariantCulture, FlowDirection.LeftToRight, Typeface.Default, size,
                    f.NetOwner != null || hot ? ink : mutedInk);
                Matrix turn = Matrix.CreateTranslation(0, -t.Height / 2) * Matrix.CreateRotation(angle) * Matrix.CreateTranslation(inner.X, inner.Y);
                using (context.PushTransform(turn))
                {
                    Rect tag = new(2, -1, t.Width + 4, t.Height + 2);
                    context.FillRectangle(paper, tag, 2);
                    context.DrawRectangle(null, new Pen(new SolidColorBrush(c), hot || picked ? 1.5 : 0.8), tag, 2);
                    context.DrawText(t, new Point(4, 0));
                }
            }
        }

        private static GridPoint Mid(GridPoint a, GridPoint b) => new((a.X + b.X) / 2, (a.Y + b.Y) / 2);

        private static double Distance(Point a, Point b) => Math.Sqrt(((a.X - b.X) * (a.X - b.X)) + ((a.Y - b.Y) * (a.Y - b.Y)));

        // the corner nearest the top left of the screen; measured on screen, so a turned
        // picture still gets its tag at the top left
        private Point TopLeftOnScreen(GridPoint[] c)
        {
            Point best = ToScreen(c[0]);
            for (int i = 1; i < c.Length; i++)
            {
                Point p = ToScreen(c[i]);
                if (p.X + p.Y < best.X + best.Y)
                    best = p;
            }
            return best;
        }

        /// <inheritdoc/>
        protected override void OnPointerWheelChanged(PointerWheelEventArgs e)
        {
            base.OnPointerWheelChanged(e);
            ZoomAt(e.GetPosition(this), e.Delta.Y > 0 ? 1.2 : 1 / 1.2);
            e.Handled = true;
        }

        /// <inheritdoc/>
        protected override void OnPointerPressed(PointerPressedEventArgs e)
        {
            base.OnPointerPressed(e);
            // a click on the photo takes the keyboard, so the arrow keys turn the board and do not
            // go to the dropdown last used (Ronny, 2026-12-09)
            Focus();
            _dragFrom = e.GetPosition(this);
            _pressAt = _dragFrom.Value;
            _moved = false;
            // an edit (a box or a board corner) takes the drag; otherwise it moves the view
            _editing = _bitmap != null && EditStart != null && EditStart(ToPicture(_pressAt), (e.KeyModifiers & KeyModifiers.Shift) != 0);
            e.Pointer.Capture(this);
        }

        /// <inheritdoc/>
        protected override void OnPointerMoved(PointerEventArgs e)
        {
            base.OnPointerMoved(e);
            Point now = e.GetPosition(this);
            if (_dragFrom is not Point from)
            {
                if (_bitmap != null)
                    PictureMoved?.Invoke(ToPicture(now));
                return;
            }
            if (Math.Abs(now.X - _pressAt.X) + Math.Abs(now.Y - _pressAt.Y) > 4)
                _moved = true;
            if (_editing)
            {
                EditMove?.Invoke(ToPicture(now));
                InvalidateVisual();
                return;
            }
            _offset += now - from;
            _dragFrom = now;
            _shown = null;
            InvalidateVisual();
        }

        /// <inheritdoc/>
        protected override void OnPointerReleased(PointerReleasedEventArgs e)
        {
            base.OnPointerReleased(e);
            bool click = !_moved && _dragFrom != null && _bitmap != null;
            if (_editing)
                EditEnd?.Invoke();
            _editing = false;
            _dragFrom = null;
            e.Pointer.Capture(null);
            if (click)
                PictureClicked?.Invoke(ToPicture(e.GetPosition(this)));
        }

        // a theme brush, looked up each time so a theme change shows at once
        private IBrush Brush(string key) => ThemeBrushes.Get(this, key);
    }
}

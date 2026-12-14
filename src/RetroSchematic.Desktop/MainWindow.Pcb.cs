//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Media.Imaging;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The chip grid on the PCB photos (docs/FORMAT.md, "pcb"): the board type's columns and
    /// the sheet's rows give each chip a cell, a hand-set box wins over the cell, and the board's
    /// four corners in the photo (saved, else found, else the whole picture) place it all on the
    /// photo; the solder side is mirrored. Hovering names the chip, a click picks it as on the
    /// drawing, and in edit mode the boxes and corners are dragged.
    /// </summary>
    public partial class MainWindow
    {
        // the board type and why there is none
        private BoardTemplate? _pcbTemplate;
        private string _pcbProblem = "";
        private bool _pcbWired;

        // per side: the boxes, the corners used and where they came from
        private List<PcbBox> _frontBoxes = new(), _backBoxes = new();

        // per side: the gold fingers of the backplane edge, and the connector's pin facts
        private List<EdgeFinger> _frontFingers = new(), _backFingers = new();
        private ConnectorInfo? _fingerPins;
        private GridPoint[]? _frontCorners, _backCorners;

        // per side: the shown photo's measured scale (photos[].scale), or null (B39)
        private PhotoScale? _frontScale, _backScale;
        private string _frontCornersFrom = "", _backCornersFrom = "";

        // corners found in a photo, by file, so they are looked for once
        private readonly Dictionary<string, GridPoint[]?> _foundCorners = new(StringComparer.Ordinal);

        // the trained photo finder, loaded once
        private static PhotoChipNet? s_photoChipNet;

        // the chip bodies found per photo file (ChipFinder)
        private readonly Dictionary<string, List<(int X, int Y, int Width, int Height)>> _foundChips = new(StringComparer.Ordinal);

        // the chip picked on the component photo for the photo check, -1 for none
        private int _photoChipPicked = -1;

        // true while the photo check list is filled, so its selection change is not a pick
        private bool _fillingPhotoCheck;

        // the type the chip section under Details shows
        private string _photoChipPinsType = "";

        // the type the chip section names (the 74 number, when the catalogue holds it under another)
        private string _photoChipPinsShown = "";

        // the photo check panel's width, kept while it is hidden
        // a share of the room, not a fixed 560 px: at 1400 px wide the fixed panel left the photo
        // about 215 px (a UX review of the test pictures, 2026-12-11); the photo gets 1 part, the
        // panel 0.7, and the drag edge still moves it
        private GridLength _photoCheckWidth = new(0.7, GridUnitType.Star);

        // a drag in edit mode: "move", "size", "turn" a box, or "corner" of the outline
        private string _dragMode = "";
        private BoardSide _dragSide;
        private GridPoint _dragFrom;
        private Model.ChipBox? _dragOriginal, _dragBox;
        private int _dragCorner = -1;
        private GridPoint[]? _dragCorners;
        private double _fingerShift;

        /// <summary>
        /// True when the chip boxes are drawn on the PCB photos.
        /// </summary>
        public bool ShowChipBoxes => TbChipBoxes.IsChecked == true;

        /// <summary>
        /// Why the photos have no chip grid ("" when they have one).
        /// </summary>
        public string PcbProblem => _pcbProblem;

        /// <summary>
        /// The chip boxes of the photo shown on a side, in its pixels.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The boxes.
        /// </returns>
        public IReadOnlyList<PcbBox> ChipBoxes(BoardSide side) => side == BoardSide.Component ? _frontBoxes : _backBoxes;

        /// <summary>
        /// The board's corners used on a side's photo, or null.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// Top left, top right, bottom right, bottom left in pixels.
        /// </returns>
        public GridPoint[]? BoardCorners(BoardSide side) => side == BoardSide.Component ? _frontCorners : _backCorners;

        /// <summary>
        /// Where a side's corners came from: "saved" (set by hand), "found" (the board was found
        /// in the photo) or "whole picture".
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The words.
        /// </returns>
        public string CornersFrom(BoardSide side) => side == BoardSide.Component ? _frontCornersFrom : _backCornersFrom;

        /// <summary>
        /// True when the gold fingers are labelled on the PCB photos.
        /// </summary>
        public bool ShowEdgeFingers => TbEdgeFingers.IsChecked == true;

        /// <summary>
        /// The gold fingers of the photo shown on a side, in its pixels.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The fingers, finger 0 (leftmost on the component side) first.
        /// </returns>
        public IReadOnlyList<EdgeFinger> EdgeFingers(BoardSide side) => side == BoardSide.Component ? _frontFingers : _backFingers;

        /// <summary>
        /// Turns the gold-finger labels on or off.
        /// </summary>
        /// <param name="on">
        /// True to draw them.
        /// </param>
        public void SetEdgeFingers(bool on)
        {
            TbEdgeFingers.IsChecked = on;
            EdgeFingersItem.IsChecked = on;
            FrontView.ShowFingers = on;
            BackView.ShowFingers = on;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            int rowPins = _session == null ? 0 : ConnectorPins.CountRowPins(_session.Editor.Root);
            if (on && _pcbTemplate?.EdgeFingers == null)
                StatusText.Text = "The board type has no gold-finger layout (edgeFingers in catalog/boards).";
            // an ND-100 card's plugs have rows (P.C.a17); where the plugs and their rows sit on the
            // board edge is not known yet (catalog/boards/nd100-card.json), so they are not drawn
            if (on && rowPins > 0)
                StatusText.Text += " " + rowPins + " plug row pins (such as P.C.a17) are not shown: where an ND-100 card's plugs and rows sit on its edge is not known yet.";
        }

        /// <summary>
        /// Turns the chip boxes on or off.
        /// </summary>
        /// <param name="on">
        /// True to draw them.
        /// </param>
        public void SetChipBoxes(bool on)
        {
            TbChipBoxes.IsChecked = on;
            ChipBoxesItem.IsChecked = on;
            FrontView.ShowBoxes = on;
            BackView.ShowBoxes = on;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            // the button draws two kinds of box: the chips found on the photo, and the grid cell of
            // every chip read from the drawing; say when the second kind has nothing to draw
            if (on && _session != null && _session.Editor.Root.Parts.Count == 0)
                StatusText.Text = "Chips: showing the chips found on the photo. No chips are read from the drawing yet, so there are no drawing boxes to show.";
        }

        /// <summary>
        /// What is under a photo point: the chip's label, which is also shown as the view's tip
        /// and in the status line; null when no chip is there.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        /// <returns>
        /// "13D  7442  register decoder", or null.
        /// </returns>
        public string? HoverPcb(BoardSide side, GridPoint p)
        {
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            // a finger wins over a chip box when the fingers are shown
            EdgeFinger? f = ShowEdgeFingers ? EdgeFingerMap.At(side == BoardSide.Component ? _frontFingers : _backFingers, p) : null;
            int hotPin = f?.Pin ?? -1;
            if (view.HotPin != hotPin)
            {
                view.HotPin = hotPin;
                if (f != null)
                {
                    view.HotRef = null;
                    ToolTip.SetTip(view, f.Label);
                    StatusText.Text = f.Label;
                }
                view.InvalidateVisual();
            }
            if (f != null)
                return f.Label;
            PcbBox? b = PcbOverlay.At(side == BoardSide.Component ? _frontBoxes : _backBoxes, p);
            if (view.HotRef != b?.Ref)
            {
                view.HotRef = b?.Ref;
                ToolTip.SetTip(view, b?.Label);
                if (b != null)
                    StatusText.Text = b.Label;
                view.InvalidateVisual();
            }
            return b?.Label;
        }

        /// <summary>
        /// A click on a photo: picks the chip there as a click on the drawing does (Details,
        /// trace, Back and Forward), or a switch block as the parts list does.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        /// <returns>
        /// The reference picked, or null.
        /// </returns>
        public string? ClickPcb(BoardSide side, GridPoint p)
        {
            // a chip stored on the component photo is checked here first (the photo check)
            if (side == BoardSide.Component && PickPhotoChipAt(p))
                return PhotoChipText.Text;
            EdgeFinger? f = ShowEdgeFingers && _session != null ? EdgeFingerMap.At(side == BoardSide.Component ? _frontFingers : _backFingers, p) : null;
            if (f != null)
                return ClickFinger(f);
            PcbBox? b = PcbOverlay.At(side == BoardSide.Component ? _frontBoxes : _backBoxes, p);
            if (b == null || _session == null)
                return null;
            if (b.Owner.StartsWith(SwitchOwner, StringComparison.Ordinal))
            {
                PickSwitch(b.Ref);
            }
            else
            {
                _pickedSwitch = "";
                // the chip is picked in the block that holds it (on the whole-card plane as
                // part:BLOCK/14D; on a block's drawing the block is opened when needed)
                string level = string.Join("/", _session.Editor.LevelPath);
                _session.PickChip(b.Owner);
                // a chip inside another block opened that block, as a Bus use pick does
                if (level != string.Join("/", _session.Editor.LevelPath))
                    ShowEditState();
            }
            FrontView.PickedRef = b.Ref;
            BackView.PickedRef = b.Ref;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            return b.Ref;
        }

        // a click on a finger picks the card's signal on that pin, as a pick in the signal list
        // does (trace, Details, Back and Forward); a pin the card does not use only says so
        private string? ClickFinger(EdgeFinger f)
        {
            if (f.NetOwner == null)
            {
                StatusText.Text = f.Label;
                return null;
            }
            _pickedSwitch = "";
            PickFromList(f.NetOwner);
            FrontView.PickedNet = f.NetOwner;
            BackView.PickedNet = f.NetOwner;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            return f.NetOwner;
        }

        private void OnToggleEdgeFingers(object? sender, RoutedEventArgs e) => SetEdgeFingers(TbEdgeFingers.IsChecked == true);

        private void OnEdgeFingersItem(object? sender, RoutedEventArgs e)
        {
            if (_session != null)
                SetEdgeFingers(TbEdgeFingers.IsChecked != true);
        }

        private void OnToggleChipBoxes(object? sender, RoutedEventArgs e) => SetChipBoxes(TbChipBoxes.IsChecked == true);

        // the View menu items do the same as the toolbar buttons (the toolbar can be cut off
        // in a narrow window)
        private void OnChipBoxesItem(object? sender, RoutedEventArgs e)
        {
            if (_session != null)
                SetChipBoxes(TbChipBoxes.IsChecked != true);
        }

        private void OnBoardCornersItem(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            TbBoardCorners.IsChecked = TbBoardCorners.IsChecked != true;
            OnToggleBoardCorners(sender, e);
        }

        private void OnToggleBoardCorners(object? sender, RoutedEventArgs e)
        {
            BoardCornersItem.IsChecked = TbBoardCorners.IsChecked == true;
            FrontView.ShowOutline = TbBoardCorners.IsChecked == true;
            BackView.ShowOutline = TbBoardCorners.IsChecked == true;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            if (TbBoardCorners.IsChecked == true)
                StatusText.Text = "Board outline: " + _frontCornersFrom + " on the front, " + _backCornersFrom + " on the back." + (_session?.Editor.ReadOnly == false ? " Drag a corner to move it." : "");
        }

        /// <summary>
        /// Enables the photo-mark buttons and menu items (Chips, Corners, Fingers) only on the
        /// PCB photo views, the only views they draw on.
        /// </summary>
        public void UpdatePhotoMarkButtons()
        {
            bool photo = _session != null && (_view == ViewFront || _view == ViewBack);
            TbChipBoxes.IsEnabled = photo;
            TbBoardCorners.IsEnabled = photo;
            TbEdgeFingers.IsEnabled = photo;
            TbBoardGrid.IsEnabled = photo;
            ChipBoxesItem.IsEnabled = photo;
            BoardCornersItem.IsEnabled = photo;
            EdgeFingersItem.IsEnabled = photo;
        }

        // the board grid on a photo: a line between every two columns and every two rows (where
        // two rows overlap, the middle of the overlap), the column numbers above and below the
        // board and the row letters left and right of it; rows only when the sheet knows them
        private void BuildGrid(ImageView view, Netlist n, GridPoint[]? corners, bool solder, PhotoScale? scale)
        {
            List<(GridPoint From, GridPoint To)> lines = new();
            List<(GridPoint At, string Text)> labels = new();
            view.GridLines = lines;
            view.GridLabels = labels;
            List<(GridPoint From, GridPoint To)> rowLineList = new();
            view.GridRowLines = rowLineList;
            GridColumns? cols = _pcbTemplate?.ColumnsFor(n.Pcb?.Generation);
            if (corners == null || cols == null || _pcbTemplate == null)
                return;
            BoardSize size = _pcbTemplate.Size;
            double w = size.WidthMm, h = size.HeightMm, out1 = 4;
            GridPoint P(double x, double y) => PcbGrid.ToPhoto(corners, size, solder, scale, new GridPoint(x, y));
            GridPoint c0 = P(cols.CentreMm(cols.First, w), h / 2), c1 = P(cols.CentreMm(cols.First + 1, w), h / 2);
            view.GridPitch = Math.Sqrt(((c1.X - c0.X) * (c1.X - c0.X)) + ((c1.Y - c0.Y) * (c1.Y - c0.Y)));
            for (int c = cols.First; c <= cols.Last; c++)
            {
                double x = cols.CentreMm(c, w);
                double edge = x + (cols.PitchMm / 2 * (string.Equals(cols.CountFrom, "right", StringComparison.Ordinal) ? -1 : 1));
                if (c < cols.Last)
                    lines.Add((P(edge, 0), P(edge, h)));
                string t = c.ToString(System.Globalization.CultureInfo.InvariantCulture);
                labels.Add((P(x, -out1), t));
                labels.Add((P(x, h + out1), t));
            }
            // the rows: the card's own, or starting lines marked "A?" until a person drags them
            // into place (MainWindow.BoardRows.cs); a line at the top and bottom of the rows too,
            // so each one can be dragged
            List<GridRow> rows = GridRows;
            string mark = RowsStored || _dragRows != null ? "" : "?";
            for (int r = 0; r < rows.Count; r++)
            {
                double mid = (rows[r].FromMm + rows[r].ToMm) / 2;
                labels.Add((P(-out1, mid), rows[r].Name + mark));
                labels.Add((P(w + out1, mid), rows[r].Name + mark));
            }
            double[] rowLines = RowLines(rows);
            for (int r = 0; rows.Count > 0 && r < rowLines.Length; r++)
                rowLineList.Add((P(0, rowLines[r]), P(w, rowLines[r])));
        }

        private void OnToggleBoardGrid(object? sender, RoutedEventArgs e) => SetBoardGrid(TbBoardGrid.IsChecked == true);

        /// <summary>
        /// Turns the board grid on the PCB photos on or off: lines between the columns and rows,
        /// column numbers above and below, row letters left and right.
        /// </summary>
        /// <param name="on">
        /// True to draw it.
        /// </param>
        public void SetBoardGrid(bool on)
        {
            TbBoardGrid.IsChecked = on;
            FrontView.ShowGrid = on;
            BackView.ShowGrid = on;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
            UpdateAcceptRows();
            if (on && !RowsStored)
            {
                _ = GridRows;
                StatusText.Text = "Grid: this card has no board rows yet. The lines marked A?, B? are " + RowsShownFrom + ". In edit mode press Use rows to save them, or drag a row line into the gap between two chip rows; the first drag saves them all.";
            }
        }

        // Use rows: only while the grid is on, the card has no rows stored and edit mode is on
        private void UpdateAcceptRows()
            => TbAcceptRows.IsVisible = TbBoardGrid.IsChecked == true && !RowsStored && _session != null && !_session.Editor.ReadOnly && _pcbTemplate != null;

        private void OnAcceptRows(object? sender, RoutedEventArgs e)
        {
            try
            {
                AcceptRows();
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            UpdateAcceptRows();
        }

        // builds the grid boxes again for both photos shown
        private void RefreshPcb()
        {
            // the board grid may have changed (rows, corners, another card): cut the review photo piece again
            _reviewPhotoShown = "";
            UpdateAcceptRows();
            WirePcbViews();
            UpdatePhotoMarkButtons();
            _frontFingers = new List<EdgeFinger>();
            _backFingers = new List<EdgeFinger>();
            _frontBoxes = new List<PcbBox>();
            _backBoxes = new List<PcbBox>();
            _frontCorners = _backCorners = null;
            if (_session == null)
                return;
            Netlist n = _session.Editor.Root;
            _pcbTemplate = null;
            _pcbProblem = "";
            string? id = n.Pcb?.Template ?? (n.Board?.NdSystem == "NORD-10" ? "nord10-card" : n.Board?.NdSystem == "ND-100" ? "nd100-card" : null);
            try
            {
                string? catalog = ChipCatalog.Find(_session.SheetPath ?? AppContext.BaseDirectory) ?? ChipCatalog.Find(AppContext.BaseDirectory);
                _pcbTemplate = BoardTemplate.Find(catalog, id);
                string? conn = _pcbTemplate?.EdgeFingers?.Connector;
                _fingerPins = conn == null ? null : ConnectorCatalog.Load(catalog, n.Sheet.Bus ?? MachineBus.Unknown).Get(conn);
            }
            catch (Exception ex) when (ex is NetlistException || ex is System.IO.IOException)
            {
                _pcbProblem = ex.Message;
            }
            if (_pcbTemplate == null && _pcbProblem.Length == 0)
                _pcbProblem = id == null ? "The sheet names no board type (pcb.template, or the board's ND machine)." : "There is no board type file catalog/boards/" + id + ".json.";
            else if (_pcbTemplate != null && _pcbTemplate.ColumnsFor(n.Pcb?.Generation) == null)
                _pcbProblem = n.Pcb?.Generation == null && _pcbTemplate.Generations != null
                    ? "The board type " + _pcbTemplate.Id + " has several grids: the sheet names none (pcb.generation)."
                    : "The board type " + _pcbTemplate.Id + " has no columns" + (n.Pcb?.Generation == null ? "" : " for generation " + n.Pcb.Generation) + " (open).";
            Side(BoardSide.Component);
            Side(BoardSide.Solder);
            // the photo piece under Chip info follows the new corners and rows at once
            if (_reviewPicked >= 1 && _reviewPicked <= (n.ReviewBoxes?.Count ?? 0))
                ShowReviewPhoto(n.ReviewBoxes![_reviewPicked - 1]);
            // a pick on the whole-card plane carries its block; the photo knows only the position
            string picked = _session.Selected.StartsWith("part:", StringComparison.Ordinal) ? _session.PartRefOf(_session.Selected) : _pickedSwitch.Length > 0 ? _pickedSwitch : "";
            FrontView.PickedRef = picked;
            BackView.PickedRef = picked;
            string pickedNet = _session.Selected.StartsWith("net:", StringComparison.Ordinal) ? _session.Selected : "";
            FrontView.PickedNet = pickedNet;
            BackView.PickedNet = pickedNet;
            FrontView.InvalidateVisual();
            BackView.InvalidateVisual();
        }

        // one side: corners (saved, found, whole picture) and boxes
        private void Side(BoardSide side)
        {
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            Netlist n = _session!.Editor.Root;
            List<int> mine = PhotosOf(n, side);
            BoardPhoto? photo = mine.Count == 0 ? null : n.Photos![mine[Math.Clamp(PhotoShown(side), 0, mine.Count - 1)]];
            GridPoint[]? corners = null;
            string from = "";
            if (photo != null && view.Bitmap != null)
            {
                if (photo.Corners != null && photo.Corners.Count == 4)
                {
                    corners = new GridPoint[4];
                    for (int i = 0; i < 4; i++)
                        corners[i] = new GridPoint(photo.Corners[i].X, photo.Corners[i].Y);
                    from = "saved";
                }
                else if (_pcbTemplate != null && Found(photo.File, view.Bitmap, _pcbTemplate.Size) is GridPoint[] found)
                {
                    corners = found;
                    from = "found";
                }
                else
                {
                    PixelSize s = view.Bitmap.PixelSize;
                    corners = new[] { new GridPoint(0, 0), new GridPoint(s.Width, 0), new GridPoint(s.Width, s.Height), new GridPoint(0, s.Height) };
                    from = "whole picture";
                }
            }
            // the photo's own two scales place the grid only from saved corners: found corners
            // or the whole picture are not the board's measured outline
            PhotoScale? scale = from == "saved" ? photo!.Scale : null;
            List<PcbBox> boxes = corners != null && _pcbTemplate?.ColumnsFor(n.Pcb?.Generation) != null
                ? PcbOverlay.Build(n, _pcbTemplate, corners, side == BoardSide.Solder, scale)
                : new List<PcbBox>();
            List<EdgeFinger> fingers = corners != null && _pcbTemplate?.EdgeFingers != null
                ? EdgeFingerMap.Build(_pcbTemplate.EdgeFingers, n.Pcb?.Fingers, _pcbTemplate.Size, corners, side, PinNames(n), _fingerPins?.PinMap, scale)
                : new List<EdgeFinger>();
            view.Fingers = fingers;
            if (side == BoardSide.Component)
                _frontFingers = fingers;
            else
                _backFingers = fingers;
            view.Boxes = boxes;
            view.Outline = corners;
            BuildGrid(view, n, corners, side == BoardSide.Solder, scale);
            // the chip bodies found on a component-side photo, labelled with their positions
            view.Finds = side == BoardSide.Component && photo != null && view.Bitmap != null && corners != null
                ? ChipMarks(photo.File, view.Bitmap, corners, scale, "") : null;
            if (side == BoardSide.Component)
            {
                _frontBoxes = boxes;
                _frontCorners = corners;
                _frontCornersFrom = from;
                _frontScale = scale;
            }
            else
            {
                _backBoxes = boxes;
                _backCorners = corners;
                _backCornersFrom = from;
                _backScale = scale;
            }
        }

        // the card's signal on each backplane pin (P.n or P.x.n): pin to its name and owner
        private Dictionary<int, (string Name, string Owner)> PinNames(Netlist n)
        {
            Dictionary<int, (string, string)> names = new();
            for (int i = 0; i < n.Nets.Count; i++)
            {
                List<PinReference> pins = n.Nets[i].Pins;
                for (int j = 0; j < pins.Count; j++)
                {
                    string at = pins[j].At;
                    int dot = at.LastIndexOf('.');
                    if (dot <= 0 || at[0] != 'P' || !ConnectorPins.IsConnector(at.Substring(0, dot)))
                        continue;
                    // plain numbers only: the finger model is a one-row card edge (NORD-10, 0-99),
                    // so a row pin of an ND-100 plug (P.C.a17) is not a finger and is skipped
                    if (int.TryParse(at.AsSpan(dot + 1), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out int pin))
                        names[pin] = (_session!.NameOf(n.Nets[i]), "net:" + SheetLayout.NetKey(n.Nets[i]));
                }
            }
            return names;
        }

        // the chips stored on the component photo shown, and its place in the sheet's photo list
        private (int Index, BoardPhoto? Photo) FrontPhoto()
        {
            if (_session == null)
                return (-1, null);
            Netlist n = _session.Editor.Root;
            List<int> mine = PhotosOf(n, BoardSide.Component);
            if (mine.Count == 0)
                return (-1, null);
            int i = mine[Math.Clamp(PhotoShown(BoardSide.Component), 0, mine.Count - 1)];
            return (i, n.Photos![i]);
        }

        // picks the smallest stored chip under a point of the front photo
        private bool PickPhotoChipAt(GridPoint p)
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            if (photo?.Chips == null)
                return false;
            int best = -1;
            long bestArea = long.MaxValue;
            for (int i = 0; i < photo.Chips.Count; i++)
            {
                PhotoChip c = photo.Chips[i];
                long area = (long)c.Width * c.Height;
                if (p.X >= c.X && p.X <= c.X + c.Width && p.Y >= c.Y && p.Y <= c.Y + c.Height && area < bestArea)
                {
                    best = i;
                    bestArea = area;
                }
            }
            if (best < 0)
                return false;
            PickPhotoChip(best);
            return true;
        }

        // picks one stored chip of the front photo: the bar shows it, the photo marks it
        private void PickPhotoChip(int index)
        {
            KeepPhotoChipEdits();
            (_, BoardPhoto? photo) = FrontPhoto();
            int now = photo?.Chips != null && index >= 0 && index < photo.Chips.Count ? index : -1;
            // Fix stays on for the chip being fixed, and ends when another chip is picked
            if (now != _photoChipPicked)
                _photoFixArmed = false;
            _photoChipPicked = now;
            ShowPhotoChipBar();
            RefreshPcb();
        }

        // the photo check panel on the right (same place and parts as the chip-box check on the
        // drawing): shown on the PCB front when the sheet has a component photo; it lists the
        // chips, says what is picked, and shows the picked chip in Details
        private void ShowPhotoChipBar()
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            bool on = _view == ViewFront && photo != null && !ReviewPanel.IsVisible;
            if (PhotoCheckPanel.IsVisible != on)
            {
                ColumnDefinition column = ViewArea.ColumnDefinitions[2];
                if (!on)
                    _photoCheckWidth = column.Width;
                column.MinWidth = on ? 320 : 0;
                // wider than the drawing check: the chip with its pins stands at its right
                column.Width = on ? _photoCheckWidth : new GridLength(0);
                ReviewSideBar.IsVisible = on;
                PhotoCheckPanel.IsVisible = on;
                if (!on)
                    ShowPhotoChipPins("", "");
                // checking needs the chip boxes and the grid in sight: switched on when the panel opens
                // (the buttons still turn them off)
                if (on)
                {
                    SetChipBoxes(true);
                    SetBoardGrid(true);
                }
            }
            if (!on || photo == null)
                return;
            if (PhotoCheckFilter.ItemCount == 0)
            {
                PhotoCheckFilter.ItemsSource = new[] { "all", "not checked", "accepted", "rejected", "fixed", "added" };
                PhotoCheckFilter.SelectedIndex = 0;
            }
            int all = photo.Chips?.Count ?? 0, left = 0, accepted = 0, rejected = 0;
            for (int i = 0; i < all; i++)
            {
                ReviewState st = photo.Chips![i].State;
                left += st == ReviewState.NotChecked ? 1 : 0;
                accepted += st == ReviewState.Accepted ? 1 : 0;
                rejected += st == ReviewState.Rejected ? 1 : 0;
            }
            PhotoCheckSummary.Text = all == 0
                ? "No chips stored on this photo yet: Find chips looks for them."
                : all + " chips: " + left + " not checked, " + accepted + " accepted, " + rejected + " rejected. Click a chip on the photo or in the list; A accepts, R rejects, F fixes the box, U takes it back, N goes to the next. Ctrl+S saves.";
            FillPhotoCheckList(photo);
            if (_photoChipPicked < 0 || _photoChipPicked >= all)
            {
                _photoChipPicked = -1;
                PhotoChipText.Text = all > 0 ? "No chip picked." : "";
                PhotoChipMatch.Text = "";
                PhotoChipWarning.IsVisible = false;
                PhotoChipType.Text = "";
                PhotoChipCode.Text = "";
                PhotoChipComment.Text = "";
                _photoChipShown = -1;
                ShowPhotoChipPins("", "");
                return;
            }
            PhotoChip c = photo.Chips![_photoChipPicked];
            (int at, _) = FrontPhoto();
            PhotoCheckRow row = PhotoCheck.Compare(_session!.Editor.Root, at, _session.Editor.Catalog)[_photoChipPicked];
            PhotoChipText.Text = "Chip " + (_photoChipPicked + 1) + " at " + (c.Code ?? "?") + (c.Cells != null && c.Cells != c.Code ? " (covers " + c.Cells + ")" : "") + ": " + ReviewBoxes.Word(c.State);
            PhotoChipMatch.Text = (row.Type.Length == 0 ? "Type unknown" : row.Type + (row.TypeFromPrint ? " (read off the print, not confirmed)" : " (confirmed)"))
                + (row.Title.Length > 0 ? ": " + row.Title : "") + ". Drawing: " + (row.Drawing.Length == 0 ? "no chip at these cells" : row.Drawing) + ".";
            // a photo that does not match the drawing is said plainly, in the fault colour
            PhotoChipWarning.IsVisible = row.Match == PhotoMatch.Differs;
            PhotoChipWarning.Text = row.Match == PhotoMatch.Differs ? "DIFFERS: the photo shows " + row.Type + ", the drawing has " + row.Drawing + " at this place." : "";
            PhotoChipType.Text = c.Type ?? row.Type;
            // the code ND gave the chip: the drawing's, when the drawing has a chip at these cells
            PhotoChipCode.Text = c.State != ReviewState.NotChecked || row.DrawingCode.Length == 0 ? c.Code ?? "" : row.DrawingCode;
            PhotoChipComment.Text = c.Comment ?? "";
            // what the panel was filled with, so a change typed into it is known and kept on leaving
            _photoChipShown = _photoChipPicked;
            _shownType = PhotoChipType.Text;
            _shownCode = PhotoChipCode.Text;
            _shownComment = PhotoChipComment.Text;
            ShowPhotoChipDetails(c, row);
            ShowPhotoChipPins(row.CatalogType.Length > 0 ? row.CatalogType : row.Type, row.Type);
            ShowPhotoChipMarking(c.Print);
        }

        // the list of the photo's chips, filtered; the picked one selected
        private void FillPhotoCheckList(BoardPhoto photo)
        {
            _fillingPhotoCheck = true;
            try
            {
                string filter = PhotoCheckFilter.SelectedItem as string ?? "all";
                bool hide = PhotoCheckHideAccepted.IsChecked == true;
                List<PhotoChipRow> rows = new();
                PhotoChipRow? pick = null;
                (int index, _) = FrontPhoto();
                List<PhotoCheckRow> check = PhotoCheck.Compare(_session!.Editor.Root, index, _session.Editor.Catalog);
                for (int i = 0; i < check.Count; i++)
                {
                    PhotoChip c = check[i].Chip;
                    string word = ReviewBoxes.Word(c.State).Replace('-', ' ');
                    if ((filter != "all" && word != filter) || (hide && c.State == ReviewState.Accepted))
                        continue;
                    string code = c.Code ?? "";
                    string key = code.Length > 1 && char.IsLetter(code[^1]) ? code[^1] + code.Substring(0, code.Length - 1).PadLeft(3) : code;
                    PhotoCheckRow k = check[i];
                    PhotoChipRow r = new()
                    {
                        Chip = i + 1,
                        Code = code,
                        CodeKey = key,
                        Cells = c.Cells ?? "",
                        Type = k.Type + (k.TypeFromPrint ? "?" : ""),
                        Title = k.Title,
                        Drawing = k.Drawing,
                        Match = PhotoCheck.Word(k.Match),
                        Print = c.Print ?? "",
                        State = word,
                        Comment = c.Comment ?? "",
                    };
                    rows.Add(r);
                    if (i == _photoChipPicked)
                        pick = r;
                }
                PhotoCheckList.ItemsSource = rows;
                PhotoCheckList.SelectedItem = pick;
                if (pick != null)
                    PhotoCheckList.ScrollIntoView(pick, null);
            }
            finally
            {
                _fillingPhotoCheck = false;
            }
        }

        // the picked photo chip in Details, as a picked chip on the drawing is: where it is, the
        // print read, the type, what the catalogue says the type is, and the drawn part at that code
        private void ShowPhotoChipDetails(PhotoChip c, PhotoCheckRow row)
        {
            if (_session == null)
                return;
            System.Text.StringBuilder sb = new();
            sb.Append("Position: ").Append(c.Code ?? "?").Append('\n');
            sb.Append("Verdict: ").Append(ReviewBoxes.Word(c.State)).Append('\n');
            sb.Append("Type confirmed: ").Append(c.Type ?? "none yet").Append('\n');
            if (c.Print != null)
                sb.Append("Print on the chip: ").Append(c.Print).Append("\n  read by ").Append(c.PrintBy ?? "?").Append('\n');
            if (c.Cells != null)
                sb.Append("Covers the cells: ").Append(c.Cells).Append('\n');
            if (row.Type.Length > 0)
                sb.Append('\n').Append(row.Type).Append(": ").Append(row.Title.Length > 0 ? row.Title : "not in the chip catalogue").Append('\n');
            sb.Append("\nOn the drawing at these cells: ").Append(row.Drawing.Length == 0 ? "no chip read yet" : row.Drawing).Append('\n');
            sb.Append("Photo against drawing: ").Append(PhotoCheck.Word(row.Match)).Append('\n');
            sb.Append("\nBox on the photo: ").Append(c.X).Append(", ").Append(c.Y).Append(", ").Append(c.Width).Append(" x ").Append(c.Height).Append(" px");
            if (c.Comment != null)
                sb.Append("\nComment: ").Append(c.Comment);
            Details.ShowText("Photo chip " + (_photoChipPicked + 1) + " at " + (c.Code ?? "?"), sb.ToString());
        }

        // the picked chip's case with its pins on the right of the panel, from the catalogue
        private void ShowPhotoChipPins(string type, string shown)
        {
            _photoChipPinsType = type;
            _photoChipPinsShown = shown;
            bool on = PhotoCheckPanel.IsVisible;
            PhotoChipSection.IsVisible = on;
            // the chip's row shares the right column with Details only while it shows
            RightStack.RowDefinitions[2].Height = on ? new GridLength(1, GridUnitType.Star) : GridLength.Auto;
            ChipInfo? info = type.Length > 0 ? _session?.Editor.Catalog?.Get(type) : null;
            ChipDiagram? d = info == null ? null : PhotoChipLogical.IsChecked == true ? ChipDiagram.Logical(info) : ChipDiagram.Physical(info);
            // a 74189 is in the catalogue as National's 8599: both are named
            string name = shown.Length > 0 && shown != type ? shown + " (catalogue: " + type + ")" : type;
            PhotoChipPinsTitle.Text = type.Length == 0 ? "The chip and its pins" : name + (info != null ? ": " + info.Title : "");
            PhotoChipPins.IsVisible = d != null;
            PhotoChipPins.Show(d, type);
            // nothing to draw: say why, and no Logical / Physical choice over an empty area
            PhotoChipWays.IsVisible = d != null;
            PhotoChipPinsNone.IsVisible = d == null && _photoChipPicked >= 0;
            if (type.Length == 0)
                PhotoChipPinsTitle.Text = _photoChipPicked >= 0 ? "Chip type unknown" : "No chip picked";
            PhotoChipPinsNone.Text = type.Length == 0
                ? "No print has been read off this chip and no type is confirmed, so it cannot be drawn. Type the type in the Type field and Accept, or have the print read (MCP set_photo_chip)."
                : info == null ? type + " is not in the chip catalogue, so its pins are not known." : "The catalogue does not say which case " + type + " has, so its pins cannot be placed.";
            // the size is known after the next layout
            Avalonia.Threading.Dispatcher.UIThread.Post(PhotoChipPins.FitToWindow, Avalonia.Threading.DispatcherPriority.Background);
        }

        private void OnPhotoCheckFilter(object? sender, RoutedEventArgs e) => ShowPhotoChipBar();

        // everything the print says, taken apart (maker, type numbers, temperature range, family,
        // package, date, country, the pieces not understood), each with where its rule comes from;
        // a foldable part of the chip section
        private void ShowPhotoChipMarking(string? print)
        {
            List<(string Label, string Value)> fields = new();
            if (string.IsNullOrEmpty(print))
            {
                fields.Add(("Print", "not read yet"));
            }
            else
            {
                (_, BoardPhoto? ph) = FrontPhoto();
                List<string?> prints = new();
                for (int i = 0; ph?.Chips != null && i < ph.Chips.Count; i++)
                    prints.Add(ph.Chips[i].Print);
                ChipMarking m = ChipMarking.Decode(print, ChipMarking.BoardDecade(prints));
                fields.Add(("Print", print));
                if (m.TwoChips)
                    fields.Add(("", "The print holds two chips; not decoded."));
                for (int i = 0; i < m.Fields.Count; i++)
                    fields.Add((m.Fields[i].Kind, m.Fields[i].Printed + " = " + m.Fields[i].Meaning + "  [" + m.Fields[i].Source + "]"));
            }
            FillFields(PhotoChipMarking, fields);
        }

        private void OnPhotoChipWay(object? sender, RoutedEventArgs e) => ShowPhotoChipPins(_photoChipPinsType, _photoChipPinsShown);

        private void OnPhotoCheckFilter(object? sender, SelectionChangedEventArgs e)
        {
            if (!_fillingPhotoCheck)
                ShowPhotoChipBar();
        }

        private void OnPhotoCheckPicked(object? sender, SelectionChangedEventArgs e)
        {
            // the list marks the picked row itself (also later, when it lays its rows out): that is
            // no new pick, and picking again would fill the list again, round and round
            if (_fillingPhotoCheck || PhotoCheckList.SelectedItem is not PhotoChipRow r || r.Chip - 1 == _photoChipPicked)
                return;
            PickPhotoChip(r.Chip - 1);
            ZoomToPhotoChip();
        }

        // zooms the front photo on the picked chip
        private void ZoomToPhotoChip()
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            if (photo?.Chips == null || _photoChipPicked < 0)
                return;
            PhotoChip c = photo.Chips[_photoChipPicked];
            FrontView.ZoomTo(c.X, c.Y, c.Width, c.Height);
        }

        private void SetPhotoChipState(ReviewState state)
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (_session == null || photo?.Chips == null || _photoChipPicked < 0)
                return;
            string type = (PhotoChipType.Text ?? "").Trim();
            string code = (PhotoChipCode.Text ?? "").Trim();
            try
            {
                _session.Editor.SetPhotoChip(index, _photoChipPicked, new PhotoChip { Type = state == ReviewState.Accepted && type.Length > 0 ? type : null, Code = state == ReviewState.Accepted && code.Length > 0 ? code : null, Comment = (PhotoChipComment.Text ?? "").Trim() }, state);
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
                return;
            }
            _photoChipShown = -1;
            ShowEditState();
            if (state == ReviewState.NotChecked)
                PickPhotoChip(_photoChipPicked);
            else
            {
                // the photo follows to the next chip, as a pick in the list does (Ronny, 2026-12-14:
                // Reject went on in the list but the photo stayed where it was)
                NextPhotoChip();
                ZoomToPhotoChip();
            }
        }

        private void OnPhotoChipFieldLeft(object? sender, RoutedEventArgs e) => KeepPhotoChipEdits();

        // the chip the panel shows and the texts it was filled with (-1: none)
        private int _photoChipShown = -1;
        private string? _shownType;
        private string? _shownCode;
        private string? _shownComment;

        // a code, type or comment typed into the panel is stored on the chip when the person moves on
        // (Next, another chip, Save, leaving the box) without a verdict; the verdict stays as it was.
        // Before, only Accept stored them and Next threw them away (Ronny lost his edits, 2026-12-14)
        private void KeepPhotoChipEdits()
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            int chip = _photoChipShown;
            if (_session == null || photo?.Chips == null || chip < 0 || chip >= photo.Chips.Count)
                return;
            string type = (PhotoChipType.Text ?? "").Trim();
            string code = (PhotoChipCode.Text ?? "").Trim();
            string comment = (PhotoChipComment.Text ?? "").Trim();
            bool typeChanged = type != (_shownType ?? "").Trim();
            bool codeChanged = code != (_shownCode ?? "").Trim();
            bool commentChanged = comment != (_shownComment ?? "").Trim();
            if (!typeChanged && !codeChanged && !commentChanged)
                return;
            // null keeps the stored value, empty removes it
            _session.Editor.SetPhotoChip(index, chip, new PhotoChip { Type = typeChanged ? type : null, Code = codeChanged ? code : null, Comment = commentChanged ? comment : null }, null);
            _shownType = PhotoChipType.Text;
            _shownCode = PhotoChipCode.Text;
            _shownComment = PhotoChipComment.Text;
            ShowEditState();
            StatusText.Text = "Kept what was typed for chip " + (chip + 1).ToString(System.Globalization.CultureInfo.InvariantCulture) + " (its verdict is unchanged). Ctrl+Z takes it back.";
        }

        // the next chip not checked after the one picked, round to the start
        private void NextPhotoChip()
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            int all = photo?.Chips?.Count ?? 0;
            for (int k = 1; k <= all; k++)
            {
                int i = (_photoChipPicked + k + all) % all;
                if (photo!.Chips![i].State == ReviewState.NotChecked)
                {
                    PickPhotoChip(i);
                    return;
                }
            }
            PickPhotoChip(-1);
        }

        private void OnPhotoChipFind(object? sender, RoutedEventArgs e)
        {
            (int index, _) = FrontPhoto();
            if (index < 0)
                return;
            WindowReply r = ControlFindChips((index + 1).ToString(System.Globalization.CultureInfo.InvariantCulture));
            StatusText.Text = r.Text;
            ShowEditState();
            PickPhotoChip(-1);
        }

        // the finder's boxes that miss the chips (card 1056: all 15 on bare board, Ronny 2026-12-12) are
        // taken off so the person starts clean with Add chip; decided chips stay
        private void OnPhotoChipClear(object? sender, RoutedEventArgs e)
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (index < 0 || photo == null || _session == null)
                return;
            int before = photo.Chips?.Count ?? 0;
            _session.Editor.StorePhotoChips(index, new List<PhotoChip>());
            int gone = before - (_session.Editor.Root.Photos![index].Chips?.Count ?? 0);
            ShowEditState();
            PickPhotoChip(-1);
            RefreshPcb();
            StatusText.Text = "Removed " + gone.ToString(System.Globalization.CultureInfo.InvariantCulture) + " boxes not checked from this photo; Add chip draws the chips. Ctrl+Z takes it back, Ctrl+S saves.";
        }

        private void OnPhotoChipAccept(object? sender, RoutedEventArgs e) => SetPhotoChipState(ReviewState.Accepted);

        private void OnPhotoChipReject(object? sender, RoutedEventArgs e) => SetPhotoChipState(ReviewState.Rejected);

        private void OnPhotoChipReset(object? sender, RoutedEventArgs e) => SetPhotoChipState(ReviewState.NotChecked);

        private void OnPhotoChipNext(object? sender, RoutedEventArgs e)
        {
            NextPhotoChip();
            ZoomToPhotoChip();
        }

        // the chip bodies found on a photo (ChipFinder, on a copy about 1000 pixels wide), in the
        // photo's own pixels; kept per file
        /// <summary>
        /// Gets which finder found the chips last: the trained photo finder or the colour rule.
        /// </summary>
        public string ChipFinderUsed { get; private set; } = "";

        private List<(int X, int Y, int Width, int Height)> FoundChips(string file, Bitmap bitmap, GridPoint[] corners)
        {
            // the board's scale from its corners: the top edge in photo pixels over the board's width
            double pxPerMm = _pcbTemplate == null ? 0
                : Math.Sqrt(((corners[1].X - corners[0].X) * (corners[1].X - corners[0].X)) + ((corners[1].Y - corners[0].Y) * (corners[1].Y - corners[0].Y))) / _pcbTemplate.Size.WidthMm;
            string key = file + "@" + Math.Round(pxPerMm, 2).ToString(System.Globalization.CultureInfo.InvariantCulture);
            if (_foundChips.TryGetValue(key, out List<(int X, int Y, int Width, int Height)>? known))
                return known;
            PixelSize full = bitmap.PixelSize;
            // scaled so the board comes out at the scale the finder's pixel sizes were measured at;
            // without the board's scale, to WorkSize on the long side
            double k = pxPerMm > 0 ? pxPerMm / ChipFinder.TunedPxPerMm : (double)Math.Max(full.Width, full.Height) / ChipFinder.WorkSize;
            int w = Math.Max(1, (int)Math.Round(full.Width / k)), h = Math.Max(1, (int)Math.Round(full.Height / k));
            List<(int X, int Y, int Width, int Height)> result = new();
            using (Bitmap small = bitmap.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.MediumQuality))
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
                // the trained photo finder when its model is in the models folder and the board's scale is
                // known (it was trained at that scale); else the older colour rule, and the reply says which
                if (pxPerMm > 0 && PhotoChipNet.IsIn(PageAnalyser.DefaultModelsDir))
                {
                    s_photoChipNet ??= new PhotoChipNet(PageAnalyser.DefaultModelsDir);
                    List<(int X, int Y, int Width, int Height, float Score)> net = s_photoChipNet.Find(pixels, w, h, stride);
                    for (int i = 0; i < net.Count; i++)
                        result.Add(((int)(net[i].X * k), (int)(net[i].Y * k), (int)(net[i].Width * k), (int)(net[i].Height * k)));
                    ChipFinderUsed = "the trained photo finder (" + PhotoChipNet.ModelFile + ")";
                }
                else
                {
                    List<(int X, int Y, int Width, int Height)> found = ChipFinder.Find(pixels, w, h, stride, pxPerMm / k);
                    for (int i = 0; i < found.Count; i++)
                        result.Add(((int)(found[i].X * k), (int)(found[i].Y * k), (int)(found[i].Width * k), (int)(found[i].Height * k)));
                    ChipFinderUsed = "the colour rule (no trained photo finder in the models folder yet; it misses chips on grey boards and blue, grey or white chips)";
                }
            }
            _foundChips[key] = result;
            return result;
        }

        // the chips as marks labelled with the position each stands at: the ones stored on the
        // photo, else (or with fresh) the ones the finder finds; the one at the code picked is
        // drawn as picked
        private List<FindMark> ChipMarks(string file, Bitmap bitmap, GridPoint[] corners, PhotoScale? scale, string pickedCode, bool fresh = false)
        {
            List<FindMark> marks = new();
            if (_pcbTemplate == null || _session == null)
                return marks;
            // chips stored on the photo (found once, then checked) win over finding them again
            List<PhotoChip>? stored = null;
            int photoIndex = -1;
            for (int p = 0; !fresh && _session.Editor.Root.Photos != null && p < _session.Editor.Root.Photos.Count && photoIndex < 0; p++)
            {
                if (_session.Editor.Root.Photos[p].File == file)
                {
                    photoIndex = p;
                    stored = _session.Editor.Root.Photos[p].Chips;
                }
            }
            // a photo of the card nobody has looked at yet (no chip list), shown in the photo chip check:
            // the finder's boxes are stored as not checked before they are drawn, so every box on screen
            // can be fixed, accepted or rejected - a box drawn but not stored could not be touched
            // (Ronny, 2026-12-13); one undo step. Only while the check is open: only looking at the
            // photo must not change the card (the settings tests caught that)
            if (stored == null && photoIndex >= 0 && _view == ViewFront && PhotoCheckPanel.IsVisible)
            {
                List<(int X, int Y, int Width, int Height)> guess = FoundChips(file, bitmap, corners);
                List<PhotoChip> chips = new();
                for (int i = 0; i < guess.Count; i++)
                {
                    GridPoint centre = new(guess[i].X + (guess[i].Width / 2.0), guess[i].Y + (guess[i].Height / 2.0));
                    GridPoint mm = PcbGrid.FromPhoto(corners, _pcbTemplate.Size, false, scale, centre);
                    chips.Add(new PhotoChip { X = guess[i].X, Y = guess[i].Y, Width = guess[i].Width, Height = guess[i].Height, Code = PhotoCut.CodeAt(_pcbTemplate, _session.Editor.Root.Pcb, mm) });
                }
                _session.Editor.StorePhotoChips(photoIndex, chips);
                stored = _session.Editor.Root.Photos![photoIndex].Chips;
                ShowEditState();
            }
            if (stored != null)
            {
                for (int i = 0; i < stored.Count; i++)
                {
                    PhotoChip c = stored[i];
                    if (c.State == ReviewState.Rejected)
                        continue;
                    // on the photo only the position and the confirmed type: the print is long and would cover
                    // the chips beside it; it is in the check list and in Details
                    string label = (c.Code ?? "?") + (c.Type != null ? " " + c.Type : "");
                    marks.Add(new FindMark { Id = i + 1, X = c.X, Y = c.Y, Width = c.Width, Height = c.Height, Label = label, Sure = c.State != ReviewState.NotChecked, Picked = (pickedCode.Length > 0 && c.Code == pickedCode) || (pickedCode.Length == 0 && i == _photoChipPicked) });
                }
                return marks;
            }
            List<(int X, int Y, int Width, int Height)> found = FoundChips(file, bitmap, corners);
            for (int i = 0; i < found.Count; i++)
            {
                GridPoint centre = new(found[i].X + (found[i].Width / 2.0), found[i].Y + (found[i].Height / 2.0));
                GridPoint mm = PcbGrid.FromPhoto(corners, _pcbTemplate.Size, false, scale, centre);
                string code = PhotoCut.CodeAt(_pcbTemplate, _session.Editor.Root.Pcb, mm);
                marks.Add(new FindMark { Id = i + 1, X = found[i].X, Y = found[i].Y, Width = found[i].Width, Height = found[i].Height, Label = code, Sure = false, Picked = pickedCode.Length > 0 && code == pickedCode });
            }
            return marks;
        }

        // the board found in a photo (on a small copy of it), or null; kept per file
        private GridPoint[]? Found(string file, Bitmap bitmap, BoardSize size)
        {
            if (_foundCorners.TryGetValue(file, out GridPoint[]? known))
                return known;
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
            _foundCorners[file] = result;
            return result;
        }

        private void WirePcbViews()
        {
            if (_pcbWired)
                return;
            _pcbWired = true;
            FrontView.PictureMoved += p => HoverPcb(BoardSide.Component, p);
            BackView.PictureMoved += p => HoverPcb(BoardSide.Solder, p);
            FrontView.PictureClicked += p => ClickPcb(BoardSide.Component, p);
            BackView.PictureClicked += p => ClickPcb(BoardSide.Solder, p);
            // Fix and Add chip in the photo check take a drag on the front photo while armed; any other
            // drag goes to the board edits (corners, row lines, fingers). These were set one after the
            // other before 2026-12-12, so the second set replaced the first and Fix moved nothing (Ronny)
            FrontView.EditStart = (p, shift) => StartPhotoDrag(p) || StartPcbDrag(BoardSide.Component, p, shift);
            FrontView.EditMove = p =>
            {
                if (PhotoDragging)
                    MovePhotoDrag(p);
                else
                    MovePcbDrag(p);
            };
            FrontView.EditEnd = () =>
            {
                if (PhotoDragging)
                    EndPhotoDrag();
                else
                    EndPcbDrag();
            };
            BackView.EditStart = (p, shift) => StartPcbDrag(BoardSide.Solder, p, shift);
            BackView.EditMove = MovePcbDrag;
            BackView.EditEnd = EndPcbDrag;
        }

        /// <summary>
        /// Starts an edit drag at a photo point (edit mode): a board corner when the outline is
        /// shown, else a chip box when the boxes are shown - near a box corner it sizes the box
        /// (with Shift it turns it), inside it moves it.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        /// <param name="shift">
        /// True when Shift is held.
        /// </param>
        /// <returns>
        /// True when the drag edits something.
        /// </returns>
        public bool StartPcbDrag(BoardSide side, GridPoint p, bool shift)
        {
            _dragMode = "";
            if (_session == null || _session.Editor.ReadOnly || _pcbTemplate == null)
                return false;
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            double near = ImageView.HandleSize / Math.Max(1e-9, view.ScreenPerPixel);
            GridPoint[]? corners = BoardCorners(side);
            _dragSide = side;
            _dragFrom = p;
            if (TbBoardCorners.IsChecked == true && corners != null)
            {
                for (int i = 0; i < 4; i++)
                {
                    if (Math.Abs(corners[i].X - p.X) <= near && Math.Abs(corners[i].Y - p.Y) <= near)
                    {
                        _dragMode = "corner";
                        _dragCorner = i;
                        _dragCorners = (GridPoint[])corners.Clone();
                        return true;
                    }
                }
            }
            if (StartRowDrag(p, near))
                return true;
            if (ShowEdgeFingers && _pcbTemplate.EdgeFingers != null && EdgeFingerMap.At(side == BoardSide.Component ? _frontFingers : _backFingers, p) != null)
            {
                // a drag on a finger moves the whole row sideways (this sheet's correction)
                _dragMode = "fingers";
                _fingerShift = 0;
                return true;
            }
            if (!ShowChipBoxes)
                return false;
            PcbBox? b = PcbOverlay.At(side == BoardSide.Component ? _frontBoxes : _backBoxes, p);
            if (b == null)
            {
                // a press near a corner just outside the box still sizes it
                List<PcbBox> all = side == BoardSide.Component ? _frontBoxes : _backBoxes;
                for (int i = 0; i < all.Count && b == null; i++)
                {
                    for (int k = 0; k < all[i].Corners.Length; k++)
                    {
                        if (Math.Abs(all[i].Corners[k].X - p.X) <= near && Math.Abs(all[i].Corners[k].Y - p.Y) <= near)
                            b = all[i];
                    }
                }
            }
            if (b == null)
                return false;
            _dragOriginal = BoxOf(b);
            _dragBox = NetlistReader.Clone(_dragOriginal);
            _dragMode = "move";
            for (int k = 0; k < b.Corners.Length; k++)
            {
                if (Math.Abs(b.Corners[k].X - p.X) <= near && Math.Abs(b.Corners[k].Y - p.Y) <= near)
                {
                    _dragMode = shift ? "turn" : "size";
                    _dragCorner = k;
                }
            }
            return true;
        }

        /// <summary>
        /// The edit drag moved to a photo point: the box or corner follows (shown at once; saved
        /// when the drag ends).
        /// </summary>
        /// <param name="p">
        /// The point in the photo's pixels.
        /// </param>
        public void MovePcbDrag(GridPoint p)
        {
            if (_dragMode.Length == 0 || _pcbTemplate == null)
                return;
            ImageView view = _dragSide == BoardSide.Component ? FrontView : BackView;
            if (_dragMode == "fingers")
            {
                _fingerShift = ToBoard(p).X - ToBoard(_dragFrom).X;
                view.Fingers = EdgeFingerMap.Build(_pcbTemplate.EdgeFingers!, DraggedFingers(), _pcbTemplate.Size, BoardCorners(_dragSide)!, _dragSide, PinNames(_session!.Editor.Root), _fingerPins?.PinMap, ScaleOf(_dragSide));
                view.InvalidateVisual();
                return;
            }
            if (_dragMode == "row")
            {
                MoveRowDrag(p);
                return;
            }
            if (_dragMode == "corner")
            {
                _dragCorners![_dragCorner] = p;
                view.Outline = _dragCorners;
                view.InvalidateVisual();
                return;
            }
            GridPoint a = ToBoard(_dragFrom), b = ToBoard(p);
            Model.ChipBox o = _dragOriginal!, box = _dragBox!;
            double dx = b.X - a.X, dy = b.Y - a.Y;
            if (_dragMode == "move")
            {
                box.XMm = o.XMm + dx;
                box.YMm = o.YMm + dy;
            }
            else if (_dragMode == "size")
            {
                // the drag in the box's own turned axes; the far corner stays where it is
                GridPoint[] oc = PcbGrid.BoxCorners(o);
                GridPoint far = oc[(_dragCorner + 2) % 4];
                double rad = o.RotationDeg * Math.PI / 180, cos = Math.Cos(rad), sin = Math.Sin(rad);
                double vx = b.X - far.X, vy = b.Y - far.Y;
                double lw = Math.Abs((vx * cos) + (vy * sin)), lh = Math.Abs((-vx * sin) + (vy * cos));
                box.WidthMm = Math.Max(1, lw);
                box.HeightMm = Math.Max(1, lh);
                box.XMm = (far.X + b.X) / 2;
                box.YMm = (far.Y + b.Y) / 2;
            }
            else
            {
                double from = Math.Atan2(a.Y - o.YMm, a.X - o.XMm), to = Math.Atan2(b.Y - o.YMm, b.X - o.XMm);
                box.RotationDeg = Math.Round(o.RotationDeg + ((to - from) * 180 / Math.PI), 1);
            }
            // show the box where it is now, in place of the one in the list
            List<PcbBox> list = _dragSide == BoardSide.Component ? _frontBoxes : _backBoxes;
            GridPoint[]? corners = BoardCorners(_dragSide);
            for (int i = 0; corners != null && i < list.Count; i++)
            {
                if (list[i].Ref != box.Ref)
                    continue;
                GridPoint[] mm = PcbGrid.BoxCorners(box);
                GridPoint[] px = new GridPoint[4];
                for (int k = 0; k < 4; k++)
                    px[k] = PcbGrid.ToPhoto(corners, _pcbTemplate.Size, _dragSide == BoardSide.Solder, ScaleOf(_dragSide), mm[k]);
                list[i] = new PcbBox { Ref = list[i].Ref, Owner = list[i].Owner, Type = list[i].Type, Function = list[i].Function, Corners = px, BoardCorners = mm, ByHand = true };
            }
            view.Boxes = list;
            view.InvalidateVisual();
        }

        /// <summary>
        /// Ends the edit drag: saves the box (it now wins over the grid cell) or the photo's
        /// corners into the sheet, one undo step.
        /// </summary>
        public void EndPcbDrag()
        {
            string mode = _dragMode;
            _dragMode = "";
            if (_session == null || mode.Length == 0)
                return;
            try
            {
                if (mode == "row")
                {
                    EndRowDrag();
                    return;
                }
                if (mode == "fingers")
                {
                    FingerAdjust a = DraggedFingers();
                    a.FirstCentreMm = Math.Round(a.FirstCentreMm ?? 0, 2);
                    _session.Editor.SetFingerAdjust(a);
                    StatusText.Text = "Saved the finger position: finger 0 centred " + a.FirstCentreMm.Value.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture) + " mm from the left edge (this sheet only).";
                }
                else if (mode == "corner")
                {
                    Netlist n = _session.Editor.Root;
                    List<int> mine = PhotosOf(n, _dragSide);
                    int index = mine[Math.Clamp(PhotoShown(_dragSide), 0, mine.Count - 1)];
                    _session.Editor.SetPhotoCorners(index, _dragCorners);
                    StatusText.Text = "Saved the board corners of " + n.Photos![index].File + ".";
                }
                else if (_dragBox != null)
                {
                    _dragBox.XMm = Math.Round(_dragBox.XMm, 2);
                    _dragBox.YMm = Math.Round(_dragBox.YMm, 2);
                    _dragBox.WidthMm = Math.Round(_dragBox.WidthMm, 2);
                    _dragBox.HeightMm = Math.Round(_dragBox.HeightMm, 2);
                    _session.Editor.SetChipBox(_dragBox);
                    StatusText.Text = "Saved the box of " + _dragBox.Ref + " (set by hand; it now wins over the grid cell).";
                }
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            RefreshPcb();
            ShowEditState();
        }

        // the sheet's finger correction with the drag added (ToBoard already turns a drag on
        // the solder photo round)
        private FingerAdjust DraggedFingers()
        {
            FingerAdjust? old = _session!.Editor.Root.Pcb?.Fingers;
            double first = old?.FirstCentreMm ?? _pcbTemplate!.EdgeFingers!.FirstCentreMm;
            return new FingerAdjust { FirstCentreMm = first + _fingerShift, PitchMm = old?.PitchMm };
        }

        // a box as a hand-set box: the saved one, else the grid cell as an upright box
        private Model.ChipBox BoxOf(PcbBox b)
        {
            List<Model.ChipBox>? saved = _session!.Editor.Root.Pcb?.Boxes;
            for (int i = 0; saved != null && i < saved.Count; i++)
            {
                if (string.Equals(saved[i].Ref, b.Ref, StringComparison.OrdinalIgnoreCase))
                    return NetlistReader.Clone(saved[i]);
            }
            double x0 = double.MaxValue, y0 = double.MaxValue, x1 = double.MinValue, y1 = double.MinValue;
            for (int i = 0; i < b.BoardCorners.Length; i++)
            {
                x0 = Math.Min(x0, b.BoardCorners[i].X);
                y0 = Math.Min(y0, b.BoardCorners[i].Y);
                x1 = Math.Max(x1, b.BoardCorners[i].X);
                y1 = Math.Max(y1, b.BoardCorners[i].Y);
            }
            return new Model.ChipBox { Ref = b.Ref, XMm = (x0 + x1) / 2, YMm = (y0 + y1) / 2, WidthMm = x1 - x0, HeightMm = y1 - y0 };
        }

        // a photo point as a board point in mm: the reverse of the mapping the boxes are drawn
        // with (the photo's two measured scales when it has them, else the corner blend), so a
        // photo shown turned a quarter (3207: the long side upright) drags the right way
        private GridPoint ToBoard(GridPoint p)
        {
            GridPoint[] c = BoardCorners(_dragSide)!;
            return PcbGrid.FromPhoto(c, _pcbTemplate!.Size, _dragSide == BoardSide.Solder, ScaleOf(_dragSide), p);
        }

        // the measured scale used on a side's photo, or null
        private PhotoScale? ScaleOf(BoardSide side) => side == BoardSide.Component ? _frontScale : _backScale;
    }
}

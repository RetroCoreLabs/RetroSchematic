//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The check of the boxes stored on a card's original pages (chips, gates, pin numbers and
    /// position codes the reader found): which box is picked, its verdict with the code, type,
    /// text and comment typed for it, the next box, which boxes the list shows and in what order,
    /// the marks on the page, and the Fix and Add drags.
    /// </summary>
    /// <remarks>
    /// <para>
    /// One copy for the desktop window and the web page. The window or page it works for gives
    /// the card, the filters and the typed fields, and shows what this class decides
    /// (<see cref="IPageBoxCheckHost"/>).
    /// </para>
    /// </remarks>
    public sealed class PageBoxCheck
    {
        private readonly IPageBoxCheckHost _host;
        private string _dragMode = "";
        private GridPoint _dragFrom;
        private ReviewRect? _dragOriginal;
        private ReviewRect? _dragNow;

        /// <summary>
        /// The state filter's entry for every state.
        /// </summary>
        public const string FilterAll = "All boxes";

        /// <summary>
        /// Gets or sets who makes the checks that follow when it is not the person at the app
        /// (<see cref="ReviewBoxes.ByAiSession"/>); null, the normal state, for the person.
        /// </summary>
        /// <remarks>
        /// The window sets it only for the length of one check asked for from outside (the MCP
        /// tools, <c>review-set</c> and <c>review-add</c>), so such a check is marked on the box
        /// (<see cref="ReviewBox.CheckedBy"/>) and a click in the app never is.
        /// </remarks>
        public string? CheckedBy { get; set; }

        /// <summary>
        /// The kind filter's entry for chip and gate boxes together.
        /// </summary>
        public const string KindAll = "All kinds";

        /// <summary>
        /// The kind filter's entry for the pin numbers and codes a person is asked to settle.
        /// </summary>
        public const string KindSettle = "to settle";

        /// <summary>
        /// The smallest side, in pixels of the page, a drawn box may have.
        /// </summary>
        public const double MinDrawnBox = 4;

        /// <summary>
        /// Creates the check for a window or page.
        /// </summary>
        /// <param name="host">
        /// The window or page.
        /// </param>
        public PageBoxCheck(IPageBoxCheckHost host)
        {
            _host = host;
        }

        /// <summary>
        /// Gets or sets the box picked (1 = first), 0 for none.
        /// </summary>
        public int Picked { get; set; }

        /// <summary>
        /// Gets a value indicating whether the next drag fixes the picked box.
        /// </summary>
        public bool FixArmed { get; private set; }

        /// <summary>
        /// Gets or sets the kind of box the next drag adds, empty when none.
        /// </summary>
        public string AddKind { get; set; } = "";

        /// <summary>
        /// Gets or sets what the person was warned about and may accept with a second try: the
        /// box and its text.
        /// </summary>
        public string Warned { get; set; } = "";

        /// <summary>
        /// Gets the drag going on: "draw", "size", "move", or empty for none.
        /// </summary>
        public string DragMode => _dragMode;

        /// <summary>
        /// Gets a value indicating whether the list shows pin numbers and codes; they are shown
        /// only when asked for, a page has hundreds.
        /// </summary>
        public bool ShowsText => _host.KindFilter is ReviewBoxes.KindPin or ReviewBoxes.KindCode or KindSettle;

        /// <summary>
        /// Picks a box: it becomes the one the verdicts go to, Fix and Add are let go, and the
        /// window or page shows it.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first); a number that is no box does nothing.
        /// </param>
        public void Pick(int index)
        {
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            if (boxes == null || index < 1 || index > boxes.Count)
                return;
            Picked = index;
            SetFix(false);
            AddKind = "";
            _host.CheckPicked(index, boxes[index - 1]);
        }

        /// <summary>
        /// Stores a verdict on the picked box and picks the next box not checked.
        /// </summary>
        /// <param name="state">
        /// Accepted, rejected or not checked.
        /// </param>
        /// <returns>
        /// True when stored.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The state is fixed: a fix needs the new box.
        /// </exception>
        public bool SetPicked(ReviewState state)
        {
            if (_host.Session == null || Picked == 0)
                return false;
            if (state == ReviewState.Fixed)
                throw new ArgumentException("A fix needs the new box: use FixPickedReviewBox.", nameof(state));
            return Store(state, null);
        }

        /// <summary>
        /// Stores a new box for the picked box, as fixed. The box stays picked and Fix stays on.
        /// </summary>
        /// <param name="box">
        /// The right box.
        /// </param>
        /// <returns>
        /// True when stored.
        /// </returns>
        public bool FixPicked(ReviewRect box)
        {
            if (_host.Session == null || Picked == 0 || !Store(ReviewState.Fixed, box, false))
                return false;
            // the box stays picked and Fix stays on: one drag per corner or edge is normal, and
            // the person moves on with Accept or Next when the box is right (Ronny, 2026-12-10)
            SetFix(true);
            _host.CheckRedraw();
            _host.CheckSay("Box " + Picked.ToString(CultureInfo.InvariantCulture) + " stored as fixed. Drag again to change it; Accept or Next when it is right.");
            return true;
        }

        /// <summary>
        /// Turns Fix on: the next drag on the page moves, sizes or redraws the picked box.
        /// </summary>
        public void ArmFix()
        {
            if (Picked == 0)
            {
                _host.CheckSay("Pick a box in the list first.");
                return;
            }
            SetFix(true);
            AddKind = "";
            _host.CheckRedraw();
            _host.CheckSay("Drag on the page: inside the box moves it, at a corner sizes it, elsewhere draws the right box.");
        }

        /// <summary>
        /// Turns Add on: the next drag on the page draws a new box of a kind.
        /// </summary>
        /// <param name="kind">
        /// The kind of box: chip, gate, pin or code.
        /// </param>
        public void ArmAdd(string kind)
        {
            if (!_host.CheckOpen)
                return;
            SetFix(false);
            Picked = 0;
            AddKind = kind;
            _host.CheckAdding(kind);
            _host.CheckSay("Drag a box round the " + kind + " the finder missed, edge to edge.");
            _host.CheckRedraw();
        }

        /// <summary>
        /// Adds a box drawn by hand on the page in view, and picks it.
        /// </summary>
        /// <param name="kind">
        /// The kind of box.
        /// </param>
        /// <param name="box">
        /// The box.
        /// </param>
        /// <returns>
        /// The new box's number, or 0 when it was refused (the status line says why).
        /// </returns>
        public int AddBox(string kind, ReviewRect box)
        {
            SheetSession? session = _host.Session;
            if (session == null)
                return 0;
            int index;
            try
            {
                index = session.Editor.AddDrawnReviewBox(_host.ShownSource, kind, _host.CommentText, box, CheckedBy);
            }
            catch (SheetEditException ex)
            {
                _host.CheckSay(ex.Message);
                return 0;
            }
            AddKind = "";
            _host.CheckSay("Review box " + index.ToString(CultureInfo.InvariantCulture) + " added (" + kind + ").");
            _host.CheckChanged();
            _host.CheckList();
            Pick(index);
            if (ReviewBoxes.IsText(kind))
            {
                _host.CheckSayMore(" Type its text and press Enter.");
                _host.CheckFocusText();
            }
            return index;
        }

        /// <summary>
        /// Starts a drag on the page: a new box while Add is on, else a fix of the picked box
        /// while Fix is on (inside the box moves it, at a corner sizes it, elsewhere draws it).
        /// </summary>
        /// <param name="p">
        /// Where the drag starts, in pixels of the page.
        /// </param>
        /// <returns>
        /// True when the check takes the drag.
        /// </returns>
        public bool StartDrag(GridPoint p)
        {
            _dragMode = "";
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            bool on = _host.CheckOpen;
            if (on && AddKind.Length > 0)
            {
                _dragFrom = p;
                _dragNow = new ReviewRect { X = p.X, Y = p.Y };
                _dragMode = "draw";
                return true;
            }
            if (!on || !FixArmed || boxes == null || Picked < 1 || Picked > boxes.Count)
                return false;
            ReviewBox b = boxes[Picked - 1];
            if (b.Source != _host.ShownSource)
                return false;
            _dragFrom = p;
            _dragOriginal = new ReviewRect { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height };
            _dragNow = new ReviewRect { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height };
            double near = ImageView.HandleSize / Math.Max(1e-9, _host.ScreenPerPixel);
            double[] cx = { b.X, b.X + b.Width, b.X + b.Width, b.X };
            double[] cy = { b.Y, b.Y, b.Y + b.Height, b.Y + b.Height };
            for (int n = 0; n < 4; n++)
            {
                if (Math.Abs(cx[n] - p.X) <= near && Math.Abs(cy[n] - p.Y) <= near)
                {
                    // the corner across from the one pressed stays where it is
                    _dragMode = "size";
                    _dragFrom = new GridPoint(cx[(n + 2) % 4], cy[(n + 2) % 4]);
                    return true;
                }
            }
            bool inside = p.X >= b.X && p.X <= b.X + b.Width && p.Y >= b.Y && p.Y <= b.Y + b.Height;
            _dragMode = inside ? "move" : "draw";
            return true;
        }

        /// <summary>
        /// Goes on with the drag: the box follows the pointer.
        /// </summary>
        /// <param name="p">
        /// Where the pointer is, in pixels of the page.
        /// </param>
        public void MoveDrag(GridPoint p)
        {
            ReviewRect? now = _dragNow;
            if (now == null || _dragMode.Length == 0)
                return;
            if (_dragMode == "move")
            {
                now.X = _dragOriginal!.X + (p.X - _dragFrom.X);
                now.Y = _dragOriginal.Y + (p.Y - _dragFrom.Y);
            }
            else
            {
                // draw and size: the box between the fixed point and the mouse
                now.X = Math.Min(_dragFrom.X, p.X);
                now.Y = Math.Min(_dragFrom.Y, p.Y);
                now.Width = Math.Abs(p.X - _dragFrom.X);
                now.Height = Math.Abs(p.Y - _dragFrom.Y);
            }
            _host.CheckRedraw();
        }

        /// <summary>
        /// Ends the drag: the box is stored as a new box or as the fix of the picked one. A box
        /// too small is refused.
        /// </summary>
        public void EndDrag()
        {
            ReviewRect? now = _dragNow;
            _dragMode = "";
            _dragNow = null;
            if (now == null)
                return;
            now.X = Math.Round(now.X);
            now.Y = Math.Round(now.Y);
            now.Width = Math.Round(now.Width);
            now.Height = Math.Round(now.Height);
            if (now.Width < MinDrawnBox || now.Height < MinDrawnBox)
            {
                _host.CheckSay("The box is too small; drag a larger box.");
                _host.CheckRedraw();
                return;
            }
            if (AddKind.Length > 0)
                AddBox(AddKind, now);
            else
                FixPicked(now);
        }

        /// <summary>
        /// Turns Fix off, if it is on.
        /// </summary>
        public void EndFix()
        {
            if (!FixArmed)
                return;
            SetFix(false);
            _host.CheckRedraw();
        }

        /// <summary>
        /// Sets Fix on or off and has the window or page show which; the page is drawn again by
        /// the caller.
        /// </summary>
        /// <param name="on">
        /// True for on.
        /// </param>
        public void SetFix(bool on)
        {
            FixArmed = on;
            _host.CheckFixShown(on);
        }

        /// <summary>
        /// Accepts the picked box. A pin number the chip already has elsewhere is warned about
        /// first and accepted only when it is accepted once more.
        /// </summary>
        public void Accept()
        {
            string text = (_host.TextText ?? "").Trim();
            string key = Picked.ToString(CultureInfo.InvariantCulture) + " " + text;
            string warning = WarningNow();
            if (warning.Length > 0 && Warned != key)
            {
                Warned = key;
                _host.CheckWarning(warning + " Accept once more to keep it all the same.");
                return;
            }
            SetPicked(ReviewState.Accepted);
        }

        /// <summary>
        /// Gives the warning for the text typed for the picked box as it stands.
        /// </summary>
        /// <returns>
        /// The warning; empty for none.
        /// </returns>
        public string WarningNow()
        {
            SheetSession? session = _host.Session;
            int count = session?.Editor.Root.ReviewBoxes?.Count ?? 0;
            return Picked < 1 || Picked > count ? "" : PinOwners.TwiceWarning(session!.Editor.Root, Picked, _host.TextText ?? "");
        }

        /// <summary>
        /// Shows the warning for the text as it is typed, before anything is accepted.
        /// </summary>
        public void ShowWarning()
        {
            Warned = "";
            _host.CheckWarning(WarningNow());
        }

        /// <summary>
        /// Stores a verdict on the picked box and, when asked, picks the next box not checked.
        /// </summary>
        /// <param name="state">
        /// The verdict.
        /// </param>
        /// <param name="box">
        /// The new box of a fix, else null.
        /// </param>
        /// <param name="moveOn">
        /// True to pick the next box not checked afterwards.
        /// </param>
        /// <returns>
        /// True when stored.
        /// </returns>
        public bool Store(ReviewState state, ReviewRect? box, bool moveOn = true)
        {
            SheetSession session = _host.Session!;
            int index = Picked;
            ReviewBox picked = session.Editor.Root.ReviewBoxes![index - 1];
            if (state == ReviewState.Accepted && picked.State == ReviewState.Fixed)
            {
                // Accept on a box fixed by hand keeps the box drawn: accepting it means it is
                // right now, with the code and type in the fields (an accepted state would put
                // the finder's own box back; Ronny lost a fix that way, 2026-12-10)
                state = ReviewState.Fixed;
                box = new ReviewRect { X = picked.X, Y = picked.Y, Width = picked.Width, Height = picked.Height };
            }
            int before = session.Editor.Root.ReviewBoxes?.Count ?? 0;
            try
            {
                // the comment field as it is: empty removes a comment
                (string? code, string? type) = ReadingToStore(index);
                _host.CheckSay(session.Editor.SetReviewBox(index, state, _host.CommentText ?? "", box, TextToStore(index, state), code, type, CheckedBy));
            }
            catch (SheetEditException ex)
            {
                _host.CheckSay(ex.Message);
                return false;
            }
            SetFix(false);
            // a box drawn by hand and taken away: the numbers after it moved down
            bool removed = (session.Editor.Root.ReviewBoxes?.Count ?? 0) < before;
            if (removed)
                Picked = 0;
            // least certain first, or a list sorted by a column, goes on down the list as shown
            int next = !moveOn ? 0 : !removed && (_host.LeastCertain || _host.SortedByColumn) ? NextListed(index) : NextNotChecked(index);
            _host.CheckChanged();
            _host.CheckList();
            if (removed)
                _host.CheckRedraw();
            if (next > 0)
                Pick(next);
            else if (!removed)
                Pick(index);
            // nothing of this kind left: say so, never jump to a kind the list hides
            string kindShown = _host.KindFilter;
            if (moveOn && next == 0 && (kindShown == ReviewBoxes.KindChip || kindShown == ReviewBoxes.KindGate))
                _host.CheckSayMore(" All " + kindShown + " boxes are checked; pick another kind in the list's kind box to go on.");
            return true;
        }

        /// <summary>
        /// Finds the next box not checked after one, in the list as shown.
        /// </summary>
        /// <param name="after">
        /// The box to go on from.
        /// </param>
        /// <returns>
        /// The box's number, or 0 when none waits.
        /// </returns>
        public int NextListed(int after)
        {
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            List<int> shown = _host.ListedBoxes();
            int start = shown.IndexOf(after);
            for (int k = 1; boxes != null && k <= shown.Count; k++)
            {
                int i = shown[(start + k) % shown.Count];
                if (i != after && ReviewBoxes.Waits(boxes[i - 1]))
                    return i;
            }
            return 0;
        }

        /// <summary>
        /// Finds the first box after one (round to the start) that is not checked and is of the
        /// kind the list shows.
        /// </summary>
        /// <param name="after">
        /// The box to go on from.
        /// </param>
        /// <returns>
        /// The box's number, or 0 when none waits.
        /// </returns>
        public int NextNotChecked(int after)
        {
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            int count = boxes?.Count ?? 0;
            string kindPicked = _host.KindFilter;
            string? kind = kindPicked == KindAll || kindPicked == KindSettle ? null : kindPicked;
            for (int k = 1; k <= count; k++)
            {
                int i = ((after - 1 + k) % count) + 1;
                // only a box of the kind the list shows: a hidden box would be zoomed to with
                // nothing drawn (Ronny, card 1057, 2026-12-10)
                if (ReviewBoxes.Waits(boxes![i - 1]) && ReviewBoxes.IsText(boxes[i - 1].Kind) == ShowsText && (kind == null || boxes[i - 1].Kind == kind))
                    return i;
            }
            return 0;
        }

        /// <summary>
        /// Picks the next box that is not checked among given boxes, after the one picked (round
        /// to the start).
        /// </summary>
        /// <param name="rows">
        /// The boxes the list shows, in its order.
        /// </param>
        /// <returns>
        /// The box picked (1 = first), or 0 when every box in the list is checked.
        /// </returns>
        public int PickNextUnchecked(List<int> rows)
        {
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            if (boxes == null || rows.Count == 0)
                return 0;
            int start = rows.IndexOf(Picked);
            for (int k = 1; k <= rows.Count; k++)
            {
                int row = (start + k + rows.Count) % rows.Count;
                int index = rows[row];
                if (ReviewBoxes.Waits(boxes[index - 1]))
                {
                    Pick(index);
                    return index;
                }
            }
            return 0;
        }

        /// <summary>
        /// Gives the code and type fields of a chip or gate box as they are to be stored: null
        /// for a field the person left as stored (so a verdict alone does not mark the reading
        /// as a person's), the field as it is when changed (empty removes it).
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <returns>
        /// The code and the type.
        /// </returns>
        public (string? Code, string? Type) ReadingToStore(int index)
        {
            ReviewBox b = _host.Session!.Editor.Root.ReviewBoxes![index - 1];
            if (ReviewBoxes.IsText(b.Kind))
                return (null, null);
            string code = (_host.CodeText ?? "").Trim().ToUpperInvariant(), type = (_host.TypeText ?? "").Trim();
            return (code == (b.Code ?? "") ? null : code, type == (b.Type ?? "") ? null : type);
        }

        /// <summary>
        /// Gives the text field as it is to be stored, for a verdict that says the box holds a
        /// pin number or a code.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="state">
        /// The verdict.
        /// </param>
        /// <returns>
        /// The text, or null when the verdict stores none.
        /// </returns>
        public string? TextToStore(int index, ReviewState state)
        {
            ReviewBox b = _host.Session!.Editor.Root.ReviewBoxes![index - 1];
            return ReviewBoxes.IsText(b.Kind) && state is ReviewState.Accepted or ReviewState.Fixed ? _host.TextText ?? "" : null;
        }

        /// <summary>
        /// Gives the boxes the list shows: every box of the card that passes the filters, in page
        /// and file order, or the least certain first.
        /// </summary>
        /// <returns>
        /// The box numbers (1 = first).
        /// </returns>
        public List<int> Rows()
        {
            List<int> rows = new();
            Netlist? n = _host.Session?.Editor.Root;
            List<ReviewBox>? boxes = n?.ReviewBoxes;
            string filter = _host.StateFilter;
            bool byState = ReviewBoxes.TryParse(filter, out ReviewState want);
            string kindPicked = _host.KindFilter;
            string? kind = kindPicked == KindAll || kindPicked == KindSettle ? null : kindPicked;
            bool text = ShowsText;
            bool hide = _host.HideAccepted;
            for (int s = 1; boxes != null && s <= (n!.Sources?.Count ?? 0); s++)
            {
                for (int i = 0; i < boxes.Count; i++)
                {
                    ReviewBox b = boxes[i];
                    if (b.Source != s || (byState && b.State != want) || (!byState && hide && b.State == ReviewState.Accepted) || (kind != null && b.Kind != kind)
                        || ReviewBoxes.IsText(b.Kind) != text || (kindPicked == KindSettle && b.Ask == null))
                        continue;
                    rows.Add(i + 1);
                }
            }
            if (boxes != null && _host.LeastCertain)
                SortLeastCertain(rows, boxes);
            return rows;
        }

        /// <summary>
        /// Gives the counts of the kind the list shows: how many boxes, and how many of each state.
        /// </summary>
        /// <returns>
        /// The line; empty with no card, and null when the card has no boxes to check.
        /// </returns>
        public string? Counts()
        {
            Netlist? n = _host.Session?.Editor.Root;
            if (n == null)
                return "";
            List<ReviewBox>? boxes = n.ReviewBoxes;
            if (boxes == null || boxes.Count == 0)
                return null;
            string kindPicked = _host.KindFilter;
            string? kind = kindPicked == KindAll || kindPicked == KindSettle ? null : kindPicked;
            return kindPicked == KindSettle ? ReviewBoxes.Summary(n, ReviewBoxes.KindPin) + "; " + ReviewBoxes.Summary(n, ReviewBoxes.KindCode) + "."
                : ReviewBoxes.Summary(n, kind) + ".";
        }

        /// <summary>
        /// Gives the desktop window's summary over the list: the counts, with what the card's
        /// checked boxes give the reader to learn from, or how boxes are made when there are none.
        /// </summary>
        /// <returns>
        /// The text; empty with no card.
        /// </returns>
        public string Summary()
        {
            Netlist? n = _host.Session?.Editor.Root;
            string? counts = Counts();
            return n == null ? "" : counts == null
                ? "This card has no chip boxes to check (retroschematic premark-boxes, or the MCP tool premark_review_boxes, makes them)."
                : _host.KindFilter == KindSettle ? counts
                : counts + "\n" + ReviewBoxes.TrainingLine(n);
        }

        /// <summary>
        /// Gives the boxes of an original page as marks: the picked one in the pick colour, a
        /// checked one solid, one not checked dashed; the label says what was read and the state.
        /// The box being dragged is drawn where the drag has it.
        /// </summary>
        /// <param name="source">
        /// The original page (1 = the card's first).
        /// </param>
        /// <returns>
        /// The marks.
        /// </returns>
        public List<FindMark> Marks(int source)
        {
            List<FindMark> marks = new();
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Source != source || ReviewBoxes.IsText(b.Kind) != ShowsText || (_host.KindFilter == KindSettle && b.Ask == null))
                    continue;
                bool picked = i + 1 == Picked;
                double x = b.X, y = b.Y, w = b.Width, h = b.Height;
                if (picked && _dragNow != null)
                {
                    x = _dragNow.X;
                    y = _dragNow.Y;
                    w = _dragNow.Width;
                    h = _dragNow.Height;
                }
                marks.Add(new FindMark
                {
                    Id = i + 1,
                    X = x,
                    Y = y,
                    Width = w,
                    Height = h,
                    Label = (i + 1).ToString(CultureInfo.InvariantCulture) + " " + (b.Text ?? b.Code ?? "?") + " " + ShortState(b.State),
                    Sure = b.State != ReviewState.NotChecked,
                    Picked = picked,
                    Editing = picked && FixArmed,
                });
            }
            // the box being drawn for a chip or gate the finder missed
            if (AddKind.Length > 0 && _dragNow != null && source == _host.ShownSource)
            {
                marks.Add(new FindMark
                {
                    Id = 0,
                    X = _dragNow.X,
                    Y = _dragNow.Y,
                    Width = _dragNow.Width,
                    Height = _dragNow.Height,
                    Label = "new " + AddKind,
                    Sure = true,
                    Picked = true,
                });
            }
            return marks;
        }

        /// <summary>
        /// A click on the page while checking: the smallest box under it is picked.
        /// </summary>
        /// <param name="x">
        /// The click, in pixels of the page.
        /// </param>
        /// <param name="y">
        /// The click, in pixels of the page.
        /// </param>
        public void ClickAt(double x, double y)
        {
            List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
            int best = 0;
            double area = double.MaxValue;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Source != _host.ShownSource || ReviewBoxes.IsText(b.Kind) != ShowsText || x < b.X || x > b.X + b.Width || y < b.Y || y > b.Y + b.Height)
                    continue;
                if (b.Width * b.Height < area)
                {
                    area = b.Width * b.Height;
                    best = i + 1;
                }
            }
            if (best > 0)
                Pick(best);
        }

        /// <summary>
        /// Sorts box numbers by the finder's score, lowest first, keeping the order of equal
        /// scores; boxes drawn by hand have no score and come last.
        /// </summary>
        /// <param name="rows">
        /// The box numbers (1 = first), sorted in place.
        /// </param>
        /// <param name="boxes">
        /// The card's boxes.
        /// </param>
        public static void SortLeastCertain(List<int> rows, List<ReviewBox> boxes)
        {
            for (int i = 1; i < rows.Count; i++)
            {
                int row = rows[i];
                double key = ScoreKey(boxes[row - 1]);
                int k = i - 1;
                while (k >= 0 && ScoreKey(boxes[rows[k] - 1]) > key)
                {
                    rows[k + 1] = rows[k];
                    k--;
                }
                rows[k + 1] = row;
            }
        }

        /// <summary>
        /// Gives the number a box is sorted by when the least certain come first.
        /// </summary>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// The finder's score, or 2 for a box drawn by hand.
        /// </returns>
        public static double ScoreKey(ReviewBox b) => b.State == ReviewState.Added ? 2 : b.Score;

        /// <summary>
        /// Gives the short word for a state in a box's label on the page.
        /// </summary>
        /// <param name="s">
        /// The state.
        /// </param>
        /// <returns>
        /// The word; empty for a box not checked.
        /// </returns>
        public static string ShortState(ReviewState s) => s switch
        {
            ReviewState.Accepted => "ok",
            ReviewState.Rejected => "rejected",
            ReviewState.Fixed => "fixed",
            ReviewState.Added => "added",
            _ => "",
        };

        /// <summary>
        /// Gives a box as one line of text: its number, page, kind, what was read, score and state.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// The line.
        /// </returns>
        public static string Line(int index, ReviewBox b)
            => string.Create(CultureInfo.InvariantCulture,
                $"{index}  page {b.Source}  {b.Kind}{(b.Gate != null ? " " + b.Gate : "")}  {b.Text ?? b.Code ?? (ReviewBoxes.IsText(b.Kind) ? "(no text)" : "(no code)")} {b.Type ?? ""}  {b.Score:0.00}  {ReviewBoxes.Word(b.State)}{(b.Comment != null ? "  *" : "")}{(b.CheckedBy != null ? "  [" + b.CheckedBy + "]" : "")}");

        /// <summary>
        /// Gives a box as a row of the list.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// The row.
        /// </returns>
        public static ReviewRow RowOf(int index, ReviewBox b)
        {
            bool text = ReviewBoxes.IsText(b.Kind);
            return new ReviewRow
            {
                Box = index,
                Text = (text ? b.Text : b.Code) ?? "",
                Chip = text ? b.Code ?? "" : "",
                Type = b.Type ?? "",
                // the list's column is narrow: "to check" for a box nobody decided on yet (a UX review
                // of the panel, 2026-12-11, found "not-checked" made the column too wide)
                State = b.State == ReviewState.NotChecked ? "to check" : ReviewBoxes.Word(b.State),
                Kind = b.Kind + (b.Gate != null ? " " + b.Gate : ""),
                Page = b.Source,
                Score = b.Score,
                Comment = b.Comment ?? "",
                Line = Line(index, b),
            };
        }

        /// <summary>
        /// Gives the fields of a box in one line.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// The line.
        /// </returns>
        public static string DescribeLine(int index, ReviewBox b)
        {
            List<(string Label, string Value)> fields = Describe(index, b);
            StringBuilder sb = new();
            for (int i = 0; i < fields.Count; i++)
                sb.Append(i == 0 ? "" : "; ").Append(fields[i].Label).Append(' ').Append(fields[i].Value);
            return sb.ToString();
        }

        /// <summary>
        /// Gives what is known of a box as labelled fields: which box, what was read in it and
        /// its score, or for a pin number or code why a person is asked.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// The fields, in the order shown.
        /// </returns>
        public static List<(string Label, string Value)> Describe(int index, ReviewBox b)
        {
            List<(string Label, string Value)> fields = new()
            {
                ("Box", string.Create(CultureInfo.InvariantCulture, $"{index}, page {b.Source}, ") + (b.Kind == ReviewBoxes.KindPin ? "pin number" : b.Kind == ReviewBoxes.KindCode ? "position code" : b.Kind + (b.Gate != null ? " (" + b.Gate + ")" : ""))),
            };
            fields[0] = ("Box", fields[0].Value + ", " + ReviewBoxes.Word(b.State));
            if (ReviewBoxes.IsText(b.Kind))
            {
                fields.Add(("Why asked", b.Ask ?? "both readers agreed"));
                return fields;
            }
            fields.Add(("Read", "code " + (b.Code ?? "none") + ", type " + (b.Type ?? "none")));
            fields.Add(("Score", b.Score.ToString("0.00", CultureInfo.InvariantCulture) + (b.Found != null ? "; the finder's own box is kept" : "")));
            return fields;
        }
    }
}

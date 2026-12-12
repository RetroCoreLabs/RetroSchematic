//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The window topics that change the window (docs/manual-verify.md): open a card file,
    /// show the Original view at a page, turn the box review on, pick a box, set the kind shown,
    /// set a verdict and save. Each does what the person's own clicks do. The window owns the
    /// card it has open: verdicts sent here go into the window's memory, and only the window's
    /// save writes them. Also the review keys: A accept, R reject, F fix, U not checked, N next.
    /// </summary>
    public partial class MainWindow
    {
        private bool _reviewKeysHooked;

        /// <summary>
        /// The review as text: card file, unsaved changes, review on, kind shown, the box picked
        /// and the counts (the <see cref="WindowTopics.ReviewState"/> answer).
        /// </summary>
        /// <returns>
        /// One fact per line.
        /// </returns>
        public string ReviewStateText()
        {
            StringBuilder sb = new();
            sb.Append("card file: ").Append(_session?.SheetPath ?? "").Append('\n');
            sb.Append("unsaved changes: ").Append(_session != null && _session.Editor.Modified ? "yes" : "no").Append('\n');
            sb.Append("view: ").Append(_view).Append('\n');
            sb.Append("review: ").Append(ReviewOn ? "on" : "off").Append('\n');
            sb.Append("kind shown: ").Append(ReviewKindFilter.SelectedItem as string ?? KindAll).Append('\n');
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            sb.Append("picked: ").Append(_reviewPicked > 0 && boxes != null && _reviewPicked <= boxes.Count
                ? DescribeLine(_reviewPicked, boxes[_reviewPicked - 1]) : "none").Append('\n');
            if (_session != null)
            {
                sb.Append("counts: ").Append(ReviewBoxes.Summary(_session.Editor.Root)).Append('\n');
                sb.Append("chip: ").Append(ReviewBoxes.Summary(_session.Editor.Root, ReviewBoxes.KindChip)).Append('\n');
                sb.Append("gate: ").Append(ReviewBoxes.Summary(_session.Editor.Root, ReviewBoxes.KindGate)).Append('\n');
                sb.Append("training: ").Append(ReviewBoxes.TrainingLine(_session.Editor.Root).Replace("\n", "; ", StringComparison.Ordinal)).Append('\n');
                // the board photo under Chip info: its caption and the piece it is zoomed to, in photo pixels
                if (ReviewPhotoBox.IsVisible)
                    sb.Append("photo: ").Append(ReviewPhotoText.Text).Append(ReviewPhotoView.IsVisible ? " [zoomed to " + (int)_reviewPhotoRect.Width + " x " + (int)_reviewPhotoRect.Height + " px at " + (int)_reviewPhotoRect.X + "," + (int)_reviewPhotoRect.Y + "]" : "").Append('\n');
            }
            return sb.ToString();
        }

        /// <summary>
        /// Picks the next box that is not checked among the boxes the list shows, after the one
        /// picked (round to the start).
        /// </summary>
        /// <returns>
        /// The box picked (1 = first), or 0 when every box in the list is checked.
        /// </returns>
        public int PickNextUnchecked()
        {
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            if (boxes == null || _reviewRows.Count == 0)
                return 0;
            int start = _reviewRows.IndexOf(_reviewPicked);
            for (int k = 1; k <= _reviewRows.Count; k++)
            {
                int row = (start + k + _reviewRows.Count) % _reviewRows.Count;
                int index = _reviewRows[row];
                if (ReviewBoxes.Waits(boxes[index - 1]))
                {
                    PickReviewBox(index);
                    return index;
                }
            }
            return 0;
        }

        /// <summary>
        /// Saves the open card file to the file it came from.
        /// </summary>
        /// <returns>
        /// Null when it was saved, else why not.
        /// </returns>
        public string? SaveCard()
        {
            if (_session?.SheetPath == null)
                return "No card file is open.";
            try
            {
                _session.SaveAs(_session.SheetPath);
            }
            catch (Exception ex) when (ex is IOException || ex is UnauthorizedAccessException || ex is SheetEditException)
            {
                StatusText.Text = "Could not save " + _session.SheetPath + ": " + ex.Message;
                ShowEditState();
                return StatusText.Text;
            }
            StatusText.Text = "Saved " + _session.SheetPath;
            ShowEditState();
            return null;
        }

        // the control topics; null for a topic that is not one of them
        private WindowReply? AnswerControl(string topic, string argument)
        {
            switch (topic)
            {
                case WindowTopics.Open:
                    return ControlOpen(argument);
                case WindowTopics.Original:
                    return ControlOriginal(argument);
                case WindowTopics.Review:
                    return ControlReview(argument);
                case WindowTopics.ReviewKind:
                    return ControlKind(argument);
                case WindowTopics.ReviewPick:
                    return ControlPick(argument);
                case WindowTopics.ReviewSet:
                    return ControlSet(argument);
                case WindowTopics.ReviewAdd:
                    return ControlAdd(argument);
                case WindowTopics.ReviewState:
                    return WindowReply.FromText(ReviewStateText());
                case WindowTopics.UiCommands:
                    return WindowReply.FromText(CommandListText());
                case WindowTopics.PhotoChipsFind:
                    return ControlFindChips(argument);
                case WindowTopics.PhotoCheck:
                    return ControlPhotoCheck(argument);
                case WindowTopics.PinChecks:
                    return ControlPinChecks();
                case WindowTopics.UiRun:
                    {
                        string? why = RunCommand(argument.Trim());
                        return why == null ? WindowReply.FromText("Ran " + argument.Trim() + ".") : WindowReply.FromError(why);
                    }
                case WindowTopics.Save:
                    {
                        string? why = SaveCard();
                        return why == null ? WindowReply.FromText("Saved " + _session!.SheetPath + ".\n" + ReviewStateText()) : WindowReply.FromError(why);
                    }
                default:
                    return null;
            }
        }

        private WindowReply ControlOpen(string path)
        {
            if (path.Length == 0)
                return WindowReply.FromError("open needs the card file's path.");
            if (!File.Exists(path))
                return WindowReply.FromError("There is no file " + path + ".");
            if (_session != null && _session.Editor.Modified)
                return WindowReply.FromError("The window has unsaved changes in " + (_session.SheetPath ?? "a new sheet") + ". Save them first (save_sheet), or close them in the window.");
            try
            {
                OpenSheet(path);
            }
            catch (Exception ex) when (ex is IOException || ex is UnauthorizedAccessException || ex is NetlistException || ex is System.Text.Json.JsonException)
            {
                return WindowReply.FromError("Could not open " + path + ": " + ex.Message);
            }
            return WindowReply.FromText("Opened " + path + ".\n" + ReviewStateText());
        }

        private WindowReply ControlOriginal(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            ShowView(ViewOriginal);
            if (argument.Length > 0)
            {
                if (!int.TryParse(argument, NumberStyles.Integer, CultureInfo.InvariantCulture, out int page) || page < 1 || page > PagePicker.ItemCount)
                    return WindowReply.FromError("The page is a number from 1 to " + PagePicker.ItemCount.ToString(CultureInfo.InvariantCulture) + ", not '" + argument + "'.");
                PagePicker.SelectedIndex = page - 1;
            }
            RefreshState();
            return WindowReply.FromText("Showing " + State.ViewText + ".\n");
        }

        private WindowReply ControlReview(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            bool on = argument.Trim().ToLowerInvariant() switch
            {
                "on" or "" => true,
                "off" => false,
                _ => throw new ArgumentException("review takes on or off, not '" + argument + "'."),
            };
            if (on)
                ShowView(ViewOriginal);
            ShowReview(on);
            return WindowReply.FromText(ReviewStateText());
        }

        private WindowReply ControlKind(string argument)
        {
            string k = argument.Trim().ToLowerInvariant();
            if (k != ReviewBoxes.KindChip && k != ReviewBoxes.KindGate && k != ReviewBoxes.KindPin && k != ReviewBoxes.KindCode && k != "settle" && k != "all" && k.Length > 0)
                return WindowReply.FromError("The kind is chip, gate, pin, code, settle (the pin numbers and codes that wait for a person) or all, not '" + argument + "'.");
            FilterReviewKind(k == "settle" ? KindSettle : k == "all" || k.Length == 0 ? null : k);
            return WindowReply.FromText(ReviewStateText());
        }

        private WindowReply ControlPick(string argument)
        {
            if (!ReviewOn)
                return WindowReply.FromError("The box review is not on (review on first).");
            string a = argument.Trim().ToLowerInvariant();
            if (a == "next" || a.Length == 0)
            {
                if (PickNextUnchecked() == 0)
                    return WindowReply.FromText("Every box in the list is checked.\n" + ReviewStateText());
                return WindowReply.FromText(ReviewStateText());
            }
            int count = _session!.Editor.Root.ReviewBoxes?.Count ?? 0;
            if (!int.TryParse(a, NumberStyles.Integer, CultureInfo.InvariantCulture, out int index) || index < 1 || index > count)
                return WindowReply.FromError("The box is a number from 1 to " + count.ToString(CultureInfo.InvariantCulture) + ", or next; not '" + argument + "'.");
            PickReviewBox(index);
            return WindowReply.FromText(ReviewStateText());
        }

        // lines key=value: box, state, comment (empty or missing keeps, '-' removes), x, y, width, height
        // runs the chip finder on one component-side photo (shown on the PCB front view, so its board
        // corners are the ones the view uses) and stores the chips found with their position codes
        private WindowReply ControlFindChips(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            Netlist n = _session.Editor.Root;
            if (!int.TryParse(argument.Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, out int photo) || n.Photos == null || photo < 1 || photo > n.Photos.Count)
                return WindowReply.FromError("Give a photo number from 1 to " + (n.Photos?.Count ?? 0).ToString(CultureInfo.InvariantCulture) + ".");
            if (n.Photos[photo - 1].Side != BoardSide.Component)
                return WindowReply.FromError("Photo " + photo.ToString(CultureInfo.InvariantCulture) + " is of the solder side; chips stand on the component side.");
            List<int> mine = PhotosOf(n, BoardSide.Component);
            PickPhoto(BoardSide.Component, mine.IndexOf(photo - 1));
            if (FrontView.Bitmap == null || _frontCorners == null)
                return WindowReply.FromError("The photo cannot be read: " + FrontView.EmptyText);
            List<Controls.FindMark> marks = ChipMarks(n.Photos[photo - 1].File, FrontView.Bitmap, _frontCorners, _frontScale, "", fresh: true);
            List<PhotoChip> found = new();
            for (int i = 0; i < marks.Count; i++)
            {
                found.Add(new PhotoChip
                {
                    X = (int)marks[i].X,
                    Y = (int)marks[i].Y,
                    Width = (int)marks[i].Width,
                    Height = (int)marks[i].Height,
                    Code = marks[i].Label.Length == 0 ? null : marks[i].Label,
                    Cells = CellsUnder(marks[i].X, marks[i].Y, marks[i].Width, marks[i].Height),
                });
            }
            int stored;
            try
            {
                stored = _session.Editor.StorePhotoChips(photo - 1, found);
            }
            catch (SheetEditException ex)
            {
                return WindowReply.FromError(ex.Message);
            }
            RefreshPcb();
            return WindowReply.FromText("Found " + found.Count.ToString(CultureInfo.InvariantCulture) + " chips on photo " + photo.ToString(CultureInfo.InvariantCulture)
                + " with " + ChipFinderUsed + " (board outline " + _frontCornersFrom + "); stored " + stored.ToString(CultureInfo.InvariantCulture) + " not checked, "
                + ((n.Photos[photo - 1].Chips?.Count ?? 0) - stored).ToString(CultureInfo.InvariantCulture) + " already decided kept.");
        }

        // the pin number checks on the open card, as the command line's pin-checks, but in the window's
        // memory with one undo step; the person sees the questions on the pin boxes at once
        private WindowReply ControlPinChecks()
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            List<string> lines;
            try
            {
                lines = _session.Editor.AskPinQuestions();
            }
            catch (SheetEditException ex)
            {
                return WindowReply.FromError(ex.Message);
            }
            if (lines.Count == 0)
                return WindowReply.FromText("No new questions.\n");
            // as after a verdict (StoreReview): unsaved mark, the review list with the new questions, the page
            ShowEditState();
            FillReviewList();
            if (ReviewOn)
                ShowReading();
            StringBuilder sb = new();
            for (int i = 0; i < lines.Count; i++)
                sb.Append(lines[i]).Append('\n');
            sb.Append(lines.Count.ToString(CultureInfo.InvariantCulture)).Append(" question(s) on pin number boxes; not saved (save with save_sheet or File > Save).\n");
            return WindowReply.FromText(sb.ToString());
        }

        // the photo check driven from outside: shows the PCB front, then steps to the next chip not
        // checked or picks one; replies with the state and the picked chip against the drawing
        private WindowReply ControlPhotoCheck(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            if (_view != ViewFront)
                ShowView(ViewFront);
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (photo == null)
                return WindowReply.FromError("This card has no component-side photo.");
            string[] words = argument.Trim().Split(' ', StringSplitOptions.RemoveEmptyEntries);
            string action = words.Length == 0 ? "state" : words[0].ToLowerInvariant();
            int count = photo.Chips?.Count ?? 0;
            if (action == "next")
            {
                NextPhotoChip();
                ZoomToPhotoChip();
            }
            else if (action == "pick")
            {
                if (words.Length < 2 || !int.TryParse(words[1], NumberStyles.Integer, CultureInfo.InvariantCulture, out int k) || k < 1 || k > count)
                    return WindowReply.FromError("pick takes a chip number from 1 to " + count.ToString(CultureInfo.InvariantCulture) + ".");
                PickPhotoChip(k - 1);
                ZoomToPhotoChip();
            }
            else if (action != "state")
            {
                return WindowReply.FromError("The action is state, next or pick N.");
            }
            System.Text.StringBuilder sb = new();
            sb.Append("photo: ").Append((index + 1).ToString(CultureInfo.InvariantCulture)).Append(' ').Append(photo.File).Append('\n');
            sb.Append("summary: ").Append(PhotoCheckSummary.Text).Append('\n');
            if (_photoChipPicked < 0)
            {
                sb.Append("picked: none\n");
            }
            else
            {
                List<PhotoCheckRow> rows = PhotoCheck.Compare(_session.Editor.Root, index, _session.Editor.Catalog);
                sb.Append("picked: ").Append(PhotoCheck.Line(rows[_photoChipPicked])).Append('\n');
                sb.Append("type field: ").Append(PhotoChipType.Text).Append(", code field: ").Append(PhotoChipCode.Text).Append('\n');
            }
            return WindowReply.FromText(sb.ToString());
        }

        // the board cells a box on the front photo covers: the cells under two points a fifth in
        // from its top-left and bottom-right corners (so the pins at its edge, which reach into the
        // next column, do not count), in ND's code form; null without a board grid
        private string? CellsUnder(double x, double y, double w, double h)
        {
            if (_pcbTemplate == null || _session == null || _frontCorners == null)
                return null;
            GridPoint a = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(x + (w / 5), y + (h / 5)));
            GridPoint b = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(x + (w * 4 / 5), y + (h * 4 / 5)));
            return PhotoCheck.CellsOf(PhotoCut.CodeAt(_pcbTemplate, _session.Editor.Root.Pcb, a), PhotoCut.CodeAt(_pcbTemplate, _session.Editor.Root.Pcb, b));
        }

        private WindowReply ControlSet(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            Dictionary<string, string> v = new(StringComparer.Ordinal);
            string[] lines = argument.Split('\n');
            for (int i = 0; i < lines.Length; i++)
            {
                int eq = lines[i].IndexOf('=');
                if (eq > 0)
                    v[lines[i].Substring(0, eq).Trim()] = lines[i].Substring(eq + 1).Trim();
            }
            int count = _session.Editor.Root.ReviewBoxes?.Count ?? 0;
            if (!v.TryGetValue("box", out string? bt) || !int.TryParse(bt, NumberStyles.Integer, CultureInfo.InvariantCulture, out int index) || index < 1 || index > count)
                return WindowReply.FromError("box= is a number from 1 to " + count.ToString(CultureInfo.InvariantCulture) + ".");
            if (!v.TryGetValue("state", out string? st) || !ReviewBoxes.TryParse(st, out ReviewState state))
                return WindowReply.FromError("state= is accepted, rejected, fixed or not-checked.");
            ReviewRect? box = null;
            if (state == ReviewState.Fixed)
            {
                box = new ReviewRect { X = Num(v, "x"), Y = Num(v, "y"), Width = Num(v, "width"), Height = Num(v, "height") };
                if (!(box.Width > 0) || !(box.Height > 0))
                    return WindowReply.FromError("A fixed box needs x=, y=, width= and height= in page pixels, width and height above 0.");
            }
            // the verdict goes in through the window's own steps, with the comment field set
            ShowView(ViewOriginal);
            if (!ReviewOn)
                ShowReview(true);
            PickReviewBox(index);
            if (v.TryGetValue("comment", out string? c) && c.Length > 0)
                ReviewComment.Text = c == "-" ? "" : c;
            if (v.TryGetValue("text", out string? tx) && tx.Length > 0)
                ReviewText.Text = tx;
            // a chip or gate box: a code or type given is put in the fields ('-' empties one)
            if (v.TryGetValue("code", out string? cd) && cd.Length > 0)
                ReviewCode.Text = cd == "-" ? "" : cd;
            if (v.TryGetValue("type", out string? ty) && ty.Length > 0)
                ReviewType.Text = ty == "-" ? "" : ty;
            bool done = box != null ? FixPickedReviewBox(box) : SetPickedReview(state);
            if (!done)
                return WindowReply.FromError(ReadStatus.Text ?? "The verdict was not stored.");
            return WindowReply.FromText(string.Create(CultureInfo.InvariantCulture, $"Box {index} is {ReviewBoxes.Word(state)} in the window (not saved yet: save_sheet).\n") + ReviewStateText());
        }

        // lines key=value: source, kind, comment, x, y, width, height
        private WindowReply ControlAdd(string argument)
        {
            if (_session == null)
                return WindowReply.FromError("No card is open.");
            Dictionary<string, string> v = new(StringComparer.Ordinal);
            string[] lines = argument.Split('\n');
            for (int i = 0; i < lines.Length; i++)
            {
                int eq = lines[i].IndexOf('=');
                if (eq > 0)
                    v[lines[i].Substring(0, eq).Trim()] = lines[i].Substring(eq + 1).Trim();
            }
            string kind = v.TryGetValue("kind", out string? k) ? k : "";
            if (kind != ReviewBoxes.KindChip && kind != ReviewBoxes.KindGate && !ReviewBoxes.IsText(kind))
                return WindowReply.FromError("kind= is chip, gate, pin or code.");
            ShowView(ViewOriginal);
            int source = (int)Num(v, "source");
            if (source < 1 || source > PagePicker.ItemCount)
                return WindowReply.FromError("source= is a number from 1 to " + PagePicker.ItemCount.ToString(CultureInfo.InvariantCulture) + ".");
            PagePicker.SelectedIndex = source - 1;
            if (!ReviewOn)
                ShowReview(true);
            if (ReviewBoxes.IsText(kind) != ShowsText)
                FilterReviewKind(ReviewBoxes.IsText(kind) ? KindSettle : null);
            ReviewComment.Text = v.TryGetValue("comment", out string? c) ? c : "";
            int index = AddReviewBox(kind, new ReviewRect { X = Num(v, "x"), Y = Num(v, "y"), Width = Num(v, "width"), Height = Num(v, "height") });
            if (index == 0)
                return WindowReply.FromError(ReadStatus.Text ?? "The box was not added.");
            return WindowReply.FromText(string.Create(CultureInfo.InvariantCulture, $"Box {index} is added in the window (not saved yet: save_sheet).\n") + ReviewStateText());
        }

        private static double Num(Dictionary<string, string> v, string key)
            => v.TryGetValue(key, out string? s) && double.TryParse(s, NumberStyles.Float, CultureInfo.InvariantCulture, out double d) ? d : 0;

        // the review keys work while the review is on and no text field has the keyboard
        private void HookReviewKeys()
        {
            if (_reviewKeysHooked)
                return;
            _reviewKeysHooked = true;
            AddHandler(KeyDownEvent, OnReviewKey, RoutingStrategies.Tunnel);
            // any other button ends Fix (after the button has done its own step)
            AddHandler(Button.ClickEvent, OnAnyButtonClick, RoutingStrategies.Bubble);
        }

        private void OnReviewKey(object? sender, KeyEventArgs e)
        {
            if (!ReviewOn || e.KeyModifiers != KeyModifiers.None || e.Source is TextBox)
                return;
            switch (e.Key)
            {
                case Key.A:
                    AcceptPicked();
                    break;
                case Key.R:
                    SetPickedReview(ReviewState.Rejected);
                    break;
                case Key.U:
                    SetPickedReview(ReviewState.NotChecked);
                    break;
                case Key.F:
                    ArmReviewFix();
                    break;
                case Key.C:
                    ArmReviewAdd(ReviewBoxes.KindChip);
                    break;
                case Key.G:
                    ArmReviewAdd(ReviewBoxes.KindGate);
                    break;
                case Key.P:
                    ArmReviewAdd(ReviewBoxes.KindPin);
                    break;
                case Key.K:
                    ArmReviewAdd(ReviewBoxes.KindCode);
                    break;
                // 1, 2, 3: take the type network's first, second or third guess
                case Key.D1:
                case Key.D2:
                case Key.D3:
                    {
                        int g = e.Key - Key.D1;
                        if (g >= TypeGuesses.Count)
                            return;
                        TakeType(TypeGuesses[g]);
                    }
                    break;
                case Key.N:
                    if (PickNextUnchecked() == 0)
                        ReadStatus.Text = "Every box in the list is checked.";
                    break;
                case Key.Escape:
                    if (!_reviewFixArmed)
                        return;
                    EndReviewFix();
                    ReadStatus.Text = "Fix ended.";
                    break;
                default:
                    return;
            }
            e.Handled = true;
        }
    }
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using System.Text.RegularExpressions;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What a person said about a box the chip finder put on an original page
    /// (docs/CARD-LIBRARY.md, "Checking the chip boxes").
    /// </summary>
    public enum ReviewState
    {
        /// <summary>
        /// Nobody has looked at the box yet.
        /// </summary>
        NotChecked,

        /// <summary>
        /// The box is right: it holds one chip, edge to edge.
        /// </summary>
        Accepted,

        /// <summary>
        /// The box is wrong: there is no chip there, or it is not one chip.
        /// </summary>
        Rejected,

        /// <summary>
        /// There is a chip, but the box was moved or sized by hand; the finder's own box is kept
        /// in <see cref="ReviewBox.Found"/>.
        /// </summary>
        Fixed,

        /// <summary>
        /// A person drew the box where the finder marked nothing: there is a chip or a gate there
        /// that it missed.
        /// </summary>
        Added,
    }

    /// <summary>
    /// A box in page pixels.
    /// </summary>
    public sealed class ReviewRect
    {
        /// <summary>
        /// Left edge in pixels of the source picture.
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// Top edge in pixels.
        /// </summary>
        public double Y { get; set; }

        /// <summary>
        /// Width in pixels.
        /// </summary>
        public double Width { get; set; }

        /// <summary>
        /// Height in pixels.
        /// </summary>
        public double Height { get; set; }
    }

    /// <summary>
    /// One box the chip finder marked on an original page, with what a person said about it
    /// (<c>reviewBoxes[]</c> in the card file). It is kept apart from the symbol boxes: it names
    /// no part and never changes what is connected. Once checked, the boxes are training data
    /// for the finder.
    /// </summary>
    public sealed class ReviewBox
    {
        /// <summary>
        /// The original page the box is on: its place in the card's <c>sources</c>, 1 = first.
        /// </summary>
        public int Source { get; set; }

        /// <summary>
        /// Left edge in pixels of the source picture, as the box is now (the fixed box when
        /// <see cref="State"/> is <see cref="ReviewState.Fixed"/>).
        /// </summary>
        public double X { get; set; }

        /// <summary>
        /// Top edge in pixels.
        /// </summary>
        public double Y { get; set; }

        /// <summary>
        /// Width in pixels.
        /// </summary>
        public double Width { get; set; }

        /// <summary>
        /// Height in pixels.
        /// </summary>
        public double Height { get; set; }

        /// <summary>
        /// What the finder says is in the box: <c>chip</c> (a whole chip drawn as one box) or
        /// <c>gate</c> (one gate symbol, such as a NAND or an inverter).
        /// </summary>
        public string Kind { get; set; } = "";

        /// <summary>
        /// For a <c>gate</c> box: the gate symbol the finder says it is (<c>nand</c>, <c>not</c>,
        /// <c>and-or-invert</c> ...), or null. Always null for a chip box.
        /// </summary>
        public string? Gate { get; set; }

        /// <summary>
        /// The position code the finder read beside the box (<c>13D</c>), or null when none was read.
        /// </summary>
        public string? Code { get; set; }

        /// <summary>
        /// The chip type the finder or a reader read and matched in the catalogue (<c>74157</c>), or null.
        /// </summary>
        public string? Type { get; set; }

        /// <summary>
        /// Gets or sets, on a <c>chip</c> or <c>gate</c> box, who read its code and type and when
        /// (<c>by eye at 1200 dpi, 2026-12-09</c>); null when the finder that drew the box read them.
        /// </summary>
        public string? ReadBy { get; set; }

        /// <summary>
        /// How sure the finder was, 0..1.
        /// </summary>
        public double Score { get; set; }

        /// <summary>
        /// The finder that made the box and when (<c>det-L3, 2026-11-29</c>).
        /// </summary>
        public string? Finder { get; set; }

        /// <summary>
        /// What a person said about the box.
        /// </summary>
        public ReviewState State { get; set; }

        /// <summary>
        /// The person's comment (what is wrong), or null.
        /// </summary>
        public string? Comment { get; set; }

        /// <summary>
        /// Gets or sets who gave the box its state when it was not a person in the app, and when
        /// (<c>an AI session, 2026-12-26</c>); null for a person's check and for a box not checked.
        /// </summary>
        /// <remarks>
        /// Such a check counts like a person's (owner's decision 2026-12-26), and the mark lets it
        /// be told apart, left out of a training round (<see cref="ReviewExport.Run"/>) or looked
        /// over later. A person who sets the box's state in the app takes the mark away.
        /// </remarks>
        public string? CheckedBy { get; set; }

        /// <summary>
        /// The finder's own box, kept when the box was fixed by hand; null otherwise.
        /// </summary>
        public ReviewRect? Found { get; set; }

        /// <summary>
        /// Gets or sets, for a <c>pin</c> or <c>code</c> box, the text in it (<c>13</c>, <c>5E</c>).
        /// </summary>
        public string? Text { get; set; }

        /// <summary>
        /// Gets or sets, for a <c>pin</c> or <c>code</c> box, why a person must look at it; null when
        /// both readers gave the same text and no rule speaks against it (which is not a person's check).
        /// </summary>
        public string? Ask { get; set; }

        /// <summary>
        /// Gets or sets, for a <c>pin</c> box, the text both readers read on the line at the pin: a supply
        /// (<c>GND</c>, <c>+5V</c>, <c>H</c>) or a signal name; null when none was read or the readers differed.
        /// </summary>
        /// <remarks>
        /// The role pass (<see cref="PinOwners.AskFromRoles"/>) compares it with the pin's role in the chip file:
        /// a supply on an output, ground on a supply pin, or a signal name on a supply pin points at a misread
        /// pin number.
        /// </remarks>
        public string? Label { get; set; }
    }

    /// <summary>
    /// The checks and changes of the review boxes of a card (<see cref="Netlist.ReviewBoxes"/>).
    /// </summary>
    public static class ReviewBoxes
    {
        /// <summary>
        /// The kind of a box round a whole chip.
        /// </summary>
        public const string KindChip = "chip";

        /// <summary>
        /// Who checks a box through the MCP tools when the caller does not say (<see cref="Stamp"/>).
        /// </summary>
        public const string ByAiSession = "an AI session";

        /// <summary>
        /// The word for a person's own check: it leaves no mark.
        /// </summary>
        public const string ByPerson = "a person";

        /// <summary>
        /// The kind of a box round a pin number.
        /// </summary>
        public const string KindPin = "pin";

        /// <summary>
        /// The kind of a box round a board position code.
        /// </summary>
        public const string KindCode = "code";

        /// <summary>
        /// The kind of a box round one gate symbol.
        /// </summary>
        public const string KindGate = "gate";

        /// <summary>
        /// The file word for a state (<c>not-checked</c>, <c>accepted</c>, <c>rejected</c>,
        /// <c>fixed</c>).
        /// </summary>
        /// <param name="state">
        /// The state.
        /// </param>
        /// <returns>
        /// The word.
        /// </returns>
        public static string Word(ReviewState state) => state switch
        {
            ReviewState.Accepted => "accepted",
            ReviewState.Rejected => "rejected",
            ReviewState.Fixed => "fixed",
            ReviewState.Added => "added",
            _ => "not-checked",
        };

        /// <summary>
        /// Reads a state from its file word.
        /// </summary>
        /// <param name="word">
        /// <c>not-checked</c>, <c>accepted</c>, <c>rejected</c> or <c>fixed</c>.
        /// </param>
        /// <param name="state">
        /// Gets the state.
        /// </param>
        /// <returns>
        /// True when the word is one of the four.
        /// </returns>
        public static bool TryParse(string? word, out ReviewState state)
        {
            switch ((word ?? "").Trim().ToLowerInvariant())
            {
                case "not-checked":
                    state = ReviewState.NotChecked;
                    return true;
                case "accepted":
                    state = ReviewState.Accepted;
                    return true;
                case "rejected":
                    state = ReviewState.Rejected;
                    return true;
                case "fixed":
                    state = ReviewState.Fixed;
                    return true;
                case "added":
                    state = ReviewState.Added;
                    return true;
                default:
                    state = ReviewState.NotChecked;
                    return false;
            }
        }

        /// <summary>
        /// True for the kinds whose box holds a text: pin number and position code.
        /// </summary>
        /// <param name="kind">
        /// The kind.
        /// </param>
        /// <returns>
        /// True for <c>pin</c> and <c>code</c>.
        /// </returns>
        public static bool IsText(string kind) => kind == KindPin || kind == KindCode;

        /// <summary>
        /// True when a person still has to look at a box: not checked, and for a pin number or a
        /// position code only when the readers did not settle it.
        /// </summary>
        /// <param name="b">
        /// The box.
        /// </param>
        /// <returns>
        /// True when it waits for a person.
        /// </returns>
        public static bool Waits(ReviewBox b) => b.State == ReviewState.NotChecked && (!IsText(b.Kind) || b.Ask != null);

        /// <summary>
        /// True when a text can stand in a box of a kind: a pin number 1-99, a position code such as
        /// 5E, 4-5CD or 7-8C-D (the way ND writes a chip over two rows, as FORMAT.md allows for a part).
        /// </summary>
        /// <param name="kind">
        /// <c>pin</c> or <c>code</c>.
        /// </param>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// True when it can.
        /// </returns>
        public static bool IsTextOf(string kind, string? text)
            => text != null && Regex.IsMatch(text, kind == KindPin ? "^[1-9][0-9]?$" : "^[1-9][0-9]?(-[1-9][0-9]?)?[A-HJ](-?[A-HJ])?$");

        /// <summary>
        /// Stores the text a person read in a pin or code box; done with the verdict.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The box is no pin or code box, or the text can not stand in it.
        /// </exception>
        public static void SetText(Netlist n, int index, string text)
        {
            int count = n.ReviewBoxes?.Count ?? 0;
            if (index < 1 || index > count || !IsText(n.ReviewBoxes![index - 1].Kind))
                throw new ArgumentException("Only a pin or code box has a text.", nameof(index));
            string t = text.Trim().ToUpperInvariant();
            if (!IsTextOf(n.ReviewBoxes[index - 1].Kind, t))
                throw new ArgumentException("'" + text + "' is not a " + (n.ReviewBoxes[index - 1].Kind == KindPin ? "pin number (1-99)." : "position code (such as 5E or 4-5CD)."), nameof(text));
            n.ReviewBoxes[index - 1].Text = t;
        }

        /// <summary>
        /// Sets the position code and the chip type read at a chip or gate box.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        /// <param name="code">
        /// The position code (<c>13D</c>); null keeps the one there, empty removes it.
        /// </param>
        /// <param name="type">
        /// The catalogue chip type (<c>74LS165</c>), already checked against the catalogue; null keeps
        /// the one there, empty removes it.
        /// </param>
        /// <param name="readBy">
        /// Who read them and when; null keeps the one there.
        /// </param>
        /// <param name="ask">
        /// Why a person must look at the reading; null when the readers agreed.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The box is not a chip or gate box, or the code is not a position code.
        /// </exception>
        public static void SetReading(Netlist n, int index, string? code, string? type, string? readBy, string? ask)
        {
            int count = n.ReviewBoxes?.Count ?? 0;
            if (index < 1 || index > count || IsText(n.ReviewBoxes![index - 1].Kind))
                throw new ArgumentException("Only a chip or gate box has a code and a type.", nameof(index));
            ReviewBox b = n.ReviewBoxes[index - 1];
            if (code != null)
            {
                string c = code.Trim().ToUpperInvariant();
                if (c.Length > 0 && !IsTextOf(KindCode, c))
                    throw new ArgumentException("'" + code + "' is not a position code (such as 5E or 4-5CD).", nameof(code));
                b.Code = c.Length > 0 ? c : null;
            }
            if (type != null)
                b.Type = type.Trim().Length > 0 ? type.Trim() : null;
            if (readBy != null)
                b.ReadBy = readBy;
            b.Ask = ask;
        }

        /// <summary>
        /// The mark stored as <see cref="ReviewBox.CheckedBy"/> for a check by <paramref name="who"/>.
        /// </summary>
        /// <param name="who">
        /// Who checks: <see cref="ByPerson"/>, nothing, or another name such as <see cref="ByAiSession"/>.
        /// </param>
        /// <param name="day">
        /// The day of the check.
        /// </param>
        /// <returns>
        /// Null for a person (no mark), else the name and the day: <c>an AI session, 2026-12-26</c>.
        /// </returns>
        public static string? Stamp(string? who, DateTimeOffset day)
        {
            string w = (who ?? "").Replace('\n', ' ').Trim();
            if (w.Length == 0 || w.StartsWith(ByPerson, StringComparison.OrdinalIgnoreCase))
                return null;
            return w + ", " + day.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        }

        /// <summary>
        /// Checks the review boxes of a card: each names a source page the card has, has a width
        /// and height above 0, a kind, a score from 0 to 1, and keeps the finder's own box
        /// exactly when it was fixed.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <exception cref="NetlistException">
        /// A box breaks one of the rules.
        /// </exception>
        public static void Check(Netlist n)
        {
            if (n.ReviewBoxes == null)
                return;
            int sources = n.Sources?.Count ?? 0;
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                string where = "Review box " + (i + 1).ToString(CultureInfo.InvariantCulture);
                if (b.Source < 1 || b.Source > sources)
                    throw new NetlistException($"{where}: source {b.Source} does not exist; the card has {sources} source page(s).");
                if (!(b.Width > 0) || !(b.Height > 0))
                    throw new NetlistException(where + " needs a width and a height above 0.");
                if (b.Kind != KindChip && b.Kind != KindGate && !IsText(b.Kind))
                    throw new NetlistException(where + ": the kind is chip, gate, pin or code, not '" + b.Kind + "'.");
                if (!IsText(b.Kind) && b.Text != null)
                    throw new NetlistException(where + " has a text but is not a pin or code box.");
                // a pin box has a code and type too: the chip it stands at (pin-owners); who read
                // them belongs to a chip or gate box's own reading only
                if (IsText(b.Kind) && b.ReadBy != null)
                    throw new NetlistException(where + " is a " + b.Kind + " box: only a chip or gate box says who read its code and type.");
                if (b.Code != null && !IsTextOf(KindCode, b.Code))
                    throw new NetlistException(where + ": '" + b.Code + "' is not a position code (such as 5E or 4-5CD).");
                if (IsText(b.Kind) && b.State == ReviewState.Accepted && !IsTextOf(b.Kind, b.Text))
                    throw new NetlistException(where + " is accepted but its text is not a " + b.Kind + ".");
                if (b.Gate != null && b.Kind != KindGate)
                    throw new NetlistException(where + " names a gate symbol but is not a gate box.");
                if (b.Score < 0 || b.Score > 1)
                    throw new NetlistException(where + ": the score is from 0 to 1.");
                if (b.State == ReviewState.Fixed && b.Found == null)
                    throw new NetlistException(where + " is fixed but does not keep the finder's own box (found).");
                if (b.State != ReviewState.Fixed && b.Found != null)
                    throw new NetlistException(where + " keeps a found box but is not fixed.");
                if (b.Found != null && (!(b.Found.Width > 0) || !(b.Found.Height > 0)))
                    throw new NetlistException(where + ": the found box needs a width and a height above 0.");
                if (b.CheckedBy != null && b.State == ReviewState.NotChecked)
                    throw new NetlistException(where + " says who checked it (checkedBy) but is not checked.");
            }
        }

        /// <summary>
        /// Sets what a person said about a box. Fixing gives the new box; the finder's own box is
        /// kept the first time. Accepting or rejecting a fixed box puts the finder's box back.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        /// <param name="state">
        /// The new state.
        /// </param>
        /// <param name="comment">
        /// The comment, null to keep the one there, empty to remove it.
        /// </param>
        /// <param name="box">
        /// For <see cref="ReviewState.Fixed"/>: the box as it should be; else null.
        /// </param>
        /// <param name="checkedBy">
        /// The mark for a check that is not a person's (<see cref="Stamp"/>), or null for a person:
        /// stored as <see cref="ReviewBox.CheckedBy"/>, so a person's check takes an older mark away.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The box does not exist, or a fix has no box (or a box with no size).
        /// </exception>
        public static void Set(Netlist n, int index, ReviewState state, string? comment, ReviewRect? box, string? checkedBy = null)
        {
            int count = n.ReviewBoxes?.Count ?? 0;
            if (index < 1 || index > count)
                throw new ArgumentException($"Review box {index} does not exist; the card has {count}.", nameof(index));
            ReviewBox b = n.ReviewBoxes![index - 1];
            if (b.State == ReviewState.Added)
            {
                SetAdded(n, index, state, comment, box, checkedBy);
                return;
            }
            if (state == ReviewState.Added)
                throw new ArgumentException("A box the finder made cannot become added; add a new box instead.", nameof(state));
            if (state == ReviewState.Fixed)
            {
                if (box == null || !(box.Width > 0) || !(box.Height > 0))
                    throw new ArgumentException("A fixed box needs the new box, with a width and a height above 0.", nameof(box));
                b.Found ??= new ReviewRect { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height };
                b.X = box.X;
                b.Y = box.Y;
                b.Width = box.Width;
                b.Height = box.Height;
            }
            else if (b.Found != null)
            {
                // the hand-made box is dropped: the verdict is about the finder's own box
                b.X = b.Found.X;
                b.Y = b.Found.Y;
                b.Width = b.Found.Width;
                b.Height = b.Found.Height;
                b.Found = null;
            }
            b.State = state;
            b.CheckedBy = state == ReviewState.NotChecked ? null : checkedBy;
            if (comment != null)
                b.Comment = comment.Trim().Length == 0 ? null : comment.Trim();
        }

        /// <summary>
        /// Counts the boxes in each state.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="kind">
        /// Only boxes of this kind (<c>chip</c> or <c>gate</c>), or null for all.
        /// </param>
        /// <returns>
        /// One line: <c>12 boxes (10 chip, 2 gate): 9 not checked, 2 accepted, 1 rejected, 0 fixed</c>;
        /// with a kind, <c>10 chip boxes: ...</c>.
        /// </returns>
        public static string Summary(Netlist n, string? kind = null)
        {
            int nc = 0, ac = 0, rj = 0, fx = 0, ad = 0, chips = 0, gates = 0, count = 0, marked = 0;
            List<ReviewBox> list = n.ReviewBoxes ?? new List<ReviewBox>();
            for (int i = 0; i < list.Count; i++)
            {
                // pin numbers and codes are counted on their own (kind given)
                if (kind != null ? list[i].Kind != kind : IsText(list[i].Kind))
                    continue;
                count++;
                if (list[i].Kind == KindGate)
                    gates++;
                else
                    chips++;
                if (list[i].CheckedBy != null)
                    marked++;
                switch (list[i].State)
                {
                    case ReviewState.Accepted:
                        ac++;
                        break;
                    case ReviewState.Rejected:
                        rj++;
                        break;
                    case ReviewState.Fixed:
                        fx++;
                        break;
                    case ReviewState.Added:
                        ad++;
                        break;
                    default:
                        nc++;
                        break;
                }
            }
            string head = kind != null
                ? string.Create(CultureInfo.InvariantCulture, $"{count} {kind} boxes")
                : string.Create(CultureInfo.InvariantCulture, $"{count} boxes ({chips} chip, {gates} gate)");
            return string.Create(CultureInfo.InvariantCulture, $"{head}: {nc} not checked, {ac} accepted, {rj} rejected, {fx} fixed{(ad > 0 ? string.Create(CultureInfo.InvariantCulture, $", {ad} added") : "")}{(marked > 0 ? string.Create(CultureInfo.InvariantCulture, $"; {marked} of the checked not by a person") : "")}");
        }

        /// <summary>
        /// Says, page by page, whether its chip boxes and its gate boxes count for the training of the box finder.
        /// </summary>
        /// <remarks>
        /// The export for training (docs/manual-verify.md, review_finish) takes a kind on a page only when every box of
        /// that kind on that page is checked; then every place without a box is taught as "nothing here". So a person
        /// sees how far each page is from counting, and is reminded to add missed chips or gates before the last verdict.
        /// </remarks>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// One line per page with boxes, such as "page 1: chip 3 of 20 left, gate counts for training", or an empty
        /// text when the card has no chip or gate boxes.
        /// </returns>
        public static string TrainingLine(Netlist n)
        {
            List<ReviewBox> list = n.ReviewBoxes ?? new List<ReviewBox>();
            int max = 0;
            for (int i = 0; i < list.Count; i++)
                max = Math.Max(max, list[i].Source);
            StringBuilder sb = new();
            for (int page = 1; page <= max; page++)
            {
                int chipAll = 0, chipLeft = 0, gateAll = 0, gateLeft = 0;
                for (int i = 0; i < list.Count; i++)
                {
                    ReviewBox b = list[i];
                    if (b.Source != page || IsText(b.Kind))
                        continue;
                    bool left = b.State == ReviewState.NotChecked;
                    if (b.Kind == KindGate)
                    {
                        gateAll++;
                        gateLeft += left ? 1 : 0;
                    }
                    else
                    {
                        chipAll++;
                        chipLeft += left ? 1 : 0;
                    }
                }
                if (chipAll + gateAll == 0)
                    continue;
                sb.Append(sb.Length == 0 ? "" : "\n").Append("page ").Append(page.ToString(CultureInfo.InvariantCulture)).Append(": ")
                    .Append(Part("chip", chipAll, chipLeft)).Append(", ").Append(Part("gate", gateAll, gateLeft));
            }
            return sb.ToString();
        }

        /// <summary>
        /// Adds a box a person drew where the finder marked nothing, at the end of the list, so
        /// the numbers of the other boxes do not change.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="kind">
        /// <c>chip</c>, <c>gate</c>, <c>pin</c> or <c>code</c>.
        /// </param>
        /// <param name="comment">
        /// A comment, or null; for a gate <c>kind: nor</c> names the gate symbol.
        /// </param>
        /// <param name="box">
        /// The box, in page pixels.
        /// </param>
        /// <returns>
        /// The number of the new box, 1 = first.
        /// </returns>
        /// <param name="checkedBy">
        /// The mark when the box is not drawn by a person (<see cref="Stamp"/>), or null.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The box has no width or height.
        /// </exception>
        public static int Add(Netlist n, int source, string kind, string? comment, ReviewRect box, string? checkedBy = null)
        {
            if (!(box.Width > 0) || !(box.Height > 0))
                throw new ArgumentException("An added box needs a width and a height above 0.", nameof(box));
            n.ReviewBoxes ??= new List<ReviewBox>();
            n.ReviewBoxes.Add(new ReviewBox
            {
                Source = source,
                X = box.X,
                Y = box.Y,
                Width = box.Width,
                Height = box.Height,
                Kind = kind,
                State = ReviewState.Added,
                // a drawn pin or code box is shown among those to settle until its text is typed, and after
                Ask = IsText(kind) ? "drawn by hand" : null,
                Comment = string.IsNullOrWhiteSpace(comment) ? null : comment.Trim(),
                CheckedBy = checkedBy,
            });
            return n.ReviewBoxes.Count;
        }

        // a box a person drew: accepted only stores the comment, fixed gives it a new box, not
        // checked takes it away; there is no finder's box to reject
        private static void SetAdded(Netlist n, int index, ReviewState state, string? comment, ReviewRect? box, string? checkedBy)
        {
            ReviewBox b = n.ReviewBoxes![index - 1];
            if (state == ReviewState.Rejected)
                throw new ArgumentException("Box " + index.ToString(CultureInfo.InvariantCulture) + " was drawn by hand; set it to not checked to take it away.", nameof(state));
            if (state == ReviewState.NotChecked)
            {
                n.ReviewBoxes.RemoveAt(index - 1);
                if (n.ReviewBoxes.Count == 0)
                    n.ReviewBoxes = null;
                return;
            }
            if (state == ReviewState.Fixed)
            {
                if (box == null || !(box.Width > 0) || !(box.Height > 0))
                    throw new ArgumentException("A fixed box needs the new box, with a width and a height above 0.", nameof(box));
                b.X = box.X;
                b.Y = box.Y;
                b.Width = box.Width;
                b.Height = box.Height;
            }
            b.CheckedBy = checkedBy;
            if (comment != null)
                b.Comment = comment.Trim().Length == 0 ? null : comment.Trim();
        }

        // "chip counts for training", "chip 3 of 20 left (counts when all are checked)", "no gate boxes"
        private static string Part(string kind, int all, int left)
        {
            if (all == 0)
                return "no " + kind + " boxes";
            if (left == 0)
                return kind + " counts for training";
            return string.Create(CultureInfo.InvariantCulture, $"{kind} {left} of {all} left (counts when all are checked)");
        }
    }
}

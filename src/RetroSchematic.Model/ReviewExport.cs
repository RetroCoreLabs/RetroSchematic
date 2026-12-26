//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What <see cref="ReviewExport.Run"/> wrote.
    /// </summary>
    public sealed class ReviewExportResult
    {
        /// <summary>
        /// Gets or sets the training pages written.
        /// </summary>
        public int TrainPages { get; set; }

        /// <summary>
        /// Gets or sets the held-out pages written.
        /// </summary>
        public int HeldOutPages { get; set; }

        /// <summary>
        /// Gets or sets the chip boxes written as found things (accepted and fixed), both folders.
        /// </summary>
        public int Chips { get; set; }

        /// <summary>
        /// Gets or sets the gate boxes written as found things, both folders.
        /// </summary>
        public int Gates { get; set; }

        /// <summary>
        /// Gets or sets the pin number boxes written as found things (class pinnum), both folders.
        /// </summary>
        public int Pins { get; set; }

        /// <summary>
        /// Gets or sets the position code boxes written as found things (class poscode), both folders.
        /// </summary>
        public int Codes { get; set; }

        /// <summary>
        /// Gets or sets the rejected boxes on the pages written.
        /// </summary>
        public int Rejected { get; set; }

        /// <summary>
        /// Gets the pages left out, each with the reason.
        /// </summary>
        public List<string> Skipped { get; } = new();

        /// <summary>
        /// One line on what was written.
        /// </summary>
        /// <returns>
        /// The line.
        /// </returns>
        public string Line()
            => string.Create(CultureInfo.InvariantCulture,
                $"{TrainPages} training page(s), {HeldOutPages} held-out page(s); {Chips} chip, {Gates} gate, {Pins} pin number and {Codes} position code boxes as things to find, {Rejected} rejected boxes (taught as not that kind)");
    }

    /// <summary>
    /// Writes the checked review boxes of every card as training pages in the form the detector
    /// training reads (<c>tools/recognition/scripts/detnet.py</c>): for each page a copy of the
    /// page picture and a JSON file beside it.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The JSON: <c>objects</c> (the accepted and fixed boxes, <c>cls</c> chip, gate, pinnum or
    /// poscode, <c>box</c> [x, y, width, height] in page pixels, for a gate <c>kind</c>, for a pin
    /// number or position code its <c>text</c> and who settled it in <c>textBy</c>: person, or
    /// readers when two readers agreed and nobody asked), for a chip or gate box a person accepted
    /// its position code in <c>code</c> and chip type in <c>type</c> when the box has them,
    /// <c>labelled</c> (the classes
    /// the page is complete for), <c>rejected</c> (the rejected boxes, kept for reading; the
    /// training uses no list of them), and <c>card</c> and <c>source</c>.
    /// </para>
    /// <para>
    /// A kind (chip, gate, pin number, position code) is labelled on a page only when the page has
    /// boxes of that kind and every one is checked. A pin number or code box counts as checked when
    /// a person settled it, or when the two readers agreed on its text and asked nothing (the
    /// reading method of tools/recognition/README.md); a box with no text is not checked. On a labelled page the training counts every place without a box of
    /// that kind as "nothing here", so a rejected box is taught as not a chip or gate; a page with
    /// a box still not checked would teach a real chip as nothing, so that kind is left out there.
    /// A chip the finder never boxed is not in the data at all, and on a labelled page it is taught
    /// as nothing (the review cannot add a missing box).
    /// </para>
    /// <para>
    /// The gate kind: the finder's kind, or the kind written in the comment as <c>kind: nor</c>
    /// (nand, nor, not, and, or, aoi or and-or-invert, buffer, other).
    /// </para>
    /// </remarks>
    public static class ReviewExport
    {
        private static readonly string[] s_kinds = { "nand", "nor", "not", "and", "or", "aoi", "buffer", "other" };

        /// <summary>
        /// Writes the training and held-out pages of every card. Both folders are emptied of
        /// earlier pages first, so a verdict taken back is not trained on.
        /// </summary>
        /// <param name="cards">
        /// The cards (<see cref="ReviewProgress.Scan"/>).
        /// </param>
        /// <param name="heldOut">
        /// The fixed held-out set; pages not decided yet are decided and remembered.
        /// </param>
        /// <param name="trainFolder">
        /// Where the training pages go.
        /// </param>
        /// <param name="heldOutFolder">
        /// Where the held-out pages go.
        /// </param>
        /// <param name="personOnly">
        /// True leaves out what a person did not check: a box marked <see cref="ReviewBox.CheckedBy"/>
        /// counts as not checked, so its kind on its page is not exported. False (the normal way,
        /// owner's decision 2026-12-26) takes such checks like a person's.
        /// </param>
        /// <returns>
        /// What was written.
        /// </returns>
        public static ReviewExportResult Run(List<ReviewCardCount> cards, ReviewHeldOut heldOut, string trainFolder, string heldOutFolder, bool personOnly = false)
        {
            ReviewExportResult r = new();
            Empty(trainFolder);
            Empty(heldOutFolder);
            for (int c = 0; c < cards.Count; c++)
            {
                ReviewCardCount card = cards[c];
                Netlist n = NetlistReader.ReadFile(card.File);
                int sources = n.Sources?.Count ?? 0;
                for (int s = 1; s <= sources; s++)
                {
                    // every page is decided, checked or not, so the set does not depend on the order of work
                    bool held = heldOut.IsHeldOut(card.Key, s, n.Sheet.Id);
                    if (card.NotChecked == card.Total)
                        continue;
                    Page(n, card, s, held ? heldOutFolder : trainFolder, held, r, personOnly);
                }
            }
            heldOut.Save();
            return r;
        }

        /// <summary>
        /// The gate kind the training is given for a gate box: the kind in the comment
        /// (<c>kind: nor</c>) when there is one, else the finder's; null when it is none of the
        /// detector's kinds.
        /// </summary>
        /// <param name="b">
        /// The gate box.
        /// </param>
        /// <returns>
        /// nand, nor, not, and, or, aoi, buffer, other, or null.
        /// </returns>
        public static string? GateKind(ReviewBox b)
        {
            string? kind = b.Gate;
            string comment = b.Comment ?? "";
            int at = comment.IndexOf("kind:", StringComparison.OrdinalIgnoreCase);
            if (at >= 0)
            {
                string rest = comment.Substring(at + 5).Trim();
                int end = 0;
                while (end < rest.Length && (char.IsLetter(rest[end]) || rest[end] == '-'))
                    end++;
                kind = rest.Substring(0, end).ToLowerInvariant();
            }
            if (kind == "and-or-invert")
                kind = "aoi";
            return Array.IndexOf(s_kinds, kind) >= 0 ? kind : null;
        }

        // the review kinds in the order of the counts below, and the detector's class for each
        private static readonly string[] s_reviewKinds = { ReviewBoxes.KindChip, ReviewBoxes.KindGate, ReviewBoxes.KindPin, ReviewBoxes.KindCode };
        private static readonly string[] s_classes = { "chip", "gate", "pinnum", "poscode" };

        private static void Page(Netlist n, ReviewCardCount card, int source, string folder, bool held, ReviewExportResult r, bool personOnly)
        {
            List<ReviewBox> boxes = n.ReviewBoxes!;
            int[] notChecked = new int[4], all = new int[4];
            for (int i = 0; i < boxes.Count; i++)
            {
                int k = Array.IndexOf(s_reviewKinds, boxes[i].Kind);
                if (boxes[i].Source != source || k < 0)
                    continue;
                all[k]++;
                if (!Checked(boxes[i]) || (personOnly && boxes[i].CheckedBy != null))
                    notChecked[k]++;
            }
            bool[] done = new bool[4];
            bool any = false;
            int started = 0;
            for (int k = 0; k < 4; k++)
            {
                done[k] = all[k] > 0 && notChecked[k] == 0;
                any |= done[k];
                started += all[k] - notChecked[k];
            }
            string where = card.Key + " source " + source.ToString(CultureInfo.InvariantCulture);
            if (!any)
            {
                if (started > 0)
                    r.Skipped.Add(where + ": started, but no kind of box (chip, gate, pin number, position code) is all checked yet");
                return;
            }
            SourcePage src = n.Sources![source - 1];
            if (SheetAttachments.IsPdf(src.File))
            {
                r.Skipped.Add(where + ": a PDF page, not a picture");
                return;
            }
            string picture = Path.Combine(Path.GetDirectoryName(card.File)!, src.File.Replace('/', Path.DirectorySeparatorChar));
            string ext = Path.GetExtension(picture).ToLowerInvariant();
            if (!File.Exists(picture) || ext != ".png")
            {
                r.Skipped.Add(where + ": the page picture " + src.File + " is not a PNG file beside the card");
                return;
            }
            Directory.CreateDirectory(folder);
            string name = Path.GetFileNameWithoutExtension(card.Key) + "-s" + source.ToString(CultureInfo.InvariantCulture);
            File.Copy(picture, Path.Combine(folder, name + ".png"), true);

            StringBuilder objects = new(), rejected = new(), labelled = new();
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                int k = Array.IndexOf(s_reviewKinds, b.Kind);
                if (b.Source != source || k < 0 || !done[k])
                    continue;
                if (b.State == ReviewState.Rejected)
                {
                    rejected.Append(rejected.Length > 0 ? ",\n    " : "").Append(Box(b, s_classes[k], null));
                    r.Rejected++;
                    continue;
                }
                objects.Append(objects.Length > 0 ? ",\n    " : "").Append(Box(b, s_classes[k], k == 1 ? GateKind(b) : null));
                if (k == 0)
                    r.Chips++;
                else if (k == 1)
                    r.Gates++;
                else if (k == 2)
                    r.Pins++;
                else
                    r.Codes++;
            }
            for (int k = 0; k < 4; k++)
            {
                if (done[k])
                    labelled.Append(labelled.Length > 0 ? ", " : "").Append('"').Append(s_classes[k]).Append('"');
            }
            StringBuilder sb = new();
            sb.Append("{\n  \"card\": ").Append(JsonSerializer.Serialize(card.Key, ReviewJsonContext.Default.String)).Append(",\n  \"source\": ").Append(source.ToString(CultureInfo.InvariantCulture));
            sb.Append(",\n  \"heldOut\": ").Append(held ? "true" : "false");
            sb.Append(",\n  \"labelled\": [").Append(labelled).Append(']');
            sb.Append(",\n  \"objects\": [\n    ").Append(objects).Append("\n  ]");
            sb.Append(",\n  \"rejected\": [\n    ").Append(rejected).Append("\n  ]\n}\n");
            File.WriteAllText(Path.Combine(folder, name + ".json"), sb.ToString());
            if (held)
                r.HeldOutPages++;
            else
                r.TrainPages++;
        }

        // a chip or gate box is checked once a person decided it; a pin number or position code
        // box when a person decided it, or when the two readers agreed on its text and asked nothing
        private static bool Checked(ReviewBox b)
        {
            if (b.State != ReviewState.NotChecked)
                return true;
            return ReviewBoxes.IsText(b.Kind) && b.Ask == null && b.Text != null && ReviewBoxes.IsTextOf(b.Kind, b.Text);
        }

        private static string Box(ReviewBox b, string cls, string? kind)
        {
            string text = "";
            if (ReviewBoxes.IsText(b.Kind) && b.Text != null && b.State != ReviewState.Rejected)
                text = ", \"text\": " + JsonSerializer.Serialize(b.Text, ReviewJsonContext.Default.String) + ", \"textBy\": \"" + (b.State == ReviewState.NotChecked ? "readers" : "person") + "\"";
            // a chip or gate a person accepted or put right carries its position code and chip type as
            // they stand after the check, so the person's corrections train the code and type readers
            if ((b.Kind == ReviewBoxes.KindChip || b.Kind == ReviewBoxes.KindGate) && b.State != ReviewState.NotChecked && b.State != ReviewState.Rejected)
            {
                if (!string.IsNullOrEmpty(b.Code))
                    text += ", \"code\": " + JsonSerializer.Serialize(b.Code, ReviewJsonContext.Default.String);
                if (!string.IsNullOrEmpty(b.Type))
                    text += ", \"type\": " + JsonSerializer.Serialize(b.Type, ReviewJsonContext.Default.String);
            }
            return string.Create(CultureInfo.InvariantCulture,
                $"{{ \"cls\": \"{cls}\", \"box\": [{Math.Round(b.X):0}, {Math.Round(b.Y):0}, {Math.Round(b.Width):0}, {Math.Round(b.Height):0}]{(kind != null ? ", \"kind\": \"" + kind + "\"" : "")}{text} }}");
        }

        // only the page files this export writes (name.png and name.json) are removed
        private static void Empty(string folder)
        {
            if (!Directory.Exists(folder))
                return;
            string[] files = Directory.GetFiles(folder);
            for (int i = 0; i < files.Length; i++)
            {
                string e = Path.GetExtension(files[i]).ToLowerInvariant();
                if (e == ".json" || e == ".png")
                    File.Delete(files[i]);
            }
        }
    }
}

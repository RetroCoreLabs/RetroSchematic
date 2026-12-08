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
                $"{TrainPages} training page(s), {HeldOutPages} held-out page(s); {Chips} chip and {Gates} gate boxes as things to find, {Rejected} rejected boxes (taught as not a chip or gate)");
    }

    /// <summary>
    /// Writes the checked review boxes of every card as training pages in the form the detector
    /// training reads (<c>tools/recognition/scripts/detnet.py</c>): for each page a copy of the
    /// page picture and a JSON file beside it.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The JSON: <c>objects</c> (the accepted and fixed boxes, <c>cls</c> chip or gate, <c>box</c>
    /// [x, y, width, height] in page pixels, for a gate <c>kind</c>), <c>labelled</c> (the classes
    /// the page is complete for), <c>rejected</c> (the rejected boxes, kept for reading; the
    /// training uses no list of them), and <c>card</c> and <c>source</c>.
    /// </para>
    /// <para>
    /// A kind (chip or gate) is labelled on a page only when the page has boxes of that kind and
    /// every one is checked. On a labelled page the training counts every place without a box of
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
        /// <returns>
        /// What was written.
        /// </returns>
        public static ReviewExportResult Run(List<ReviewCardCount> cards, ReviewHeldOut heldOut, string trainFolder, string heldOutFolder)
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
                    Page(n, card, s, held ? heldOutFolder : trainFolder, held, r);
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

        private static void Page(Netlist n, ReviewCardCount card, int source, string folder, bool held, ReviewExportResult r)
        {
            List<ReviewBox> boxes = n.ReviewBoxes!;
            int[] notChecked = new int[2], all = new int[2];
            for (int i = 0; i < boxes.Count; i++)
            {
                if (boxes[i].Source != source || ReviewBoxes.IsText(boxes[i].Kind))
                    continue;
                int k = boxes[i].Kind == ReviewBoxes.KindGate ? 1 : 0;
                all[k]++;
                if (boxes[i].State == ReviewState.NotChecked)
                    notChecked[k]++;
            }
            bool chips = all[0] > 0 && notChecked[0] == 0, gates = all[1] > 0 && notChecked[1] == 0;
            string where = card.Key + " source " + source.ToString(CultureInfo.InvariantCulture);
            if (!chips && !gates)
            {
                if (all[0] + all[1] > notChecked[0] + notChecked[1])
                    r.Skipped.Add(where + ": started, but neither the chip nor the gate boxes are all checked yet");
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

            StringBuilder objects = new(), rejected = new();
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                bool gate = b.Kind == ReviewBoxes.KindGate;
                if (b.Source != source || ReviewBoxes.IsText(b.Kind) || (gate ? !gates : !chips))
                    continue;
                if (b.State == ReviewState.Rejected)
                {
                    rejected.Append(rejected.Length > 0 ? ",\n    " : "").Append(Box(b, null));
                    r.Rejected++;
                }
                else if (b.State == ReviewState.Accepted || b.State == ReviewState.Fixed || b.State == ReviewState.Added)
                {
                    objects.Append(objects.Length > 0 ? ",\n    " : "").Append(Box(b, gate ? GateKind(b) : null));
                    if (gate)
                        r.Gates++;
                    else
                        r.Chips++;
                }
            }
            StringBuilder sb = new();
            sb.Append("{\n  \"card\": ").Append(JsonSerializer.Serialize(card.Key, ReviewJsonContext.Default.String)).Append(",\n  \"source\": ").Append(source.ToString(CultureInfo.InvariantCulture));
            sb.Append(",\n  \"heldOut\": ").Append(held ? "true" : "false");
            sb.Append(",\n  \"labelled\": [").Append(chips ? "\"chip\"" : "").Append(chips && gates ? ", " : "").Append(gates ? "\"gate\"" : "").Append(']');
            sb.Append(",\n  \"objects\": [\n    ").Append(objects).Append("\n  ]");
            sb.Append(",\n  \"rejected\": [\n    ").Append(rejected).Append("\n  ]\n}\n");
            File.WriteAllText(Path.Combine(folder, name + ".json"), sb.ToString());
            if (held)
                r.HeldOutPages++;
            else
                r.TrainPages++;
        }

        private static string Box(ReviewBox b, string? kind)
            => string.Create(CultureInfo.InvariantCulture,
                $"{{ \"cls\": \"{b.Kind}\", \"box\": [{Math.Round(b.X):0}, {Math.Round(b.Y):0}, {Math.Round(b.Width):0}, {Math.Round(b.Height):0}]{(kind != null ? ", \"kind\": \"" + kind + "\"" : "")} }}");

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

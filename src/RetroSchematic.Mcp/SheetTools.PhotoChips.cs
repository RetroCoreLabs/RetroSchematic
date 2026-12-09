//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.Text;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;

using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The chips on the board photos: found by the window's chip finder, checked by a person, and
    /// the print on each read by a reader (an AI session, which stores what it read here).
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// Lists the chips stored on a photo.
        /// </summary>
        /// <param name="photo">
        /// The photo number, 1 first.
        /// </param>
        /// <returns>
        /// One chip per line.
        /// </returns>
        [McpServerTool(Name = "list_photo_chips"), Description("The chips stored on a board photo (find_photo_chips puts the finder's in; a person checks them): per chip its number, box in photo pixels (x y width height), position code, verdict (not-checked, accepted, rejected, fixed, added), the type confirmed, the print as read and by whom, and the comment. Allowed read-only.")]
        public string ListPhotoChips([Description("The photo number, 1 first (list_sources shows them)")] int photo)
        {
            Netlist n = Open().Root;
            if (n.Photos == null || photo < 1 || photo > n.Photos.Count)
                throw new McpException("There is no photo " + photo + ".");
            BoardPhoto p = n.Photos[photo - 1];
            StringBuilder sb = new();
            sb.Append("Photo ").Append(photo).Append(' ').Append(p.File).Append(": ").Append(p.Chips?.Count ?? 0).Append(" chips\n");
            for (int i = 0; p.Chips != null && i < p.Chips.Count; i++)
            {
                PhotoChip c = p.Chips[i];
                sb.Append(i + 1).Append(": box ").Append(c.X).Append(' ').Append(c.Y).Append(' ').Append(c.Width).Append(' ').Append(c.Height)
                    .Append(", at ").Append(c.Code ?? "?").Append(", ").Append(ReviewBoxes.Word(c.State));
                if (c.Type != null)
                    sb.Append(", type ").Append(c.Type);
                if (c.Print != null)
                    sb.Append(", print \"").Append(c.Print).Append('"').Append(c.PrintBy == null ? "" : " (" + c.PrintBy + ")");
                if (c.Comment != null)
                    sb.Append(", comment: ").Append(c.Comment);
                sb.Append('\n');
            }
            return sb.ToString();
        }

        /// <summary>
        /// Changes or adds a chip on a photo.
        /// </summary>
        /// <param name="photo">
        /// The photo number.
        /// </param>
        /// <param name="chip">
        /// The chip number, or new.
        /// </param>
        /// <param name="state">
        /// The verdict, or empty to keep it.
        /// </param>
        /// <param name="box">
        /// x y width height, or empty.
        /// </param>
        /// <param name="code">
        /// The position code, or empty to keep it.
        /// </param>
        /// <param name="type">
        /// The confirmed type, or empty to keep it.
        /// </param>
        /// <param name="print">
        /// The print as read, or empty to keep it.
        /// </param>
        /// <param name="printBy">
        /// Who read it and how sure, or empty to keep it.
        /// </param>
        /// <param name="comment">
        /// A comment, or empty to keep it.
        /// </param>
        /// <returns>
        /// The chip as stored.
        /// </returns>
        [McpServerTool(Name = "set_photo_chip"), Description("Change one chip of a board photo, or add one (chip=new, with box; it is stored as added). Works in read-only mode, like the box review; undoable. Any value given replaces the stored one, '-' removes it, empty keeps it. state: accepted, rejected, fixed, not-checked. A reader that reads the print off the photo writes print (exactly as read, e.g. 'SN74161N UK 7827') and printBy (who, and sure or unsure) - never type: type is what a person confirmed.")]
        public string SetPhotoChip(
            [Description("The photo number, 1 first")] int photo,
            [Description("The chip number from list_photo_chips, or new")] string chip,
            [Description("accepted, rejected, fixed or not-checked; empty keeps it")] string? state = null,
            [Description("x y width height in photo pixels; empty keeps it")] string? box = null,
            [Description("Position code such as 12B")] string? code = null,
            [Description("The type a person confirmed, such as 74161")] string? type = null,
            [Description("The print exactly as read off the photo")] string? print = null,
            [Description("Who read the print and how sure")] string? printBy = null,
            [Description("A comment")] string? comment = null)
            => Run(e =>
            {
                int count = e.Root.Photos != null && photo >= 1 && photo <= e.Root.Photos.Count ? e.Root.Photos[photo - 1].Chips?.Count ?? 0 : 0;
                int index;
                if (string.Equals(chip, "new", System.StringComparison.OrdinalIgnoreCase))
                    index = count;
                else if (!int.TryParse(chip, NumberStyles.Integer, CultureInfo.InvariantCulture, out int k) || k < 1 || k > count)
                    throw new McpException("chip is a number from 1 to " + count + ", or new.");
                else
                    index = k - 1;
                PhotoChip change = new() { Code = ChipText(code), Type = ChipText(type), Print = ChipText(print), PrintBy = ChipText(printBy), Comment = ChipText(comment) };
                if (!string.IsNullOrWhiteSpace(box))
                {
                    string[] parts = box.Split(new[] { ' ', ',', ';' }, System.StringSplitOptions.RemoveEmptyEntries);
                    if (parts.Length != 4 || !int.TryParse(parts[0], out int x) || !int.TryParse(parts[1], out int y)
                        || !int.TryParse(parts[2], out int w) || !int.TryParse(parts[3], out int h) || w < 1 || h < 1)
                        throw new McpException("box is four whole numbers: x y width height, width and height at least 1.");
                    change.X = x;
                    change.Y = y;
                    change.Width = w;
                    change.Height = h;
                }
                ReviewState? verdict = null;
                if (!string.IsNullOrWhiteSpace(state))
                {
                    if (!ReviewBoxes.TryParse(state, out ReviewState st))
                        throw new McpException("state is accepted, rejected, fixed or not-checked.");
                    verdict = st;
                }
                e.SetPhotoChip(photo - 1, index, change, verdict);
                return ListPhotoChips(photo);
            });

        /// <summary>
        /// Runs the window's chip finder on a component-side photo and stores what it finds.
        /// </summary>
        /// <param name="photo">
        /// The photo number.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// What was stored.
        /// </returns>
        [McpServerTool(Name = "find_photo_chips"), Description("Run the chip finder on a component-side board photo in the running window (it shows that photo on the PCB front view) and store the chips found, not checked, each with the position code the board grid gives its middle. Chips a person already decided on are kept; a found one lying mostly inside such a chip is left out. Works in read-only mode; undoable.")]
        public Task<string> FindPhotoChips([Description("The photo number, 1 first (a component-side photo)")] int photo,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.PhotoChipsFind, photo.ToString(CultureInfo.InvariantCulture));

        /// <summary>
        /// The new-card recipe for the open card, step by step: done, open or not built in the app yet.
        /// </summary>
        /// <returns>
        /// One line per step: its number, state, title, the card's counts and the window command that does it.
        /// </returns>
        [McpServerTool(Name = "import_steps"), Description("The new-card recipe (docs/IMPORT-WORKFLOW.md, 'The recipe') worked out from the open card, as the window's Import card section shows it: per step its number (A board, B drawing, C both ways, D parts), Done / Open / Not built (the app has no offline code for it yet), the card's own counts, and the ui command that does it (run it with ui_run). Allowed read-only.")]
        public string ImportStepsReport()
        {
            SheetEditor e = Open();
            List<ImportStep> steps = ImportSteps.For(e.Root, e.Catalog);
            StringBuilder sb = new();
            for (int i = 0; i < steps.Count; i++)
            {
                ImportStep st = steps[i];
                sb.Append(st.Group).Append(st.Number).Append(". ")
                    .Append(st.State == ImportStepState.Done ? "Done" : st.State == ImportStepState.Open ? "Open" : "Not built")
                    .Append(": ").Append(st.Title).Append(" - ").Append(st.Detail);
                if (st.Command != null)
                    sb.Append(" [").Append(st.Command).Append(']');
                sb.Append('\n');
            }
            return sb.ToString();
        }

        /// <summary>
        /// Holds every chip of a photo against the original drawing.
        /// </summary>
        /// <param name="photo">
        /// The photo number.
        /// </param>
        /// <returns>
        /// A count line, then one line per chip.
        /// </returns>
        [McpServerTool(Name = "photo_check_report"), Description("The chips of a board photo held against the original drawing: per chip its number, position code and the board cells it covers (a big chip covers several, and ND named it by one of them), its type (confirmed, or read off the print), what the chip catalogue says it is, the drawing's chips at those cells, and the result: agrees, DIFFERS, drawing has no type, no type on the photo, or not on the drawing; then its verdict, print and comment. First line: the counts. Allowed read-only.")]
        public string PhotoCheckReport([Description("The photo number, 1 first (a component-side photo)")] int photo)
        {
            SheetEditor e = Open();
            if (e.Root.Photos == null || photo < 1 || photo > e.Root.Photos.Count)
                throw new McpException("There is no photo " + photo + ".");
            List<PhotoCheckRow> rows = PhotoCheck.Compare(e.Root, photo - 1, e.Catalog);
            int[] counts = new int[5];
            for (int i = 0; i < rows.Count; i++)
                counts[(int)rows[i].Match]++;
            StringBuilder sb = new();
            sb.Append("Photo ").Append(photo).Append(": ").Append(rows.Count).Append(" chips; ")
                .Append(counts[(int)PhotoMatch.Agrees]).Append(" agree with the drawing, ")
                .Append(counts[(int)PhotoMatch.Differs]).Append(" DIFFER, ")
                .Append(counts[(int)PhotoMatch.DrawingHasNoType]).Append(" where the drawing has no type, ")
                .Append(counts[(int)PhotoMatch.PhotoHasNoType]).Append(" with no type on the photo, ")
                .Append(counts[(int)PhotoMatch.NotOnDrawing]).Append(" not on the drawing\n");
            for (int i = 0; i < rows.Count; i++)
                sb.Append(PhotoCheck.Line(rows[i])).Append('\n');
            return sb.ToString();
        }

        /// <summary>
        /// Drives the photo check in the running window.
        /// </summary>
        /// <param name="action">
        /// state, next or pick.
        /// </param>
        /// <param name="chip">
        /// The chip number for pick.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// The check's state.
        /// </returns>
        [McpServerTool(Name = "window_photo_check"), Description("Drive the chip check on the PCB front in the running window (the person sees the same): state shows it; next picks the next chip not checked; pick picks chip N. The reply has the counts and the picked chip held against the drawing. Give the verdict and a comment with set_photo_chip (accepted, rejected, fixed or not-checked; type and code as confirmed); the window shows it at once.")]
        public Task<string> WindowPhotoCheck(
            [Description("state, next or pick")] string action = "state",
            [Description("The chip number for pick, 1 first")] int chip = 0,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.PhotoCheck, action + (chip > 0 ? " " + chip.ToString(CultureInfo.InvariantCulture) : ""));

        // empty keeps the old value (null), "-" removes it (empty text)
        private static string? ChipText(string? v) => string.IsNullOrEmpty(v) ? null : v == "-" ? "" : v;
    }
}

using System.Collections.Generic;
using System.Globalization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Where one step of the new-card recipe stands.
    /// </summary>
    public enum ImportStepState
    {
        /// <summary>
        /// Nothing more to do in this step.
        /// </summary>
        Done,

        /// <summary>
        /// Work is left; the step's button does it.
        /// </summary>
        Open,

        /// <summary>
        /// Work is left, but the app cannot do it by itself yet (no offline code for it).
        /// </summary>
        NotBuilt,
    }

    /// <summary>
    /// One step of the new-card recipe with its state, its counts and the command that does it.
    /// </summary>
    public sealed class ImportStep
    {
        /// <summary>
        /// The step's number in the recipe (1 first).
        /// </summary>
        public int Number { get; init; }

        /// <summary>
        /// The part of the recipe: A board, B drawing, C both ways, D parts.
        /// </summary>
        public char Group { get; init; }

        /// <summary>
        /// What the step is, in a few words.
        /// </summary>
        public string Title { get; init; } = "";

        /// <summary>
        /// Done, open, or not built in the app yet.
        /// </summary>
        public ImportStepState State { get; init; }

        /// <summary>
        /// The card's own counts for the step and what is left.
        /// </summary>
        public string Detail { get; init; } = "";

        /// <summary>
        /// The window's named command that does the step, or null when there is none.
        /// </summary>
        public string? Command { get; init; }
    }

    /// <summary>
    /// The new-card recipe (docs/IMPORT-WORKFLOW.md, "The recipe - every new card, every time") worked
    /// out from a card's own data: each step done, open, or not built in the app yet.
    /// </summary>
    /// <remarks>
    /// The owner's rule (2026-12-09): the program itself runs the recipe, by buttons or by itself, with no
    /// AI model. Steps that still need a reader the app does not have show as not built, so the gaps
    /// are seen instead of hidden.
    /// </remarks>
    public static class ImportSteps
    {
        /// <summary>
        /// The steps of the recipe for a card.
        /// </summary>
        /// <param name="n">
        /// The whole card (the top level).
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, for the photo check; null leaves out the catalogue's names.
        /// </param>
        /// <returns>
        /// The steps in recipe order.
        /// </returns>
        public static List<ImportStep> For(Netlist n, ChipCatalog? catalog)
        {
            List<ImportStep> steps = new();
            List<int> fronts = new();
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                if (n.Photos[i].Side == BoardSide.Component)
                    fronts.Add(i);
            }

            // A. the board first
            bool board = n.Board != null;
            steps.Add(new ImportStep
            {
                Number = 1, Group = 'A', Title = "Import the board from the PCB catalogue",
                State = board && fronts.Count > 0 ? ImportStepState.Done : ImportStepState.Open,
                Detail = (board ? "board facts in" : "no board facts") + ", " + Num(n.Photos?.Count ?? 0) + " photos, " + Num(fronts.Count) + " of the component side",
                Command = "ui.file.import-board-info-from-the",
            });
            string? generation = n.Pcb?.Generation;
            steps.Add(new ImportStep
            {
                Number = 2, Group = 'A', Title = "Name the board grid",
                State = string.IsNullOrEmpty(generation) ? ImportStepState.Open : ImportStepState.Done,
                Detail = string.IsNullOrEmpty(generation) ? "no board grid named: photos get no position codes" : "grid " + generation,
                Command = "ui.file.board-info",
            });
            int corners = 0, found = 0;
            for (int i = 0; i < fronts.Count; i++)
            {
                BoardPhoto p = n.Photos![fronts[i]];
                if (p.Corners != null && p.Corners.Count == 4)
                    corners++;
                if (p.Chips != null && p.Chips.Count > 0)
                    found++;
            }
            steps.Add(new ImportStep
            {
                Number = 3, Group = 'A', Title = "Set the board corners on every component photo",
                State = fronts.Count > 0 && corners == fronts.Count ? ImportStepState.Done : ImportStepState.Open,
                Detail = Num(corners) + " of " + Num(fronts.Count) + " component photos have corners",
                Command = "ui.view.board-corners-on-the-photos",
            });
            steps.Add(new ImportStep
            {
                Number = 4, Group = 'A', Title = "Find the chips on every component photo",
                State = fronts.Count > 0 && found == fronts.Count ? ImportStepState.Done : ImportStepState.Open,
                Detail = Num(found) + " of " + Num(fronts.Count) + " component photos have chips found (run it again after a finder change)",
                Command = "ui.photo-chip.find",
            });

            // B. the drawing
            int pages = n.Sources?.Count ?? 0, pagesMarked = 0, boxes = 0, read = 0, asking = 0;
            for (int s = 0; s < pages; s++)
            {
                bool any = false;
                for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
                {
                    ReviewBox b = n.ReviewBoxes[i];
                    if (b.Source != s + 1 || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate))
                        continue;
                    any = true;
                    if (b.State == ReviewState.Rejected)
                        continue;
                    boxes++;
                    if (!string.IsNullOrEmpty(b.Code) && !string.IsNullOrEmpty(b.Type))
                        read++;
                    if (!string.IsNullOrEmpty(b.Ask))
                        asking++;
                }
                if (any)
                    pagesMarked++;
            }
            steps.Add(new ImportStep
            {
                Number = 5, Group = 'B', Title = "Mark the chips and gates on every page",
                State = pages > 0 && pagesMarked == pages ? ImportStepState.Done : ImportStepState.Open,
                Detail = Num(pagesMarked) + " of " + Num(pages) + " pages marked, " + Num(boxes) + " chip and gate boxes",
                Command = "ui.page.analyse",
            });
            steps.Add(new ImportStep
            {
                Number = 6, Group = 'B', Title = "Read the position code and chip type at every box",
                // no offline reader stores codes and types on the boxes yet: done only when every box has them
                State = boxes > 0 && read + asking >= boxes ? (asking > 0 ? ImportStepState.Open : ImportStepState.Done) : ImportStepState.NotBuilt,
                Detail = Num(read) + " of " + Num(boxes) + " boxes read, " + Num(asking) + " waiting for a person"
                    + (boxes > 0 && read + asking < boxes ? "; the app has no offline reader for this yet" : ""),
                Command = asking > 0 ? "ui.page.review-toggle" : null,
            });

            // C. both ways: every component photo against the drawing
            int agree = 0, differ = 0, noType = 0, notOn = 0, chips = 0, printed = 0;
            for (int i = 0; i < fronts.Count; i++)
            {
                List<PhotoCheckRow> rows = PhotoCheck.Compare(n, fronts[i], catalog);
                for (int k = 0; k < rows.Count; k++)
                {
                    chips++;
                    switch (rows[k].Match)
                    {
                        case PhotoMatch.Agrees: agree++; break;
                        case PhotoMatch.Differs: differ++; break;
                        case PhotoMatch.NotOnDrawing: notOn++; break;
                        default: noType++; break;
                    }
                    PhotoChip c = rows[k].Chip;
                    if (!string.IsNullOrEmpty(c.Type) || !string.IsNullOrEmpty(c.Print))
                        printed++;
                }
            }
            steps.Add(new ImportStep
            {
                Number = 7, Group = 'C', Title = "Read the print on every photo chip",
                State = chips > 0 && printed == chips ? ImportStepState.Done : ImportStepState.NotBuilt,
                Detail = Num(printed) + " of " + Num(chips) + " photo chips have a print or type"
                    + (printed < chips ? "; the app has no offline print reader yet" : ""),
                Command = null,
            });
            steps.Add(new ImportStep
            {
                Number = 8, Group = 'C', Title = "Hold the photo chips against the drawing, both ways",
                State = chips > 0 && differ == 0 && notOn == 0 && noType == 0 ? ImportStepState.Done : ImportStepState.Open,
                Detail = Num(agree) + " agree, " + Num(differ) + " differ, " + Num(noType) + " without a type on one side, "
                    + Num(notOn) + " not on the drawing (each one: look at the drawing again)",
                Command = "ui.view.pcb-front",
            });

            // D. only then parts and pins
            steps.Add(new ImportStep
            {
                Number = 9, Group = 'D', Title = "Make each chip box a part and connect its pins",
                // the card check decides when this is finished; until then it stays open
                State = ImportStepState.Open,
                Detail = Num(n.Parts.Count) + " parts from " + Num(boxes) + " chip and gate boxes, " + Num(n.Nets.Count)
                    + " signals; finished when the card check reports no problems",
                Command = "ui.view.original-page",
            });
            return steps;
        }

        private static string Num(int v) => v.ToString(CultureInfo.InvariantCulture);
    }
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The names of the things a caller can ask the window for (the MCP window tools),
    /// each a small answer of its own (not one big dump), and a line on each.
    /// </summary>
    public static class WindowTopics
    {
        /// <summary>
        /// The list of topics, one per line with what it gives.
        /// </summary>
        public const string Topics = "topics";

        /// <summary>
        /// One line: which program and process, and which card file is open. Used to list windows.
        /// </summary>
        public const string Hello = "hello";

        /// <summary>
        /// What is shown and how: card file, view, page or block, layout, symbols, zoom, edit
        /// mode, simulation, every View toggle and the active settings.
        /// </summary>
        public const string View = "view";

        /// <summary>
        /// What is picked: chip, pin or signal, the trace, the Details panel text, the status bar
        /// text and the warnings shown.
        /// </summary>
        public const string Selection = "selection";

        /// <summary>
        /// Problems for what is shown: the sheet check and the drawing's own warnings.
        /// </summary>
        public const string Problems = "problems";

        /// <summary>
        /// A PNG picture of the drawing area, drawn by the window itself (never a screen capture).
        /// </summary>
        public const string Picture = "picture";

        /// <summary>
        /// Every topic name, in the order they are listed.
        /// </summary>
        public static readonly string[] All = { Topics, Hello, View, Selection, Problems, Picture, Open, Original, Review, ReviewKind, ReviewPick, ReviewSet, ReviewAdd, ReviewState, Save };

        /// <summary>
        /// Opens a card file in the window (argument: the path). Refused while the window has
        /// unsaved changes.
        /// </summary>
        public const string Open = "open";

        /// <summary>
        /// Shows the Original view (argument: the source page number, or empty for the one shown).
        /// </summary>
        public const string Original = "original";

        /// <summary>
        /// Turns the box review on or off (argument: on or off); on also shows the Original view.
        /// </summary>
        public const string Review = "review";

        /// <summary>
        /// Shows only one kind of box in the review list (argument: chip, gate or all).
        /// </summary>
        public const string ReviewKind = "review-kind";

        /// <summary>
        /// Picks a review box (argument: its number, or next for the next box not checked in the list).
        /// </summary>
        public const string ReviewPick = "review-pick";

        /// <summary>
        /// Sets the verdict of a review box in the window's memory (argument: lines box=, state=,
        /// and comment=, x=, y=, width=, height= when needed).
        /// </summary>
        public const string ReviewSet = "review-set";

        /// <summary>
        /// Adds a review box a person (or an agent) drew where the finder marked nothing.
        /// </summary>
        public const string ReviewAdd = "review-add";

        /// <summary>
        /// The review as the window has it: card file, unsaved changes, review on, kind shown, the
        /// box picked and the counts.
        /// </summary>
        public const string ReviewState = "review-state";

        /// <summary>
        /// Saves the open card file (the window's own save, File > Save).
        /// </summary>
        public const string Save = "save";

        /// <summary>
        /// Every named command of the window (UI style guide section 13): name, whether it can be used now, what it
        /// does.
        /// </summary>
        public const string UiCommands = "ui-commands";

        /// <summary>
        /// Runs one named command as a click on its menu item or button does (argument: the name, ui.thing.verb).
        /// </summary>
        public const string UiRun = "ui-run";

        /// <summary>
        /// Runs the chip finder on a component-side photo and stores the chips found (argument: the
        /// photo number, 1 first).
        /// </summary>
        public const string PhotoChipsFind = "photo-chips-find";

        /// <summary>
        /// The photo check on the PCB front: the argument "state", "next" or "pick N" (chip
        /// number, 1 first); the reply is the check's state with the picked chip held against the
        /// drawing.
        /// </summary>
        public const string PhotoCheck = "photo-check";

        /// <summary>
        /// Runs the pin number checks on the card open in the window (the command line's pin-checks): a
        /// number that differs from the same place on the other chips of its type, or whose role does
        /// not fit where it stands or the label read at it, gets a question. Never changes a number;
        /// one undo step; the card is not saved.
        /// </summary>
        public const string PinChecks = "pin-checks";

        /// <summary>
        /// The text of the <see cref="Topics"/> answer.
        /// </summary>
        /// <returns>
        /// One line per topic: its name, a colon and what it gives.
        /// </returns>
        public static string Describe()
        {
            StringBuilder sb = new();
            sb.Append(Topics).Append(": this list\n");
            sb.Append(Hello).Append(": the program, its process number and the card file open\n");
            sb.Append(View).Append(": card file, view (our drawing, original page, PCB component or solder side, whole card, card overview), page and block, layout, symbol style, zoom, edit mode and tool, simulation, every View toggle and the active settings\n");
            sb.Append(Selection).Append(": what is picked (chip, pin, signal, photo box), the traced signal, the Details panel text, the status bar text and the warnings shown\n");
            sb.Append(Problems).Append(": the sheet check of the open sheet and the drawing warnings of what is shown (buses not drawn, rerouted wires, label notes)\n");
            sb.Append(Picture).Append(": a PNG of the drawing area as the window draws it now (never a screen capture)\n");
            sb.Append(Open).Append(": opens a card file (argument: the path); refused while there are unsaved changes\n");
            sb.Append(Original).Append(": shows the Original view (argument: source page number, or empty)\n");
            sb.Append(Review).Append(": turns the box review on or off (argument: on or off)\n");
            sb.Append(ReviewKind).Append(": shows only chip or gate boxes in the review list (argument: chip, gate or all)\n");
            sb.Append(ReviewPick).Append(": picks a review box (argument: its number, or next)\n");
            sb.Append(ReviewSet).Append(": sets a box's verdict in the window (argument lines: box=, state=, comment=, x=, y=, width=, height=, by= who checks when not a person)\n");
            sb.Append(ReviewAdd).Append(": adds a box the finder missed (argument lines: source=, kind=, comment=, x=, y=, width=, height=, by= who adds it when not a person)\n");
            sb.Append(ReviewState).Append(": the card file, unsaved changes, review on, kind shown, the box picked and the counts\n");
            sb.Append(Save).Append(": saves the open card file\n");
            sb.Append(UiCommands).Append(": every named command of the window (ui.thing.verb), whether it can be used now, and what it does\n");
            sb.Append(UiRun).Append(": runs one named command as its menu item or button does (argument: the name)\n");
            sb.Append(PinChecks).Append(": asks about pin numbers that differ from the same place on the other chips of their type, or whose role does not fit where they stand or the label at them; never changes a number, not saved\n");
            return sb.ToString();
        }
    }
}

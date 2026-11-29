//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The names of the things a caller can ask the running window for over the window link,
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
        public static readonly string[] All = { Topics, Hello, View, Selection, Problems, Picture };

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
            return sb.ToString();
        }
    }
}

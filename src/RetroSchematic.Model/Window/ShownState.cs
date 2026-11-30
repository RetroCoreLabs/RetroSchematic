//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What the running window shows now, kept in memory by the window and read by the MCP
    /// window tools (the server runs in the window program). The window fills it each time the view, the pick
    /// or the status bar changes; the text of each topic is built here.
    /// </summary>
    public sealed class ShownState
    {
        /// <summary>
        /// Each View toggle by its menu text, and whether it is on.
        /// </summary>
        public List<KeyValuePair<string, bool>> Toggles { get; } = new();

        /// <summary>
        /// The active settings by name, as text.
        /// </summary>
        public List<KeyValuePair<string, string>> Settings { get; } = new();

        /// <summary>
        /// The warnings shown on screen now (the bus warning, a settings file problem, and so on).
        /// </summary>
        public List<string> Warnings { get; } = new();

        /// <summary>
        /// How many times the state was filled since the window opened.
        /// </summary>
        public long Version { get; private set; }

        /// <summary>
        /// When the state was last filled, in UTC.
        /// </summary>
        public DateTime UpdatedUtc { get; private set; }

        /// <summary>
        /// The card file open, or empty when none is (a new sheet not saved yet also has none).
        /// </summary>
        public string CardFile { get; set; } = "";

        /// <summary>
        /// The sheet number and title, or empty.
        /// </summary>
        public string SheetName { get; set; } = "";

        /// <summary>
        /// The view shown: drawing, card, overview, original, front or back.
        /// </summary>
        public string View { get; set; } = "drawing";

        /// <summary>
        /// The view in plain words, e.g. "original page 3 of 7: 2. p12.png".
        /// </summary>
        public string ViewText { get; set; } = "";

        /// <summary>
        /// The block level shown, outermost first, joined with slashes; empty for the top level.
        /// </summary>
        public string Level { get; set; } = "";

        /// <summary>
        /// The drawn page shown, e.g. "2 of 5 (id B)", or empty when the card has no pages.
        /// </summary>
        public string Page { get; set; } = "";

        /// <summary>
        /// The layout shown.
        /// </summary>
        public string Layout { get; set; } = "";

        /// <summary>
        /// The symbol style: ND 1976 or modern.
        /// </summary>
        public string Symbols { get; set; } = "";

        /// <summary>
        /// The zoom of the view shown (1 = one unit per screen pixel), or 0 when there is none.
        /// </summary>
        public double Zoom { get; set; }

        /// <summary>
        /// True in edit mode, false read-only.
        /// </summary>
        public bool EditMode { get; set; }

        /// <summary>
        /// True when the sheet open in the window has changes that are not saved to its file.
        /// </summary>
        public bool Unsaved { get; set; }

        /// <summary>
        /// The edit tool picked on the toolbar (select, place, wire, trace).
        /// </summary>
        public string Tool { get; set; } = "";

        /// <summary>
        /// The simulation: "off", or its status text (time, mode, running or paused).
        /// </summary>
        public string Simulation { get; set; } = "off";

        /// <summary>
        /// What is picked on the drawing (its owner key, e.g. <c>part:11D</c>), or empty.
        /// </summary>
        public string Picked { get; set; } = "";

        /// <summary>
        /// The short name of the pick, e.g. "11D 7402".
        /// </summary>
        public string PickedName { get; set; } = "";

        /// <summary>
        /// The signal of the pick, or empty.
        /// </summary>
        public string PickedSignal { get; set; } = "";

        /// <summary>
        /// The traced signal, or empty.
        /// </summary>
        public string Traced { get; set; } = "";

        /// <summary>
        /// The chip picked on a photo, or empty.
        /// </summary>
        public string PhotoPick { get; set; } = "";

        /// <summary>
        /// The Details panel text as shown.
        /// </summary>
        public string Details { get; set; } = "";

        /// <summary>
        /// The status bar text as shown.
        /// </summary>
        public string Status { get; set; } = "";

        /// <summary>
        /// The hover text shown on the drawing, or empty.
        /// </summary>
        public string Hover { get; set; } = "";

        /// <summary>
        /// Empties the lists before the window fills the state again.
        /// </summary>
        public void BeginFill()
        {
            Toggles.Clear();
            Settings.Clear();
            Warnings.Clear();
        }

        /// <summary>
        /// Marks the state as filled now: raises <see cref="Version"/> and sets <see cref="UpdatedUtc"/>.
        /// </summary>
        public void EndFill()
        {
            Version++;
            UpdatedUtc = DateTime.UtcNow;
        }

        /// <summary>
        /// The <see cref="WindowTopics.Hello"/> line.
        /// </summary>
        /// <returns>
        /// The program, process number, card and view.
        /// </returns>
        public string HelloText()
            => "RetroSchematic window, process " + Environment.ProcessId.ToString(CultureInfo.InvariantCulture)
                + ": " + (CardFile.Length > 0 ? CardFile : SheetName.Length > 0 ? SheetName + " (not saved)" : "no sheet open")
                + ", view " + View;

        /// <summary>
        /// The <see cref="WindowTopics.View"/> answer.
        /// </summary>
        /// <returns>
        /// One fact per line.
        /// </returns>
        public string ViewAnswer()
        {
            StringBuilder sb = new();
            Line(sb, "card file", CardFile.Length > 0 ? CardFile : "(none)");
            Line(sb, "sheet", SheetName.Length > 0 ? SheetName : "(none)");
            Line(sb, "view", View + (ViewText.Length > 0 ? " - " + ViewText : ""));
            Line(sb, "level", Level.Length > 0 ? Level : "top level");
            Line(sb, "page", Page.Length > 0 ? Page : "(the card has no pages)");
            Line(sb, "layout", Layout.Length > 0 ? Layout : "(none)");
            Line(sb, "symbols", Symbols);
            Line(sb, "zoom", Zoom.ToString("0.###", CultureInfo.InvariantCulture));
            Line(sb, "edit mode", EditMode ? "on" : "off (read-only)");
            Line(sb, "unsaved changes", Unsaved ? "yes" : "no");
            Line(sb, "tool", Tool);
            Line(sb, "simulation", Simulation);
            sb.Append("view toggles:\n");
            for (int i = 0; i < Toggles.Count; i++)
                sb.Append("  ").Append(Toggles[i].Key).Append(": ").Append(Toggles[i].Value ? "on" : "off").Append('\n');
            sb.Append("settings:\n");
            for (int i = 0; i < Settings.Count; i++)
                sb.Append("  ").Append(Settings[i].Key).Append(": ").Append(Settings[i].Value).Append('\n');
            Stamp(sb);
            return sb.ToString();
        }

        /// <summary>
        /// The <see cref="WindowTopics.Selection"/> answer.
        /// </summary>
        /// <returns>
        /// The pick, the trace, the Details text, the status bar and the warnings.
        /// </returns>
        public string SelectionAnswer()
        {
            StringBuilder sb = new();
            Line(sb, "picked", Picked.Length > 0 ? Picked + (PickedName.Length > 0 ? " (" + PickedName + ")" : "") : "(nothing)");
            Line(sb, "signal of the pick", PickedSignal.Length > 0 ? PickedSignal : "(none)");
            Line(sb, "traced", Traced.Length > 0 ? Traced : "(none)");
            Line(sb, "picked on the photo", PhotoPick.Length > 0 ? PhotoPick : "(none)");
            Line(sb, "hover text", Hover.Length > 0 ? Hover : "(none)");
            Line(sb, "status bar", Status);
            sb.Append("warnings shown:");
            if (Warnings.Count == 0)
                sb.Append(" (none)");
            sb.Append('\n');
            for (int i = 0; i < Warnings.Count; i++)
                sb.Append("  ").Append(Warnings[i]).Append('\n');
            sb.Append("details panel:\n").Append(Details.Length > 0 ? Details : "(empty)").Append('\n');
            Stamp(sb);
            return sb.ToString();
        }

        private static void Line(StringBuilder sb, string name, string value) => sb.Append(name).Append(": ").Append(value).Append('\n');

        private void Stamp(StringBuilder sb)
            => sb.Append("state version ").Append(Version.ToString(CultureInfo.InvariantCulture))
                .Append(", filled ").Append(UpdatedUtc.ToString("yyyy-MM-dd HH:mm:ss.fff", CultureInfo.InvariantCulture)).Append(" UTC\n");
    }
}

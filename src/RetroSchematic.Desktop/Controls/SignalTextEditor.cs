//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Editing a signal's text in edit mode: its description, where the description is read and
    /// how sure it is, its function tags and its notes. The save is one call into
    /// <see cref="SheetSession.SetSignalInfo"/> (undoable); a refusal is said through <see cref="Said"/>.
    /// </summary>
    public sealed class SignalTextEditor
    {
        // the combo box texts, in the order of the enum they stand for
        internal static readonly string[] SourceKinds = { "the drawing", "a manual", "a reading document", "inferred" };

        // the signal the fields are for; empty when none
        private string _editedSignal = "";

        /// <summary>
        /// Raised with the words for the status line after a save.
        /// </summary>
        public event FactsSaidHandler? Said;

        /// <summary>
        /// Creates the editor for a set of fields.
        /// </summary>
        /// <param name="fields">
        /// The fields: a window's own, or ones made by <see cref="SignalTextFields"/> itself.
        /// </param>
        public SignalTextEditor(SignalTextFields fields)
        {
            Fields = fields;
        }

        /// <summary>
        /// The fields the editor fills and reads.
        /// </summary>
        public SignalTextFields Fields { get; }

        /// <summary>
        /// Fills and shows the fields for a signal, or hides them.
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null hides the fields.
        /// </param>
        /// <param name="n">
        /// The signal; null (nothing of a signal picked, or read-only) hides the fields.
        /// </param>
        /// <param name="key">
        /// The signal's key.
        /// </param>
        public void Show(SheetSession? session, Net? n, string key)
        {
            if (session == null)
                n = null;
            Fields.Panel.IsVisible = n != null;
            _editedSignal = n == null ? "" : key;
            if (n == null)
                return;
            if (Fields.SourceKind.ItemsSource == null)
            {
                Fields.SourceKind.ItemsSource = SourceKinds;
                Fields.SourceConfidence.ItemsSource = FactsEditor.Confidences;
            }
            Fields.Title.Text = "Describe " + session!.NameOf(n);
            Fields.Description.Text = n.Description ?? "";
            DescriptionSource? s = n.DescriptionSource;
            Fields.SourceKind.SelectedIndex = s == null ? 2 : (int)s.Kind;
            Fields.SourceDocument.Text = s?.Document ?? "";
            Fields.SourcePlace.Text = s?.Place ?? "";
            Fields.SourceConfidence.SelectedIndex = s == null ? 0 : (int)s.Confidence;
            Fields.Notes.Text = n.Note ?? "";
            Fields.FunctionTags.Text = SheetSession.TagsLine(n);
        }

        /// <summary>
        /// Saves the fields into the signal they are for (undoable; marks the sheet changed).
        /// Nothing happens when no signal is shown.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        public void Save(SheetSession? session)
        {
            if (session == null || _editedSignal.Length == 0)
                return;
            DescriptionSource source = new()
            {
                Kind = (SourceKind)Math.Max(0, Fields.SourceKind.SelectedIndex),
                Document = string.IsNullOrWhiteSpace(Fields.SourceDocument.Text) ? null : Fields.SourceDocument.Text.Trim(),
                Place = string.IsNullOrWhiteSpace(Fields.SourcePlace.Text) ? null : Fields.SourcePlace.Text.Trim(),
                Confidence = (Confidence)Math.Max(0, Fields.SourceConfidence.SelectedIndex),
            };
            try
            {
                session.SetSignalInfo(_editedSignal, Fields.Description.Text, source, Fields.Notes.Text, Fields.FunctionTags.Text ?? "");
                Said?.Invoke("Saved the text of the signal.");
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
        }
    }
}

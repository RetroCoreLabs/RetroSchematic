//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Editing a signal's and a part's facts from the Details panel in edit mode: a signal's name,
    /// subscript (active level), drive and pull-up; a part's confidence and note, and the
    /// confidence and note of one of its pins. Every change is one call into <see cref="SheetEditor"/> (one undo step), and a
    /// change the file rules refuse shows the reason in the status bar.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The fields and the work are in <see cref="FactsEditor"/>, shared with the web page; this
    /// part gives it the window's two panels, puts the window's named commands on its save
    /// buttons and its words on the status bar.
    /// </para>
    /// </remarks>
    public partial class MainWindow
    {
        // made at first use: the window's panels are there once the XAML is loaded
        private FactsEditor? _factsEditor;

        /// <summary>
        /// The signal facts editor: name, subscript, drive, pull-up (for the tests).
        /// </summary>
        public SignalFactsFields SignalFacts => Facts.SignalFacts;

        /// <summary>
        /// The part editor: the part's confidence and note, and a pin with its confidence and note
        /// (for the tests).
        /// </summary>
        public PartFactsFields PartFacts => Facts.PartFacts;

        /// <summary>
        /// The panel that edits the picked signal's facts (edit mode only).
        /// </summary>
        public StackPanel SignalFactsEditor => SignalFactsPanel;

        /// <summary>
        /// The panel that edits the picked part's and pin's confidence (edit mode only).
        /// </summary>
        public StackPanel PartEditor => PartEditPanel;

        private FactsEditor Facts => _factsEditor ??= MakeFacts();

        /// <summary>
        /// Saves the signal facts editor into the picked signal: name and subscript (a rename),
        /// drive and its confidence, pull-up. Each changed group is one undo step.
        /// </summary>
        /// <returns>
        /// True when every change was taken; false when one was refused (the status bar says why).
        /// </returns>
        public bool SaveSignalFacts() => AfterSave(Facts.SaveSignal(_session));

        /// <summary>
        /// Saves the part editor's part confidence and note into the picked part (one undo step;
        /// an empty note removes it).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status bar says why).
        /// </returns>
        public bool SavePartConfidence() => AfterSave(Facts.SavePart(_session));

        /// <summary>
        /// Saves the part editor's pin confidence and pin note into the pin picked in it (one undo
        /// step; an empty note removes it).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status bar says why).
        /// </returns>
        public bool SavePinConfidence() => AfterSave(Facts.SavePin(_session));

        // fills and shows the signal facts editor for a signal, or hides it (null or read-only)
        private void ShowSignalFacts(Net? n, string key) => Facts.ShowSignal(_session, n, key);

        // fills and shows the part editor for the picked part, or hides it
        private void ShowPartEditor(string owner) => Facts.ShowPart(_session, owner);

        private FactsEditor MakeFacts()
        {
            FactsEditor facts = new(SignalFactsPanel, PartEditPanel);
            facts.Said += OnFactsSaid;
            facts.ButtonMade += OnFactsButtonMade;
            return facts;
        }

        // a save that got as far as the card (taken or refused) brings the window's buttons up to date
        private bool AfterSave(bool taken)
        {
            if (Facts.Tried)
                ShowEditState();
            return taken;
        }

        private void OnFactsSaid(string text) => StatusText.Text = text;

        // each time the editor is filled it makes its save button anew: the command lets go of
        // the old button and takes the new one
        private void OnFactsButtonMade(string which, Button button)
        {
            if (which == FactsEditor.SignalButton)
            {
                DetachAll("ui.details.save-signal");
                Bind("ui.details.save-signal", button, (s, e) => SaveSignalFacts());
            }
            else if (which == FactsEditor.PartButton)
            {
                DetachAll("ui.details.save-part");
                Bind("ui.details.save-part", button, (s, e) => SavePartConfidence());
            }
            else if (which == FactsEditor.PinButton)
            {
                DetachAll("ui.details.save-pin");
                Bind("ui.details.save-pin", button, (s, e) => SavePinConfidence());
            }
        }
    }
}

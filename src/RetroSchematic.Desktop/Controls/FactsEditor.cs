//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Layout;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Editing a signal's and a part's facts in edit mode: a signal's name, subscript (active
    /// level), drive and pull-up; a part's confidence and note, and the confidence and note of
    /// one of its pins.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Every change is one call into <see cref="SheetEditor"/> (one undo step), and a change the
    /// file rules refuse is said through <see cref="Said"/>. The editor fills two panels its host
    /// gives it; the desktop window and the web page both have them in their right panel.
    /// </para>
    /// </remarks>
    public sealed class FactsEditor
    {
        // the combo box texts, in the order of the enums they stand for
        internal static readonly string[] Levels = { "1 (active high)", "0 (active low)", "none" };
        internal static readonly string[] Drives = { "not known", "normal output", "open-collector shared", "open-collector, high voltage", "three-state bus", "no driver on the sheet" };
        internal static readonly string[] DriveConfidences = { "not written", "read", "inferred", "open" };
        internal static readonly string[] Confidences = { "read", "inferred", "open" };

        private readonly StackPanel _signalPanel;
        private readonly StackPanel _partPanel;

        // the signal the facts editor is for, and the part the part editor is for
        private string _factsSignal = "";
        private string _editedPart = "";
        private readonly List<string> _editedPartPins = new();
        private List<Confidence> _editedPinConfidences = new();
        private readonly List<string> _editedPinNotes = new();

        /// <summary>
        /// Names the Save signal button in <see cref="ButtonMade"/>.
        /// </summary>
        public const string SignalButton = "signal";

        /// <summary>
        /// Names the Save part button in <see cref="ButtonMade"/>.
        /// </summary>
        public const string PartButton = "part";

        /// <summary>
        /// Names the Save pin button in <see cref="ButtonMade"/>.
        /// </summary>
        public const string PinButton = "pin";

        /// <summary>
        /// Raised with the words for the status line after a save: what was saved, or the reason
        /// it was refused.
        /// </summary>
        public event FactsSaidHandler? Said;

        /// <summary>
        /// Raised for each save button the editor makes, before the button is shown.
        /// </summary>
        public event FactsButtonHandler? ButtonMade;

        /// <summary>
        /// Creates the editor for two panels of its host.
        /// </summary>
        /// <param name="signalPanel">
        /// The panel that gets the picked signal's fields.
        /// </param>
        /// <param name="partPanel">
        /// The panel that gets the picked part's and pin's fields.
        /// </param>
        public FactsEditor(StackPanel signalPanel, StackPanel partPanel)
        {
            _signalPanel = signalPanel;
            _partPanel = partPanel;
        }

        /// <summary>
        /// The signal facts fields: name, subscript, drive, pull-up.
        /// </summary>
        public SignalFactsFields SignalFacts { get; } = new();

        /// <summary>
        /// The part fields: the part's confidence and note, and a pin with its confidence and note.
        /// </summary>
        public PartFactsFields PartFacts { get; } = new();

        /// <summary>
        /// True when the last save call got as far as changing the card (taken or refused); false
        /// when it had nothing to save. The host brings its buttons up to date after a save that tried.
        /// </summary>
        public bool Tried { get; private set; }

        /// <summary>
        /// Saves the signal fields into the signal they are for: name and subscript (a rename),
        /// drive and its confidence, pull-up. Each changed group is one undo step.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when every change was taken; false when one was refused (<see cref="Said"/> says why).
        /// </returns>
        public bool SaveSignal(SheetSession? session)
        {
            Tried = false;
            if (session == null || _factsSignal.Length == 0)
                return false;
            SheetEditor ed = session.Editor;
            Net? n = ed.FindNetByKey(_factsSignal);
            if (n == null)
                return false;
            string name = (SignalFacts.Name.Text ?? "").Trim();
            ActiveLevel level = (ActiveLevel)Math.Max(0, SignalFacts.Level.SelectedIndex);
            LineDrive? drive = SignalFacts.Drive.SelectedIndex <= 0 ? null : (LineDrive)(SignalFacts.Drive.SelectedIndex - 1);
            Confidence? dc = SignalFacts.DriveConfidence.SelectedIndex <= 0 ? null : (Confidence)(SignalFacts.DriveConfidence.SelectedIndex - 1);
            string pull = (SignalFacts.PullUp.Text ?? "").Trim();
            string key = _factsSignal;
            Tried = true;
            try
            {
                // the order matters for the file rule "a pull-up only on an open-collector line":
                // a pull-up removed goes before the drive changes, a pull-up added after it
                if (pull.Length == 0 && n.PullUp != null)
                    key = ed.SetNet(key, null, null, null, null, "");
                if (drive != n.Drive || dc != n.DriveConfidence)
                    ed.SetNetDrive(key, drive, dc);
                if (pull.Length > 0 && pull != n.PullUp)
                    key = ed.SetNet(key, null, null, null, null, pull);
                if (name != n.Name || level != n.Active)
                    key = ed.SetNet(key, name, level, null, null, null);
                Said?.Invoke("Saved signal " + key + ".");
                _factsSignal = key;
                if (session.Selected != "net:" + key)
                    session.Select("net:" + key);
                return true;
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Saves the part's confidence and note into the part the fields are for (one undo step;
        /// an empty note removes it).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when taken; false when refused (<see cref="Said"/> says why).
        /// </returns>
        public bool SavePart(SheetSession? session)
        {
            Tried = false;
            if (session == null || _editedPart.Length == 0)
                return false;
            Tried = true;
            try
            {
                session.Editor.SetPartInfo(_editedPart, null, null, (Confidence)Math.Max(0, PartFacts.Confidence.SelectedIndex), PartFacts.Note.Text ?? "");
                Said?.Invoke("Saved part " + _editedPart + ".");
                return true;
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Saves the pin confidence and pin note into the pin picked in the fields (one undo step;
        /// an empty note removes it).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when taken; false when refused (<see cref="Said"/> says why).
        /// </returns>
        public bool SavePin(SheetSession? session)
        {
            Tried = false;
            if (session == null || PartFacts.Pin.SelectedIndex < 0 || PartFacts.Pin.SelectedIndex >= _editedPartPins.Count)
                return false;
            string pin = _editedPartPins[PartFacts.Pin.SelectedIndex];
            Tried = true;
            try
            {
                session.Editor.SetPinConfidence(pin, (Confidence)Math.Max(0, PartFacts.PinConfidence.SelectedIndex), PartFacts.PinNote.Text ?? "");
                Said?.Invoke("Saved pin " + pin + ".");
                return true;
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Fills and shows the signal fields for a signal, or hides them.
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
        public void ShowSignal(SheetSession? session, Net? n, string key)
        {
            if (session == null)
                n = null;
            _signalPanel.Children.Clear();
            _signalPanel.IsVisible = n != null;
            _factsSignal = n == null ? "" : key;
            if (n == null)
                return;
            _signalPanel.Children.Add(new TextBlock { Text = "Signal " + session!.NameOf(n), Classes = { "section" } });
            SignalFacts.Name.Text = n.Name;
            SignalFacts.Level.SelectedIndex = (int)n.Active;
            SignalFacts.Drive.SelectedIndex = n.Drive == null ? 0 : (int)n.Drive.Value + 1;
            SignalFacts.DriveConfidence.SelectedIndex = n.DriveConfidence == null ? 0 : (int)n.DriveConfidence.Value + 1;
            SignalFacts.PullUp.Text = n.PullUp ?? "";
            _signalPanel.Children.Add(Relabelled("Name", SignalFacts.Name));
            _signalPanel.Children.Add(Relabelled("Subscript", SignalFacts.Level));
            _signalPanel.Children.Add(Relabelled("Drive", SignalFacts.Drive));
            _signalPanel.Children.Add(Relabelled("How sure", SignalFacts.DriveConfidence));
            _signalPanel.Children.Add(Relabelled("Pull-up", SignalFacts.PullUp));
            Button save = new() { Content = "Save signal" };
            ButtonMade?.Invoke(SignalButton, save);
            _signalPanel.Children.Add(save);
        }

        /// <summary>
        /// Fills and shows the part fields for the picked part, or hides them (no part picked,
        /// or read-only).
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null hides the fields.
        /// </param>
        /// <param name="owner">
        /// What is picked, e.g. <c>part:13E</c>.
        /// </param>
        public void ShowPart(SheetSession? session, string owner)
        {
            _partPanel.Children.Clear();
            _editedPartPins.Clear();
            _editedPinNotes.Clear();
            string reference = owner.StartsWith("part:", StringComparison.Ordinal) ? owner.Substring(5) : "";
            Part? p = session == null || session.Editor.ReadOnly || reference.Length == 0 ? null : session.Editor.FindPart(reference);
            _partPanel.IsVisible = p != null;
            _editedPart = p == null ? "" : reference;
            if (p == null)
                return;
            _partPanel.Children.Add(new TextBlock { Text = "Edit part " + reference, Classes = { "section" } });
            PartFacts.Confidence.SelectedIndex = (int)p.Confidence;
            _partPanel.Children.Add(Relabelled("How sure", PartFacts.Confidence));
            PartFacts.Note.Text = p.Note ?? "";
            _partPanel.Children.Add(Relabelled("Note", PartFacts.Note));
            Button savePart = new() { Content = "Save part" };
            ButtonMade?.Invoke(PartButton, savePart);
            _partPanel.Children.Add(savePart);

            // the part's pins that are on a signal, each with its confidence
            List<string> texts = new();
            List<Confidence> confs = new();
            string prefix = reference + ".";
            List<Net> nets = session!.Editor.Netlist.Nets;
            for (int i = 0; i < nets.Count; i++)
            {
                for (int j = 0; j < nets[i].Pins.Count; j++)
                {
                    PinReference r = nets[i].Pins[j];
                    if (r.At.StartsWith(prefix, StringComparison.Ordinal) && r.At.LastIndexOf('.') == reference.Length)
                    {
                        _editedPartPins.Add(r.At);
                        texts.Add(r.At + "  " + nets[i].Name);
                        confs.Add(r.Confidence);
                        _editedPinNotes.Add(r.Note ?? "");
                    }
                }
            }
            if (_editedPartPins.Count == 0)
                return;
            PartFacts.Pin.ItemsSource = texts;
            PartFacts.Pin.SelectionChanged -= OnFactsPinPicked;
            PartFacts.Pin.SelectedIndex = 0;
            PartFacts.PinConfidence.SelectedIndex = (int)confs[0];
            PartFacts.PinNote.Text = _editedPinNotes[0];
            _editedPinConfidences = confs;
            PartFacts.Pin.SelectionChanged += OnFactsPinPicked;
            _partPanel.Children.Add(Relabelled("Pin", PartFacts.Pin));
            _partPanel.Children.Add(Relabelled("How sure", PartFacts.PinConfidence));
            _partPanel.Children.Add(Relabelled("Pin note", PartFacts.PinNote));
            Button savePin = new() { Content = "Save pin" };
            ButtonMade?.Invoke(PinButton, savePin);
            _partPanel.Children.Add(savePin);
        }

        /// <summary>
        /// Makes a text box with a hint in it that wraps long text.
        /// </summary>
        /// <param name="text">
        /// The text to start with; null for none.
        /// </param>
        /// <param name="placeholder">
        /// The hint shown while the box is empty.
        /// </param>
        /// <returns>
        /// The box.
        /// </returns>
        internal static TextBox Box(string? text, string placeholder)
        {
            TextBox t = new() { Text = text ?? "", PlaceholderText = placeholder, TextWrapping = Avalonia.Media.TextWrapping.Wrap };
            return t;
        }

        /// <summary>
        /// Makes a row of a label, 80 wide, and a control that takes the rest.
        /// </summary>
        /// <param name="label">
        /// The label's text.
        /// </param>
        /// <param name="c">
        /// The control.
        /// </param>
        /// <returns>
        /// The row.
        /// </returns>
        internal static Grid Labelled(string label, Control c)
        {
            Grid g = new() { ColumnSpacing = 6 };
            g.ColumnDefinitions.Add(new ColumnDefinition(new GridLength(80)));
            g.ColumnDefinitions.Add(new ColumnDefinition(1, GridUnitType.Star));
            TextBlock l = new() { Text = label, VerticalAlignment = VerticalAlignment.Center };
            Grid.SetColumn(c, 1);
            g.Children.Add(l);
            g.Children.Add(c);
            return g;
        }

        /// <summary>
        /// Makes a combo box with a list of texts and a tip.
        /// </summary>
        /// <param name="items">
        /// The texts.
        /// </param>
        /// <param name="tip">
        /// The tip.
        /// </param>
        /// <returns>
        /// The combo box.
        /// </returns>
        internal static ComboBox Combo(string[] items, string tip)
        {
            ComboBox c = new() { ItemsSource = items, HorizontalAlignment = HorizontalAlignment.Stretch };
            ToolTip.SetTip(c, tip);
            return c;
        }

        private void OnFactsPinPicked(object? sender, SelectionChangedEventArgs e)
        {
            int i = PartFacts.Pin.SelectedIndex;
            if (i >= 0 && i < _editedPinConfidences.Count)
            {
                PartFacts.PinConfidence.SelectedIndex = (int)_editedPinConfidences[i];
                PartFacts.PinNote.Text = _editedPinNotes[i];
            }
        }

        // the editor's fields are kept between picks, so one is taken out of the row it was in
        // before it goes into a new one (a control has one parent)
        private static Grid Relabelled(string label, Control c)
        {
            if (c.Parent is Panel old)
                old.Children.Remove(c);
            return Labelled(label, c);
        }
    }
}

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

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Editing a signal's and a part's facts from the Details panel in edit mode: a signal's name,
    /// subscript (active level), drive and pull-up; a part's confidence and note, and the
    /// confidence and note of one of its pins. Every change is one call into <see cref="SheetEditor"/> (one undo step), and a
    /// change the file rules refuse shows the reason in the status bar.
    /// </summary>
    public partial class MainWindow
    {
        // the combo box texts, in the order of the enums they stand for
        private static readonly string[] s_levels = { "1 (active high)", "0 (active low)", "none" };
        private static readonly string[] s_drives = { "not known", "normal output", "open-collector shared", "open-collector, high voltage", "three-state bus", "no driver on the sheet" };
        private static readonly string[] s_driveConfidences = { "not written", "read", "inferred", "open" };

        // the signal the facts editor is for, and the part the part editor is for
        private string _factsSignal = "";
        private string _editedPart = "";
        private readonly List<string> _editedPartPins = new();
        private List<Confidence> _editedPinConfidences = new();
        private readonly List<string> _editedPinNotes = new();

        /// <summary>
        /// The signal facts editor: name, subscript, drive, pull-up (for the tests).
        /// </summary>
        public SignalFactsFields SignalFacts { get; } = new();

        /// <summary>
        /// The part editor: the part's confidence and note, and a pin with its confidence and note
        /// (for the tests).
        /// </summary>
        public PartFactsFields PartFacts { get; } = new();

        /// <summary>
        /// The panel that edits the picked signal's facts (edit mode only).
        /// </summary>
        public StackPanel SignalFactsEditor => SignalFactsPanel;

        /// <summary>
        /// The panel that edits the picked part's and pin's confidence (edit mode only).
        /// </summary>
        public StackPanel PartEditor => PartEditPanel;

        /// <summary>
        /// Saves the signal facts editor into the picked signal: name and subscript (a rename),
        /// drive and its confidence, pull-up. Each changed group is one undo step.
        /// </summary>
        /// <returns>
        /// True when every change was taken; false when one was refused (the status bar says why).
        /// </returns>
        public bool SaveSignalFacts()
        {
            if (_session == null || _factsSignal.Length == 0)
                return false;
            SheetEditor ed = _session.Editor;
            Net? n = ed.FindNetByKey(_factsSignal);
            if (n == null)
                return false;
            string name = (SignalFacts.Name.Text ?? "").Trim();
            ActiveLevel level = (ActiveLevel)Math.Max(0, SignalFacts.Level.SelectedIndex);
            LineDrive? drive = SignalFacts.Drive.SelectedIndex <= 0 ? null : (LineDrive)(SignalFacts.Drive.SelectedIndex - 1);
            Confidence? dc = SignalFacts.DriveConfidence.SelectedIndex <= 0 ? null : (Confidence)(SignalFacts.DriveConfidence.SelectedIndex - 1);
            string pull = (SignalFacts.PullUp.Text ?? "").Trim();
            string key = _factsSignal;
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
                StatusText.Text = "Saved signal " + key + ".";
                _factsSignal = key;
                if (_session.Selected != "net:" + key)
                    _session.Select("net:" + key);
                return true;
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
                return false;
            }
            finally
            {
                ShowEditState();
            }
        }

        /// <summary>
        /// Saves the part editor's part confidence and note into the picked part (one undo step;
        /// an empty note removes it).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status bar says why).
        /// </returns>
        public bool SavePartConfidence()
        {
            if (_session == null || _editedPart.Length == 0)
                return false;
            try
            {
                _session.Editor.SetPartInfo(_editedPart, null, null, (Confidence)Math.Max(0, PartFacts.Confidence.SelectedIndex), PartFacts.Note.Text ?? "");
                StatusText.Text = "Saved part " + _editedPart + ".";
                return true;
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
                return false;
            }
            finally
            {
                ShowEditState();
            }
        }

        /// <summary>
        /// Saves the part editor's pin confidence and pin note into the pin picked in it (one undo
        /// step; an empty note removes it).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status bar says why).
        /// </returns>
        public bool SavePinConfidence()
        {
            if (_session == null || PartFacts.Pin.SelectedIndex < 0 || PartFacts.Pin.SelectedIndex >= _editedPartPins.Count)
                return false;
            string pin = _editedPartPins[PartFacts.Pin.SelectedIndex];
            try
            {
                _session.Editor.SetPinConfidence(pin, (Confidence)Math.Max(0, PartFacts.PinConfidence.SelectedIndex), PartFacts.PinNote.Text ?? "");
                StatusText.Text = "Saved pin " + pin + ".";
                return true;
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
                return false;
            }
            finally
            {
                ShowEditState();
            }
        }

        // fills and shows the signal facts editor for a signal, or hides it (null or read-only)
        private void ShowSignalFacts(Net? n, string key)
        {
            SignalFactsPanel.Children.Clear();
            SignalFactsPanel.IsVisible = n != null;
            _factsSignal = n == null ? "" : key;
            if (n == null)
                return;
            SignalFactsPanel.Children.Add(new TextBlock { Text = "Signal " + _session!.NameOf(n), Classes = { "fluent-text-header" } });
            SignalFacts.Name.Text = n.Name;
            SignalFacts.Level.SelectedIndex = (int)n.Active;
            SignalFacts.Drive.SelectedIndex = n.Drive == null ? 0 : (int)n.Drive.Value + 1;
            SignalFacts.DriveConfidence.SelectedIndex = n.DriveConfidence == null ? 0 : (int)n.DriveConfidence.Value + 1;
            SignalFacts.PullUp.Text = n.PullUp ?? "";
            SignalFactsPanel.Children.Add(Relabelled("Name", SignalFacts.Name));
            SignalFactsPanel.Children.Add(Relabelled("Subscript", SignalFacts.Level));
            SignalFactsPanel.Children.Add(Relabelled("Drive", SignalFacts.Drive));
            SignalFactsPanel.Children.Add(Relabelled("How sure", SignalFacts.DriveConfidence));
            SignalFactsPanel.Children.Add(Relabelled("Pull-up", SignalFacts.PullUp));
            Button save = new() { Content = "Save signal" };
            save.Classes.Add("fluent-button");
            save.Click += (s, e) => SaveSignalFacts();
            SignalFactsPanel.Children.Add(save);
        }

        // fills and shows the part editor for the picked part, or hides it
        private void ShowPartEditor(string owner)
        {
            PartEditPanel.Children.Clear();
            _editedPartPins.Clear();
            _editedPinNotes.Clear();
            string reference = owner.StartsWith("part:", StringComparison.Ordinal) ? owner.Substring(5) : "";
            Part? p = _session == null || _session.Editor.ReadOnly || reference.Length == 0 ? null : _session.Editor.FindPart(reference);
            PartEditPanel.IsVisible = p != null;
            _editedPart = p == null ? "" : reference;
            if (p == null)
                return;
            PartEditPanel.Children.Add(new TextBlock { Text = "Edit part " + reference, Classes = { "fluent-text-header" } });
            PartFacts.Confidence.SelectedIndex = (int)p.Confidence;
            PartEditPanel.Children.Add(Relabelled("How sure", PartFacts.Confidence));
            PartFacts.Note.Text = p.Note ?? "";
            PartEditPanel.Children.Add(Relabelled("Note", PartFacts.Note));
            Button savePart = new() { Content = "Save part" };
            savePart.Classes.Add("fluent-button");
            savePart.Click += (s, e) => SavePartConfidence();
            PartEditPanel.Children.Add(savePart);

            // the part's pins that are on a signal, each with its confidence
            List<string> texts = new();
            List<Confidence> confs = new();
            string prefix = reference + ".";
            List<Net> nets = _session!.Editor.Netlist.Nets;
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
            PartEditPanel.Children.Add(Relabelled("Pin", PartFacts.Pin));
            PartEditPanel.Children.Add(Relabelled("How sure", PartFacts.PinConfidence));
            PartEditPanel.Children.Add(Relabelled("Pin note", PartFacts.PinNote));
            Button savePin = new() { Content = "Save pin" };
            savePin.Classes.Add("fluent-button");
            savePin.Click += (s, e) => SavePinConfidence();
            PartEditPanel.Children.Add(savePin);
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

        private static ComboBox Combo(string[] items, string tip)
        {
            ComboBox c = new() { ItemsSource = items, HorizontalAlignment = HorizontalAlignment.Stretch };
            c.Classes.Add("fluent-combobox");
            ToolTip.SetTip(c, tip);
            return c;
        }

        /// <summary>
        /// The fields of the signal facts editor.
        /// </summary>
        public sealed class SignalFactsFields
        {
            /// <summary>
            /// The signal's name, without subscript.
            /// </summary>
            public TextBox Name { get; } = Box(null, "name, e.g. BD3");

            /// <summary>
            /// The subscript: 1 (active high), 0 (active low) or none.
            /// </summary>
            public ComboBox Level { get; } = Combo(s_levels, "The ND subscript: 1 = active when high, 0 = active when low");

            /// <summary>
            /// What drives the line; the first item is "not known".
            /// </summary>
            public ComboBox Drive { get; } = Combo(s_drives, "What kind of output drives the line");

            /// <summary>
            /// How sure the drive is; the first item is "not written".
            /// </summary>
            public ComboBox DriveConfidence { get; } = Combo(s_driveConfidences, "How sure the drive is");

            /// <summary>
            /// The pull-up resistor (only on an open-collector line).
            /// </summary>
            public TextBox PullUp { get; } = Box(null, "pull-up, e.g. 1k to +5V (open-collector only)");
        }

        /// <summary>
        /// The fields of the part editor.
        /// </summary>
        public sealed class PartFactsFields
        {
            /// <summary>
            /// How sure the part's reading is.
            /// </summary>
            public ComboBox Confidence { get; } = Combo(s_confidences, "How sure the part's reading is");

            /// <summary>
            /// One of the part's pins that is on a signal.
            /// </summary>
            public ComboBox Pin { get; } = Combo(Array.Empty<string>(), "The pin to set");

            /// <summary>
            /// How sure the picked pin's reading is.
            /// </summary>
            public ComboBox PinConfidence { get; } = Combo(s_confidences, "How sure the pin's reading is");

            /// <summary>
            /// The part's note (free text; empty removes it).
            /// </summary>
            public TextBox Note { get; } = Box(null, "note on the part");

            /// <summary>
            /// The picked pin's note (free text; empty removes it).
            /// </summary>
            public TextBox PinNote { get; } = Box(null, "note on the pin");
        }
    }
}

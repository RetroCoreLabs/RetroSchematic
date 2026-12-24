//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Globalization;
using Avalonia.Controls;
using Avalonia.Layout;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Editing a switch block in edit mode: what the block sets, the bit a lever that is on
    /// gives, the usual setting, and for each lever its signal, its bit and how it is set. The
    /// save is one call into <see cref="SheetEditor.SetSwitch"/> (undoable); a refusal is said
    /// through <see cref="Said"/>.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The editor fills a panel its host gives it and builds the fields anew for each switch
    /// block shown, since blocks differ in their number of levers. Each time it makes the save
    /// button it hands it to its host through <see cref="ButtonMade"/>.
    /// </para>
    /// </remarks>
    public sealed class SwitchEditor
    {
        private static readonly string[] s_onMeansValues = { "0", "1", "open" };
        private static readonly string[] s_settingValues = { "on", "off", "open" };

        private readonly StackPanel _panel;
        private readonly List<TextBox> _signals = new();
        private readonly List<TextBox> _bits = new();
        private readonly List<ComboBox> _settings = new();

        // the board position of the switch block the fields are for; empty when none
        private string _shown = "";
        private TextBox? _function;
        private ComboBox? _onMeans;
        private TextBox? _typical;

        /// <summary>
        /// The name <see cref="ButtonMade"/> gives for the Save switch button.
        /// </summary>
        public const string SwitchButton = "switch";

        /// <summary>
        /// Raised with the words for the status line after a save.
        /// </summary>
        public event FactsSaidHandler? Said;

        /// <summary>
        /// Raised each time the Save switch button is made.
        /// </summary>
        public event FactsButtonHandler? ButtonMade;

        /// <summary>
        /// Creates the editor over a panel.
        /// </summary>
        /// <param name="panel">
        /// The panel the fields go in; the editor shows and hides it.
        /// </param>
        public SwitchEditor(StackPanel panel)
        {
            _panel = panel;
        }

        /// <summary>
        /// The panel the fields are in.
        /// </summary>
        public StackPanel Panel => _panel;

        /// <summary>
        /// Builds and shows the fields for a switch block, or hides the panel.
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null, or one that takes no changes, hides the panel.
        /// </param>
        /// <param name="s">
        /// The switch block; null hides the panel.
        /// </param>
        public void Show(SheetSession? session, SwitchBlock? s)
        {
            _panel.Children.Clear();
            _signals.Clear();
            _bits.Clear();
            _settings.Clear();
            _function = null;
            _shown = "";
            _panel.IsVisible = s != null && session != null && !session.Editor.ReadOnly;
            if (!_panel.IsVisible)
                return;
            _shown = s!.Ref;
            _panel.Children.Add(new TextBlock { Text = "Edit switch " + s.Ref, Classes = { "section" } });
            _function = FactsEditor.Box(s.Function, "What the block sets");
            _panel.Children.Add(_function);
            _onMeans = new ComboBox { ItemsSource = s_onMeansValues, SelectedItem = s.OnMeans ?? "open", HorizontalAlignment = HorizontalAlignment.Stretch };
            ToolTip.SetTip(_onMeans, "The bit a lever that is on (closed) gives: 0, 1, or open when not known");
            _panel.Children.Add(FactsEditor.Labelled("On means", _onMeans));
            _typical = FactsEditor.Box(s.Typical, "The usual setting, and where that comes from");
            _panel.Children.Add(_typical);
            for (int i = 0; i < s.LeverCount; i++)
            {
                SwitchLever? l = LeverOf(s, i + 1);
                TextBox sig = FactsEditor.Box(l?.Signal, "signal");
                TextBox bit = FactsEditor.Box(l?.Bit, "bit");
                ComboBox set = new() { ItemsSource = s_settingValues, SelectedItem = l?.Setting ?? "open", MinWidth = 74 };
                Grid g = new() { ColumnSpacing = 4 };
                g.ColumnDefinitions.Add(new ColumnDefinition(new GridLength(52)));
                g.ColumnDefinitions.Add(new ColumnDefinition(1, GridUnitType.Star));
                g.ColumnDefinitions.Add(new ColumnDefinition(1, GridUnitType.Star));
                g.ColumnDefinitions.Add(new ColumnDefinition(GridLength.Auto));
                TextBlock name = new() { Text = "Lever " + (i + 1).ToString(CultureInfo.InvariantCulture), VerticalAlignment = VerticalAlignment.Center };
                Grid.SetColumn(sig, 1);
                Grid.SetColumn(bit, 2);
                Grid.SetColumn(set, 3);
                g.Children.Add(name);
                g.Children.Add(sig);
                g.Children.Add(bit);
                g.Children.Add(set);
                _panel.Children.Add(g);
                _signals.Add(sig);
                _bits.Add(bit);
                _settings.Add(set);
            }
            Button save = new() { Content = "Save switch" };
            ButtonMade?.Invoke(SwitchButton, save);
            _panel.Children.Add(save);
        }

        /// <summary>
        /// Saves the fields into the switch block they are for (undoable). Levers keep their
        /// confidence and note; a lever typed in for the first time is "open".
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when the save got as far as the card (taken or refused); the host then brings its
        /// buttons up to date. False when no switch block is shown or the card no longer has it.
        /// </returns>
        public bool Save(SheetSession? session)
        {
            if (session == null || _shown.Length == 0 || _function == null)
                return false;
            SwitchBlock? old = session.Editor.FindSwitch(_shown);
            if (old == null)
                return false;
            SwitchBlock s = NetlistReader.Clone(old);
            s.Function = Clean(_function.Text);
            s.OnMeans = _onMeans?.SelectedItem as string;
            s.Typical = Clean(_typical?.Text);
            List<SwitchLever> levers = new();
            for (int i = 0; i < _signals.Count; i++)
            {
                SwitchLever l = LeverOf(s, i + 1) ?? new SwitchLever { Number = i + 1, Confidence = Confidence.Open };
                l.Signal = Clean(_signals[i].Text);
                l.Bit = Clean(_bits[i].Text);
                l.Setting = _settings[i].SelectedItem as string;
                levers.Add(l);
            }
            s.Levers = levers;
            try
            {
                session.Editor.SetSwitch(s);
                Said?.Invoke("Saved switch " + s.Ref + ".");
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
            return true;
        }

        private static SwitchLever? LeverOf(SwitchBlock s, int number)
        {
            for (int i = 0; i < s.Levers.Count; i++)
            {
                if (s.Levers[i].Number == number)
                    return s.Levers[i];
            }
            return null;
        }

        private static string? Clean(string? text) => string.IsNullOrWhiteSpace(text) ? null : text.Trim();
    }
}

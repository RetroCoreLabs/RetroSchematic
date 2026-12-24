//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Asks for a passive part (resistor, capacitor, diode, strap, resistor pack, DIP switch):
    /// its type, its name on the drawing or the part it serves, its value and tolerance.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The panel holds no logic: the part is made by <see cref="SheetEditor.AddPassive"/>, which
    /// also refuses what is wrong. The desktop program shows the panel in a window, the web page
    /// under the drawing.
    /// </para>
    /// </remarks>
    public sealed class AddPassivePanel : UserControl
    {
        private readonly SheetSession? _session;
        private readonly TextBox _valueBox = new() { Width = 170, PlaceholderText = "e.g. 1k" };
        private readonly TextBox _toleranceBox = new() { Width = 170, PlaceholderText = "e.g. 5%" };

        /// <summary>
        /// Raised when the part was added or Cancel was pressed.
        /// </summary>
        public event PanelClosedHandler? Closed;

        /// <summary>
        /// Creates the panel for a sheet.
        /// </summary>
        /// <param name="session">
        /// The open sheet; null only for the designer, and then nothing can be added.
        /// </param>
        public AddPassivePanel(SheetSession? session)
        {
            _session = session;
            OkButton.Classes.Add("accent");

            StackPanel buttons = new() { Orientation = Orientation.Horizontal, HorizontalAlignment = HorizontalAlignment.Right, Spacing = 6 };
            buttons.Children.Add(OkButton);
            buttons.Children.Add(CancelButton);
            Border buttonRow = new() { Child = buttons };
            buttonRow.Classes.Add("dialog-buttons");

            StackPanel values = new() { Orientation = Orientation.Horizontal, Spacing = 6 };
            values.Children.Add(_valueBox);
            values.Children.Add(_toleranceBox);

            StackPanel fields = new() { Spacing = 6 };
            fields.Children.Add(new TextBlock { Text = "Type: R, C, C-POL, D, STRAP, RN-SIP-n or SW-DIP-n" });
            fields.Children.Add(TypeBox);
            fields.Children.Add(new TextBlock { Text = "Name on the drawing (empty when it has none)" });
            fields.Children.Add(NameBox);
            fields.Children.Add(new TextBlock { Text = "Part it serves (needed when it has no name)" });
            fields.Children.Add(ServesBox);
            fields.Children.Add(new TextBlock { Text = "Value and tolerance as written (may be empty)" });
            fields.Children.Add(values);

            DockPanel all = new() { Margin = new Thickness(10) };
            DockPanel.SetDock(buttonRow, Dock.Bottom);
            DockPanel.SetDock(ProblemText, Dock.Bottom);
            all.Children.Add(buttonRow);
            all.Children.Add(ProblemText);
            // the fields scroll when the panel is lower than they are (under the drawing in the web page)
            all.Children.Add(new ScrollViewer { Content = fields });
            Content = all;
        }

        /// <summary>
        /// The Add button.
        /// </summary>
        public Button OkButton { get; } = new() { Content = "Add" };

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton { get; } = new() { Content = "Cancel" };

        /// <summary>
        /// The box for the part's type.
        /// </summary>
        public TextBox TypeBox { get; } = new() { PlaceholderText = "e.g. R" };

        /// <summary>
        /// The box for the part's name on the drawing.
        /// </summary>
        public TextBox NameBox { get; } = new() { PlaceholderText = "e.g. R12" };

        /// <summary>
        /// The box for the part it serves.
        /// </summary>
        public TextBox ServesBox { get; } = new() { PlaceholderText = "e.g. 15E" };

        /// <summary>
        /// The line that says why the part was refused.
        /// </summary>
        public TextBlock ProblemText { get; } = new() { TextWrapping = TextWrapping.Wrap };

        /// <summary>
        /// The new part's reference once it is added; null otherwise.
        /// </summary>
        public string? Added { get; private set; }

        /// <summary>
        /// The reason the last try was refused; empty when it was not.
        /// </summary>
        public string Problem => ProblemText.Text ?? "";

        /// <summary>
        /// Fills the fields.
        /// </summary>
        /// <param name="type">
        /// The catalogue type.
        /// </param>
        /// <param name="name">
        /// The name on the drawing; empty for none.
        /// </param>
        /// <param name="serves">
        /// The part it serves; empty for none.
        /// </param>
        /// <param name="value">
        /// The value as written; empty for none.
        /// </param>
        /// <param name="tolerance">
        /// The tolerance as written; empty for none.
        /// </param>
        public void Fill(string type, string name, string serves, string value, string tolerance)
        {
            TypeBox.Text = type;
            NameBox.Text = name;
            ServesBox.Text = serves;
            _valueBox.Text = value;
            _toleranceBox.Text = tolerance;
        }

        /// <summary>
        /// Adds the part with what is typed. On a refusal the reason is shown and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the part was added.
        /// </returns>
        public bool TryAdd()
        {
            if (_session == null)
                return false;
            try
            {
                Added = _session.Editor.AddPassive(Field(TypeBox) ?? "", Field(NameBox), Field(ServesBox), Field(_valueBox), Field(_toleranceBox));
                ProblemText.Text = "";
                return true;
            }
            catch (SheetEditException e)
            {
                ProblemText.Text = e.Message;
                return false;
            }
        }

        /// <summary>
        /// What the Add button does: adds the part and, when that worked, ends the panel.
        /// </summary>
        public void Ok()
        {
            if (TryAdd())
                Closed?.Invoke();
        }

        /// <summary>
        /// What the Cancel button does: ends the panel with nothing added.
        /// </summary>
        public void Cancel() => Closed?.Invoke();

        /// <summary>
        /// Puts the panel's own actions on its buttons, for a host without named commands (the
        /// web page). The desktop window puts the main window's named commands there instead.
        /// </summary>
        public void WireButtons()
        {
            OkButton.Click += OnOkClick;
            CancelButton.Click += OnCancelClick;
        }

        private void OnOkClick(object? sender, RoutedEventArgs e) => Ok();

        private void OnCancelClick(object? sender, RoutedEventArgs e) => Cancel();

        // an empty field means "not given"
        private static string? Field(TextBox box)
        {
            string t = (box.Text ?? "").Trim();
            return t.Length == 0 ? null : t;
        }
    }
}

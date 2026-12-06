//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The Add passive part dialog (edit mode): type, name or the part it serves, value and
    /// tolerance. The part is made by <see cref="SheetEditor.AddPassive"/>, the same call the MCP
    /// tool <c>add_passive</c> makes; a refusal is shown and the dialog stays open.
    /// </summary>
    public partial class AddPassiveWindow : Window
    {
        private readonly SheetSession? _session;

        /// <summary>
        /// For the designer only.
        /// </summary>
        public AddPassiveWindow()
        {
            InitializeComponent();
        }

        /// <summary>
        /// The dialog for one open sheet.
        /// </summary>
        /// <param name="session">
        /// The sheet the part goes on.
        /// </param>
        public AddPassiveWindow(SheetSession session)
        {
            InitializeComponent();
            _session = session;
        }

        /// <summary>
        /// The reference of the part added, or null when nothing was added.
        /// </summary>
        public string? Added { get; private set; }

        /// <summary>
        /// The reason shown for the last refusal, or empty.
        /// </summary>
        public string Problem => ProblemText.Text ?? "";

        /// <summary>
        /// Fills the fields (as typing does; for the tests).
        /// </summary>
        /// <param name="type">
        /// The type, such as R.
        /// </param>
        /// <param name="name">
        /// The name on the drawing, or empty.
        /// </param>
        /// <param name="serves">
        /// The part it serves, or empty.
        /// </param>
        /// <param name="value">
        /// The value, or empty.
        /// </param>
        /// <param name="tolerance">
        /// The tolerance, or empty.
        /// </param>
        public void Fill(string type, string name, string serves, string value, string tolerance)
        {
            TypeBox.Text = type;
            NameBox.Text = name;
            ServesBox.Text = serves;
            ValueBox.Text = value;
            ToleranceBox.Text = tolerance;
        }

        /// <summary>
        /// Adds the part (as the Add button does). On a refusal the reason is shown.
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
                Added = _session.Editor.AddPassive(Field(TypeBox) ?? "", Field(NameBox), Field(ServesBox), Field(ValueBox), Field(ToleranceBox));
                ProblemText.Text = "";
                return true;
            }
            catch (SheetEditException e)
            {
                ProblemText.Text = e.Message;
                return false;
            }
        }

        // an empty field means "not given"
        private static string? Field(TextBox box)
        {
            string t = (box.Text ?? "").Trim();
            return t.Length == 0 ? null : t;
        }

        /// <summary>
        /// The dialog's main button; the main window puts it on a named command.
        /// </summary>
        /// <param name="sender">
        /// The button.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        internal void OnOk(object? sender, RoutedEventArgs e)
        {
            if (TryAdd())
                Close();
        }

        /// <summary>
        /// The dialog's Cancel button; the main window puts it on a named command.
        /// </summary>
        /// <param name="sender">
        /// The button.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        internal void OnCancel(object? sender, RoutedEventArgs e) => Close();
    }
}

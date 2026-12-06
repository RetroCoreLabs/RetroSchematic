//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Text;
using System.Windows.Input;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Interactivity;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// One named action of the window (UI style guide section 13), such as <c>ui.edit.undo</c>: the menu item, the
    /// button and the MCP server all run it.
    /// </summary>
    /// <remarks>
    /// An action can sit on several controls (the Undo menu item and the Undo button); each control keeps the handler
    /// it had, because some handlers read the control that was used (its Tag, or whether a switch button is on now).
    /// A click runs the handler of the control clicked (the control is its own command parameter); the MCP server
    /// runs the first control's handler, which is the menu item when there is one.
    /// <para>
    /// Two more kinds:
    ///  - a command that takes a value (which block, which pin number): every control made for one item carries
    ///    its value and its own click code, and the MCP server names the value: the control with that value runs,
    ///    the same code as a click. A command whose items exist only while a menu is open runs a fixed handler
    ///    with the value instead;
    ///  - a command of another window (a tool window or a dialog): it is listed always, its controls are attached
    ///    while that window is open, and run while the window is shut it says which command opens it.
    /// </para>
    /// </remarks>
    public sealed class UiCommand : ICommand
    {
        private readonly List<Entry> _entries = new();
        private readonly ValueHandler? _valueHandler;

        /// <summary>
        /// Creates a command.
        /// </summary>
        /// <param name="name">
        /// The command's name, <c>ui.thing.verb</c>.
        /// </param>
        /// <param name="description">
        /// What it does, in the words of its menu item or tooltip.
        /// </param>
        public UiCommand(string name, string description)
        {
            Name = name;
            Description = description;
        }

        /// <summary>
        /// Creates a command that takes a value, such as the name of the block to open.
        /// </summary>
        /// <param name="name">
        /// The command's name, <c>ui.thing.verb</c>.
        /// </param>
        /// <param name="description">
        /// What it does.
        /// </param>
        /// <param name="valueHint">
        /// What the value is, in a few words (shown in the command list).
        /// </param>
        /// <param name="handler">
        /// Runs the command for a value no control carries now (the items of a menu that is shut); null when only
        /// the controls run it.
        /// </param>
        public UiCommand(string name, string description, string valueHint, ValueHandler? handler = null)
        {
            Name = name;
            Description = description;
            ValueHint = valueHint;
            _valueHandler = handler;
        }

        /// <summary>
        /// A handler of a control's action, the same shape as a Click handler.
        /// </summary>
        /// <param name="sender">
        /// The control used.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        public delegate void Handler(object? sender, RoutedEventArgs e);

        /// <summary>
        /// Runs a command that takes a value.
        /// </summary>
        /// <param name="value">
        /// The value, for example a block name or a pin number.
        /// </param>
        /// <returns>
        /// Null when it ran, otherwise why it did not.
        /// </returns>
        public delegate string? ValueHandler(string value);

        /// <inheritdoc/>
        public event EventHandler? CanExecuteChanged
        {
            add { }
            remove { }
        }

        /// <summary>
        /// Gets the command's name, <c>ui.thing.verb</c>.
        /// </summary>
        public string Name { get; }

        /// <summary>
        /// Gets what the command does.
        /// </summary>
        public string Description { get; }

        /// <summary>
        /// Gets what the command's value is, or null when it takes none.
        /// </summary>
        public string? ValueHint { get; }

        /// <summary>
        /// Gets or sets where the command's controls live when that is not the main window, said as how to get
        /// there (for example "the Bus panel; ui.simulate.bus-panel opens it"); null for the main window.
        /// </summary>
        public string? Where { get; set; }

        /// <summary>
        /// Gets the number of controls that carry the command now.
        /// </summary>
        public int ControlCount => _entries.Count;

        /// <summary>
        /// Gets a value indicating whether the command can be run now: its first control is enabled.
        /// </summary>
        public bool Enabled => _entries.Count > 0 && _entries[0].Control.IsEffectivelyEnabled;

        /// <summary>
        /// Puts the command on a control: a click on it runs <paramref name="handler"/>.
        /// </summary>
        /// <param name="control">
        /// A button or a menu item.
        /// </param>
        /// <param name="handler">
        /// What the control does.
        /// </param>
        public void Attach(Control control, Handler handler) => Add(new Entry(control, handler, null));

        /// <summary>
        /// Puts a command that takes a value on a control made for one item: a click, or running the command with
        /// <paramref name="value"/>, runs <paramref name="handler"/>.
        /// </summary>
        /// <param name="control">
        /// A button or a menu item.
        /// </param>
        /// <param name="value">
        /// The item the control stands for.
        /// </param>
        /// <param name="handler">
        /// What the control does.
        /// </param>
        public void Attach(Control control, string value, Handler handler)
        {
            if (ValueHint == null)
                throw new InvalidOperationException(Name + " takes no value.");
            Add(new Entry(control, handler, value));
        }

        /// <summary>
        /// Takes the command off a control, when its window closes or its list is built again.
        /// </summary>
        /// <param name="control">
        /// The control.
        /// </param>
        public void Detach(Control control)
        {
            for (int i = _entries.Count - 1; i >= 0; i--)
            {
                if (ReferenceEquals(_entries[i].Control, control))
                    _entries.RemoveAt(i);
            }
            if (control is MenuItem item && ReferenceEquals(item.Command, this))
                item.Command = null;
            else if (control is Button button && ReferenceEquals(button.Command, this))
                button.Command = null;
        }

        /// <summary>
        /// Takes the command off every control, before a list of item controls is built again.
        /// </summary>
        public void DetachAll()
        {
            for (int i = _entries.Count - 1; i >= 0; i--)
                Detach(_entries[i].Control);
        }

        /// <inheritdoc/>
        public bool CanExecute(object? parameter) => true;

        /// <inheritdoc/>
        public void Execute(object? parameter)
        {
            for (int i = 0; i < _entries.Count; i++)
            {
                if (ReferenceEquals(_entries[i].Control, parameter))
                {
                    _entries[i].Handler(parameter, new RoutedEventArgs());
                    return;
                }
            }

            Run();
        }

        /// <summary>
        /// Runs the command as a click on its first control does; for the MCP server.
        /// </summary>
        /// <returns>
        /// Null when it ran, otherwise why it did not (its control is switched off now, or its window is shut).
        /// </returns>
        public string? Run() => Run(null);

        /// <summary>
        /// Runs the command for the MCP server: with <paramref name="value"/> when it takes one, otherwise as a click
        /// on its first control.
        /// </summary>
        /// <param name="value">
        /// The value, or null.
        /// </param>
        /// <returns>
        /// Null when it ran, otherwise why it did not.
        /// </returns>
        public string? Run(string? value)
        {
            if (ValueHint != null)
            {
                if (string.IsNullOrWhiteSpace(value))
                    return Name + " needs a value: " + ValueHint + ".";
                value = value.Trim();
                for (int i = 0; i < _entries.Count; i++)
                {
                    if (string.Equals(_entries[i].Value, value, StringComparison.OrdinalIgnoreCase))
                        return Click(_entries[i]);
                }
                if (_valueHandler != null)
                    return _valueHandler(value);
                if (_entries.Count == 0)
                    return Where != null ? Name + " is in " + Where + ", which is not open now." : Name + " has no item now.";
                StringBuilder known = new();
                for (int i = 0; i < _entries.Count; i++)
                    known.Append(i == 0 ? "" : ", ").Append(_entries[i].Value);
                return Name + " has no " + value + " now; it has " + known + ".";
            }
            if (!string.IsNullOrWhiteSpace(value))
                return Name + " takes no value.";
            if (_entries.Count == 0)
                return Where != null ? Name + " is in " + Where + ", which is not open now." : Name + " has no control.";
            return Click(_entries[0]);
        }

        // runs one control's handler as a click on it does
        private string? Click(Entry entry)
        {
            Control control = entry.Control;
            if (!control.IsEffectivelyEnabled)
                return Name + " cannot be used now (its " + (control is MenuItem ? "menu item" : "button") + " is switched off).";
            // a click on a switch button turns it over before its handler runs; done here too, so the handler
            // sees the same as after a click
            if (control is ToggleButton toggle)
                toggle.IsChecked = toggle.IsChecked != true;
            entry.Handler(control, new RoutedEventArgs());
            return null;
        }

        private void Add(Entry entry)
        {
            Control control = entry.Control;
            _entries.Add(entry);
            if (control is MenuItem item)
            {
                item.Command = this;
                item.CommandParameter = control;
            }
            else if (control is Button button)
            {
                button.Command = this;
                button.CommandParameter = control;
            }
            else
            {
                throw new ArgumentException(control.GetType().Name + " cannot carry a command.", nameof(control));
            }
        }

        private readonly record struct Entry(Control Control, Handler Handler, string? Value);
    }
}

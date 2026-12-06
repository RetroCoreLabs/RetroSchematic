//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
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
    /// </remarks>
    public sealed class UiCommand : ICommand
    {
        private readonly List<Entry> _entries = new();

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
        /// A handler of a control's action, the same shape as a Click handler.
        /// </summary>
        /// <param name="sender">
        /// The control used.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        public delegate void Handler(object? sender, RoutedEventArgs e);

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
        public void Attach(Control control, Handler handler)
        {
            _entries.Add(new Entry(control, handler));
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
        /// Null when it ran, otherwise why it did not (its control is switched off now).
        /// </returns>
        public string? Run()
        {
            if (_entries.Count == 0)
                return Name + " has no control.";
            Control control = _entries[0].Control;
            if (!control.IsEffectivelyEnabled)
                return Name + " cannot be used now (its " + (control is MenuItem ? "menu item" : "button") + " is switched off).";
            // a click on a switch button turns it over before its handler runs; done here too, so the handler
            // sees the same as after a click
            if (control is ToggleButton toggle)
                toggle.IsChecked = toggle.IsChecked != true;
            _entries[0].Handler(control, new RoutedEventArgs());
            return null;
        }

        private readonly record struct Entry(Control Control, Handler Handler);
    }
}

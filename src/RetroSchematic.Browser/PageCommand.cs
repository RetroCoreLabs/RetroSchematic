//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Windows.Input;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// A command that runs one action, for the Save and Cancel buttons of the Settings tab.
    /// </summary>
    internal sealed class PageCommand : ICommand
    {
        private readonly Action _action;

        /// <summary>
        /// Never raised: the command can always run.
        /// </summary>
        public event EventHandler? CanExecuteChanged
        {
            add { }
            remove { }
        }

        /// <summary>
        /// Creates the command.
        /// </summary>
        /// <param name="action">
        /// What it runs.
        /// </param>
        internal PageCommand(Action action) => _action = action;

        /// <inheritdoc/>
        public bool CanExecute(object? parameter) => true;

        /// <inheritdoc/>
        public void Execute(object? parameter) => _action();
    }
}

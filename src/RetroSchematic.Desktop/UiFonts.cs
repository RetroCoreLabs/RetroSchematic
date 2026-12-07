//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;
using Avalonia.Controls.Documents;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The theme's shared fonts for controls made in code (UI guide section 10: one UI font and one
    /// monospace font, defined once; never a font list typed into a window).
    /// </summary>
    public static class UiFonts
    {
        /// <summary>
        /// Gives a control the shared monospace font (the theme's <c>UiMonoFont</c>), following a
        /// change of the font setting.
        /// </summary>
        /// <typeparam name="T">
        /// The control's type.
        /// </typeparam>
        /// <param name="control">
        /// The control.
        /// </param>
        /// <returns>
        /// The same control, so it can be used where it is made.
        /// </returns>
        public static T Mono<T>(T control)
            where T : Control
        {
            control.Bind(TextElement.FontFamilyProperty, control.GetResourceObservable("UiMonoFont"));
            return control;
        }
    }
}

//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The View > Layout menu: the sheet's named layouts (docs/FORMAT.md, "Several layouts"),
    /// one ticked item each to choose the one shown, then new, copy, rename and delete. Every
    /// change is one undo step of the editor; like the display values, they work read-only too.
    /// </summary>
    public partial class MainWindow
    {
        /// <summary>
        /// Shows another layout of the open sheet and draws it.
        /// </summary>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        public void ChooseLayout(string name) => LayoutStep(e => e.ChooseLayout(name), "Layout shown: ");

        /// <summary>
        /// Adds a layout with no places (everything drawn automatically) and shows it.
        /// </summary>
        /// <param name="name">
        /// The new layout's name.
        /// </param>
        public void AddLayout(string name) => LayoutStep(e => e.AddLayout(name), "New layout shown, every place drawn automatically: ");

        /// <summary>
        /// Copies the layout shown under a new name and shows the copy.
        /// </summary>
        /// <param name="name">
        /// The copy's name.
        /// </param>
        public void CopyLayout(string name) => LayoutStep(e => e.CopyLayout(name), "Copy shown: ");

        /// <summary>
        /// Renames the layout shown.
        /// </summary>
        /// <param name="newName">
        /// The new name.
        /// </param>
        public void RenameLayout(string newName) => LayoutStep(e => e.RenameLayout(e.ShownLayout, newName), "Layout renamed: ");

        /// <summary>
        /// Deletes the layout shown and shows its neighbour.
        /// </summary>
        public void DeleteLayout() => LayoutStep(e => e.DeleteLayout(e.ShownLayout), "Layout deleted; shown: ");

        // the Layout submenu, made again from the sheet's layouts
        private void FillLayoutMenu()
        {
            DetachAll(s_layoutCommands);
            List<object> items = new();
            if (_session != null)
            {
                List<string> names = _session.Editor.LayoutNames;
                string shown = _session.Editor.ShownLayout;
                for (int i = 0; i < names.Count; i++)
                {
                    MenuItem mi = new() { Header = names[i], Tag = names[i], ToggleType = MenuItemToggleType.Radio, IsChecked = names[i] == shown };
                    Bind("ui.layout.show", mi, names[i], OnLayoutPicked);
                    items.Add(mi);
                }
                items.Add(new Separator());
                items.Add(Item("_New empty layout...", "ui.layout.new", OnNewLayout, true));
                items.Add(Item("_Copy this layout...", "ui.layout.copy", OnCopyLayout, true));
                items.Add(Item("_Rename this layout...", "ui.layout.rename", OnRenameLayout, true));
                items.Add(Item("_Delete this layout", "ui.layout.delete", OnDeleteLayout, names.Count > 1));
            }
            LayoutMenu.ItemsSource = items;
            LayoutMenu.IsEnabled = _session != null;
        }

        // one item of the Layout submenu, carrying its named command
        private MenuItem Item(string header, string command, UiCommand.Handler click, bool enabled)
        {
            MenuItem mi = new() { Header = header, IsEnabled = enabled };
            Bind(command, mi, click);
            return mi;
        }

        private void OnLayoutPicked(object? sender, RoutedEventArgs e)
        {
            if (sender is MenuItem mi && mi.Tag is string name)
                ChooseLayout(name);
        }

        private async void OnNewLayout(object? sender, RoutedEventArgs e)
        {
            string? name = await AskLine("New layout", "The new layout's name. It starts with every place drawn automatically; the connections stay as they are:", "");
            if (name != null)
                AddLayout(name);
        }

        private async void OnCopyLayout(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            string? name = await AskLine("Copy layout", "A name for the copy of layout " + _session.Editor.ShownLayout + ":", _session.Editor.ShownLayout + " copy");
            if (name != null)
                CopyLayout(name);
        }

        private async void OnRenameLayout(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            string? name = await AskLine("Rename layout", "The new name of layout " + _session.Editor.ShownLayout + ":", _session.Editor.ShownLayout);
            if (name != null)
                RenameLayout(name);
        }

        private void OnDeleteLayout(object? sender, RoutedEventArgs e) => DeleteLayout();

        // runs one change; a refusal is said in the status line
        private void LayoutStep(LayoutChange change, string done)
        {
            if (_session == null)
                return;
            try
            {
                change(_session.Editor);
                StatusText.Text = done + _session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            ShowEditState();
        }

        private delegate void LayoutChange(SheetEditor editor);
    }
}

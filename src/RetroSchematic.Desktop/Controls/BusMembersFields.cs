//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The controls of the bus panel: the picked bus's signals in a list, a box and a button to
    /// add one, and buttons to remove the picked one, redraw the bus's path and delete the bus.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop window has these controls in its XAML and hands them in; the web page lets
    /// this class make them, laid out the same way.
    /// </para>
    /// </remarks>
    public sealed class BusMembersFields
    {
        /// <summary>
        /// Makes the controls and their panel (hidden until a bus is picked), laid out as the
        /// desktop window has them.
        /// </summary>
        public BusMembersFields()
        {
            Panel = new StackPanel { IsVisible = false, Margin = new Thickness(0, 8, 0, 0), Spacing = 4 };
            Title = new TextBlock();
            Title.Classes.Add("section");
            MemberList = new ListBox { MaxHeight = 220 };
            MemberList.Bind(ListBox.BackgroundProperty, MemberList.GetResourceObservable("UiPanelBrush"));
            Add = new Button { Content = "Add", Margin = new Thickness(4, 0, 0, 0) };
            AddBox = new TextBox { PlaceholderText = "signal, e.g. BD15_0" };
            DockPanel addRow = new();
            DockPanel.SetDock(Add, Dock.Right);
            addRow.Children.Add(Add);
            addRow.Children.Add(AddBox);
            RemovePicked = new Button { Content = "Remove picked" };
            RedrawPath = new Button { Content = "Redraw path" };
            DeleteBus = new Button { Content = "Delete bus" };
            StackPanel buttons = new() { Orientation = Orientation.Horizontal, Spacing = 4 };
            buttons.Children.Add(RemovePicked);
            buttons.Children.Add(RedrawPath);
            buttons.Children.Add(DeleteBus);
            Panel.Children.Add(Title);
            Panel.Children.Add(MemberList);
            Panel.Children.Add(addRow);
            Panel.Children.Add(buttons);
        }

        /// <summary>
        /// Takes controls a window already has.
        /// </summary>
        /// <param name="panel">
        /// The panel the controls are in; shown while a bus is picked.
        /// </param>
        /// <param name="title">
        /// The title line.
        /// </param>
        /// <param name="memberList">
        /// The list of the bus's signals.
        /// </param>
        /// <param name="addBox">
        /// The box for a signal to add.
        /// </param>
        /// <param name="add">
        /// The Add button.
        /// </param>
        /// <param name="removePicked">
        /// The Remove picked button.
        /// </param>
        /// <param name="redrawPath">
        /// The Redraw path button.
        /// </param>
        /// <param name="deleteBus">
        /// The Delete bus button.
        /// </param>
        public BusMembersFields(StackPanel panel, TextBlock title, ListBox memberList, TextBox addBox, Button add, Button removePicked,
            Button redrawPath, Button deleteBus)
        {
            Panel = panel;
            Title = title;
            MemberList = memberList;
            AddBox = addBox;
            Add = add;
            RemovePicked = removePicked;
            RedrawPath = redrawPath;
            DeleteBus = deleteBus;
        }

        /// <summary>
        /// The panel the controls are in.
        /// </summary>
        public StackPanel Panel { get; }

        /// <summary>
        /// The title line: which bus.
        /// </summary>
        public TextBlock Title { get; }

        /// <summary>
        /// The bus's signals, by key.
        /// </summary>
        public ListBox MemberList { get; }

        /// <summary>
        /// The box for a signal to add.
        /// </summary>
        public TextBox AddBox { get; }

        /// <summary>
        /// The Add button.
        /// </summary>
        public Button Add { get; }

        /// <summary>
        /// The Remove picked button.
        /// </summary>
        public Button RemovePicked { get; }

        /// <summary>
        /// The Redraw path button.
        /// </summary>
        public Button RedrawPath { get; }

        /// <summary>
        /// The Delete bus button.
        /// </summary>
        public Button DeleteBus { get; }
    }
}

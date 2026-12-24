//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The fields of the signal text editor: what the signal does, where that is read, how sure
    /// it is, function tags and notes, in a panel with a title and a Save button.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop window has these controls in its XAML and hands them in; the web page lets
    /// this class make them, laid out the same way.
    /// </para>
    /// </remarks>
    public sealed class SignalTextFields
    {
        /// <summary>
        /// Makes the fields and their panel (hidden until a signal is shown), laid out as the
        /// desktop window has them.
        /// </summary>
        public SignalTextFields()
        {
            Panel = new StackPanel { IsVisible = false, Margin = new Thickness(0, 8, 0, 0), Spacing = 4 };
            Title = new TextBlock();
            Title.Classes.Add("section");
            Description = new TextBox
            {
                AcceptsReturn = true,
                TextWrapping = TextWrapping.Wrap,
                MaxHeight = 90,
                PlaceholderText = "What the signal does (never invent one: say where it is read)",
            };
            SourceKind = new ComboBox { HorizontalAlignment = HorizontalAlignment.Stretch };
            ToolTip.SetTip(SourceKind, "Where the description comes from");
            SourceDocument = new TextBox { PlaceholderText = "Document, e.g. docs/2A50-reading.md" };
            SourcePlace = new TextBox { PlaceholderText = "Place in it: section or page" };
            SourceConfidence = new ComboBox { HorizontalAlignment = HorizontalAlignment.Stretch };
            ToolTip.SetTip(SourceConfidence, "How sure the description is");
            FunctionTags = new TextBox { PlaceholderText = "Function tags, split by commas: interrupt, status" };
            Notes = new TextBox { AcceptsReturn = true, TextWrapping = TextWrapping.Wrap, MaxHeight = 70, PlaceholderText = "Notes" };
            Save = new Button { Content = "Save signal text" };
            Panel.Children.Add(Title);
            Panel.Children.Add(Description);
            Panel.Children.Add(SourceKind);
            Panel.Children.Add(SourceDocument);
            Panel.Children.Add(SourcePlace);
            Panel.Children.Add(SourceConfidence);
            Panel.Children.Add(FunctionTags);
            Panel.Children.Add(Notes);
            Panel.Children.Add(Save);
        }

        /// <summary>
        /// Takes fields a window already has.
        /// </summary>
        /// <param name="panel">
        /// The panel the fields are in; shown while a signal is edited.
        /// </param>
        /// <param name="title">
        /// The title line.
        /// </param>
        /// <param name="description">
        /// The box for what the signal does.
        /// </param>
        /// <param name="sourceKind">
        /// The choice of where the description comes from.
        /// </param>
        /// <param name="sourceDocument">
        /// The box for the document.
        /// </param>
        /// <param name="sourcePlace">
        /// The box for the place in the document.
        /// </param>
        /// <param name="sourceConfidence">
        /// The choice of how sure the description is.
        /// </param>
        /// <param name="functionTags">
        /// The box for the function tags.
        /// </param>
        /// <param name="notes">
        /// The box for the notes.
        /// </param>
        /// <param name="save">
        /// The Save button.
        /// </param>
        public SignalTextFields(StackPanel panel, TextBlock title, TextBox description, ComboBox sourceKind, TextBox sourceDocument,
            TextBox sourcePlace, ComboBox sourceConfidence, TextBox functionTags, TextBox notes, Button save)
        {
            Panel = panel;
            Title = title;
            Description = description;
            SourceKind = sourceKind;
            SourceDocument = sourceDocument;
            SourcePlace = sourcePlace;
            SourceConfidence = sourceConfidence;
            FunctionTags = functionTags;
            Notes = notes;
            Save = save;
        }

        /// <summary>
        /// The panel the fields are in.
        /// </summary>
        public StackPanel Panel { get; }

        /// <summary>
        /// The title line: which signal is described.
        /// </summary>
        public TextBlock Title { get; }

        /// <summary>
        /// What the signal does.
        /// </summary>
        public TextBox Description { get; }

        /// <summary>
        /// Where the description comes from.
        /// </summary>
        public ComboBox SourceKind { get; }

        /// <summary>
        /// The document the description is read in.
        /// </summary>
        public TextBox SourceDocument { get; }

        /// <summary>
        /// The place in the document: section or page.
        /// </summary>
        public TextBox SourcePlace { get; }

        /// <summary>
        /// How sure the description is.
        /// </summary>
        public ComboBox SourceConfidence { get; }

        /// <summary>
        /// The function tags, split by commas.
        /// </summary>
        public TextBox FunctionTags { get; }

        /// <summary>
        /// Notes on the signal.
        /// </summary>
        public TextBox Notes { get; }

        /// <summary>
        /// The Save signal text button.
        /// </summary>
        public Button Save { get; }
    }
}

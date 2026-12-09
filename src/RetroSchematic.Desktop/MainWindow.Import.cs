//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The Import card section of the right panel: the new-card recipe worked out from the open card.
    /// </summary>
    public partial class MainWindow
    {
        // the recipe's steps for the open card, one block each: the state word in its colour (done = success,
        // open = warning, not built = secondary text), the title, the card's counts, and a button that runs
        // the step's named command (UI style guide section 13: the button is the command, MCP calls the same)
        private void FillImportSteps()
        {
            ImportStepsList.Children.Clear();
            // while chip boxes are checked the check owns the right panel (chip and pin grid share its height)
            ImportSection.IsVisible = _session != null && !ReviewPanel.IsVisible;
            if (_session == null)
                return;
            List<ImportStep> steps = ImportSteps.For(_session.Editor.Root, _session.Editor.Catalog);
            for (int i = 0; i < steps.Count; i++)
            {
                ImportStep step = steps[i];
                StackPanel block = new() { Spacing = 2 };
                StackPanel head = new() { Orientation = Orientation.Horizontal, Spacing = 6 };
                TextBlock state = new()
                {
                    Text = step.State == ImportStepState.Done ? "Done" : step.State == ImportStepState.Open ? "Open" : "Not built",
                    FontWeight = FontWeight.Bold,
                };
                string colour = step.State == ImportStepState.Done ? "UiSuccessBrush" : step.State == ImportStepState.Open ? "UiWarningBrush" : "UiTextSecondaryBrush";
                state.Bind(TextBlock.ForegroundProperty, state.GetResourceObservable(colour));
                head.Children.Add(state);
                head.Children.Add(new TextBlock { Text = step.Group + "" + step.Number + ". " + step.Title, TextWrapping = TextWrapping.Wrap });
                block.Children.Add(head);
                TextBlock detail = new() { Text = step.Detail, TextWrapping = TextWrapping.Wrap };
                detail.Bind(TextBlock.ForegroundProperty, detail.GetResourceObservable("UiTextSecondaryBrush"));
                block.Children.Add(detail);
                if (step.Command != null && step.State != ImportStepState.Done)
                {
                    string command = step.Command;
                    Button run = new() { Content = "Do this step", HorizontalAlignment = HorizontalAlignment.Left, Tag = command };
                    ToolTip.SetTip(run, "Runs " + command);
                    run.Click += OnImportStepClick;
                    block.Children.Add(run);
                }
                ImportStepsList.Children.Add(block);
            }
        }

        private void OnImportStepClick(object? sender, Avalonia.Interactivity.RoutedEventArgs e)
        {
            if (sender is Button { Tag: string command })
            {
                // a step that cannot run says why where the button is, in the fault colour (UI style guide section 7)
                string? why = RunCommand(command);
                ImportWarning.Text = why ?? "";
                ImportWarning.IsVisible = why != null;
            }
        }
    }
}

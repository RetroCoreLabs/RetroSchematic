//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    // The whole-card view (docs/PLAN.md, "Whole-card view"): every block on one plane, a list
    // of the blocks with ticks, Show all / Hide all, and arrows that step between shown blocks.
    public partial class MainWindow
    {
        /// <summary>
        /// The whole card on one plane (Shift+F5).
        /// </summary>
        public const string ViewCard = "card";

        private bool _fillingBlocks;

        /// <summary>
        /// The block the whole-card view was last moved to with the arrows, or empty.
        /// </summary>
        public string CardBlockShown => CardBlockText.Text ?? "";

        /// <summary>
        /// Moves the whole-card view to the next (1) or previous (-1) shown block, wrapping round.
        /// </summary>
        /// <param name="step">
        /// 1 for the next block, -1 for the previous one.
        /// </param>
        public void StepCardBlock(int step)
        {
            if (_session == null || !_session.WholeCard)
                return;
            List<string> blocks = _session.CardBlocks();
            List<string> shown = new();
            for (int i = 0; i < blocks.Count; i++)
            {
                if (!_session.HiddenBlocks.Contains(blocks[i]))
                    shown.Add(blocks[i]);
            }
            if (shown.Count == 0)
                return;
            // the step goes from the block shown last, found by name: a tick changed since then
            // moves the others in the list, and a block hidden since starts the round again
            int at = shown.IndexOf(CardBlockText.Text ?? "");
            at = at < 0 ? (step > 0 ? 0 : shown.Count - 1) : (((at + step) % shown.Count) + shown.Count) % shown.Count;
            string name = shown[at];
            CardBlockText.Text = name;
            if (_session.Drawing.InstanceFrames.TryGetValue(name, out PartFrame f))
                Canvas.ShowArea(new[] { f.X, f.Y, f.Width, f.Height }, new DrawPoint(f.X, f.Y));
        }

        // turns the session's whole-card mode on or off with the view, with this card's ticks
        private void ShowWholeCard(bool on)
        {
            CardBar.IsVisible = on;
            if (_session == null || on == _session.WholeCard)
                return;
            if (on)
            {
                _session.SetHiddenBlocks(SavedHiddenBlocks());
                _session.DrawingChanged += OnCardDrawingChanged;
            }
            else
            {
                _session.DrawingChanged -= OnCardDrawingChanged;
            }
            CardBlockText.Text = "";
            _session.SetWholeCard(on);
            FillCardBlocks();
            Avalonia.Threading.Dispatcher.UIThread.Post(Canvas.FitToWindow, Avalonia.Threading.DispatcherPriority.Loaded);
        }

        // another sheet is about to be shown: stop listening to the one shown now, and forget
        // the block the arrows went to (the new sheet starts on the drawing)
        private void LeaveWholeCard()
        {
            if (_session != null)
                _session.DrawingChanged -= OnCardDrawingChanged;
            CardBlockText.Text = "";
            CardBlockList.Children.Clear();
        }

        // a corner switch was clicked (or a tick changed): keep the list and the settings in step
        private void OnCardDrawingChanged(SheetSession session)
        {
            if (!session.WholeCard)
                return;
            FillCardBlocks();
            SaveHiddenBlocks();
        }

        // the list of blocks with a tick each
        private void FillCardBlocks()
        {
            CardBlockList.Children.Clear();
            DetachAll("ui.card.tick-block");
            if (_session == null || !_session.WholeCard)
                return;
            _fillingBlocks = true;
            List<string> blocks = _session.CardBlocks();
            for (int i = 0; i < blocks.Count; i++)
            {
                CheckBox c = new() { Content = blocks[i], Tag = blocks[i], IsChecked = !_session.HiddenBlocks.Contains(blocks[i]) };
                // the tick box's click (or Space) runs the named command; its handler reads the new tick
                Bind("ui.card.tick-block", c, blocks[i], OnCardBlockTicked);
                CardBlockList.Children.Add(c);
            }
            _fillingBlocks = false;
        }

        private void OnCardBlockTicked(object? sender, RoutedEventArgs e)
        {
            if (_fillingBlocks || _session == null || sender is not CheckBox c || c.Tag is not string block)
                return;
            _session.SetBlockShown(block, c.IsChecked == true);
        }

        private void OnCardShowAll(object? sender, RoutedEventArgs e)
        {
            _session?.SetHiddenBlocks(Array.Empty<string>());
        }

        private void OnCardHideAll(object? sender, RoutedEventArgs e)
        {
            if (_session != null)
                _session.SetHiddenBlocks(_session.CardBlocks());
        }

        private void OnCardPrevious(object? sender, RoutedEventArgs e) => StepCardBlock(-1);

        private void OnCardNext(object? sender, RoutedEventArgs e) => StepCardBlock(1);

        // the settings key of the open card: its file's full path in lower case
        private string? CardKey()
            => _session?.SheetPath == null ? null : System.IO.Path.GetFullPath(_session.SheetPath).ToLowerInvariant();

        private List<string> SavedHiddenBlocks()
        {
            string? key = CardKey();
            if (key != null && UiSettings.Instance.HiddenBlocks.TryGetValue(key, out List<string>? saved))
                return saved;
            return new List<string>();
        }

        private void SaveHiddenBlocks()
        {
            string? key = CardKey();
            if (key == null || _session == null)
                return;
            // a set has no index to walk, so foreach is used here
            List<string> hidden = new();
            foreach (string b in _session.HiddenBlocks)
                hidden.Add(b);
            hidden.Sort(StringComparer.Ordinal);
            UiSettings.Instance.HiddenBlocks[key] = hidden;
            string? problem = UiSettings.Instance.Save();
            if (problem != null)
                StatusText.Text = problem;
        }
    }
}

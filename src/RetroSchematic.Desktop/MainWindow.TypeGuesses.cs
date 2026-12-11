//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json;
using Avalonia.Controls;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The type guesses in the chip box check: for a chip or gate box, the type network's three
    /// best guesses, each with the ND 1976 symbol drawn for that type, how sure the network is, and
    /// whether the type is already on this card's boxes; a click puts the type in the Type field.
    /// </summary>
    /// <remarks>
    /// Asked for by Ronny on card 1056 (2026-12-11): a gate drawn as a box with an X and a triangle
    /// had no type, and nothing in the window showed what the symbol is. The type network ran only
    /// inside the page reader, which keeps a type only when it is 95 % sure; here every guess is
    /// shown, so the person decides.
    /// </remarks>
    public partial class MainWindow
    {
        private const int GuessCount = 3;

        private static TypeGuesser? s_guesser;

        // the page picture the guesses were made on: decoded once per page
        private int _guessSource;
        private object? _guessSession;
        private GreyImage? _guessPage;

        /// <summary>
        /// Gets the types the guess row offers for the picked box, best first, as the buttons say
        /// them (for tests).
        /// </summary>
        public List<string> TypeGuesses { get; } = new();

        // fills the guess row for the picked box; hidden for a pin or code box
        private void FillTypeGuesses(ReviewBox b)
        {
            ReviewGuessButtons.Children.Clear();
            DetachAll("ui.review.take-type");
            TypeGuesses.Clear();
            ReviewGuessRow.IsVisible = false;
            if (_session == null || ReviewBoxes.IsText(b.Kind))
                return;
            List<(string Type, float P)> top;
            try
            {
                s_guesser ??= new TypeGuesser(PageAnalyser.DefaultModelsDir);
                if (_guessPage == null || _guessSource != b.Source || !ReferenceEquals(_guessSession, _session))
                {
                    _guessSession = _session;
                    _guessPage = GreyImage.FromEncoded(_session.Editor.SourcePicture(b.Source, ReadDpi, out _));
                    _guessSource = b.Source;
                }
                top = s_guesser.Top(_guessPage, (int)Math.Round(b.X), (int)Math.Round(b.Y), (int)Math.Round(b.Width), (int)Math.Round(b.Height), GuessCount);
            }
            catch (Exception ex) when (ex is IOException or InvalidOperationException or SheetEditException or Microsoft.ML.OnnxRuntime.OnnxRuntimeException)
            {
                // said in the panel, never hidden
                ReviewGuessHead.Text = "No type guesses: " + ex.Message;
                ReviewGuessRow.IsVisible = true;
                return;
            }
            ReviewGuessHead.Text = "What the type network sees in the box. Click one to put it in the Type field:";
            // the types already on this card's chip and gate boxes, by drawn shape: a guess the
            // card already has is far more likely than one it has nowhere
            Dictionary<string, string> onCard = TypesOnCard();
            for (int i = 0; i < top.Count; i++)
            {
                string shape = top[i].Type;
                // a card that writes 74LS32 gets 74LS32, not the bare shape
                string type = onCard.TryGetValue(shape, out string? named) ? named : shape;
                string percent = ((int)Math.Round(top[i].P * 100)).ToString(CultureInfo.InvariantCulture) + " %";
                string line = type + "  " + percent + (onCard.ContainsKey(shape) ? "\non this card" : "\nnot on this card yet");
                StackPanel face = new() { Orientation = Avalonia.Layout.Orientation.Horizontal, Spacing = 6 };
                (Bitmap? picture, string tip) = SymbolOf(shape);
                if (picture != null)
                    face.Children.Add(new Image { Source = picture, Height = 48, MaxWidth = 96 });
                face.Children.Add(new TextBlock { Text = line, FontSize = 13, VerticalAlignment = Avalonia.Layout.VerticalAlignment.Center });
                Button button = new() { Content = face, Padding = new Avalonia.Thickness(6, 2), Margin = new Avalonia.Thickness(0, 2, 4, 2) };
                ToolTip.SetTip(button, (tip.Length > 0 ? tip + "\n" : "No ND 1976 symbol for this type in the catalogue.\n") + "Click: puts " + type + " in the Type field");
                Bind("ui.review.take-type", button, type, (s, e) => TakeType(type));
                ReviewGuessButtons.Children.Add(button);
                TypeGuesses.Add(type);
            }
            ReviewGuessRow.IsVisible = top.Count > 0;
        }

        // puts a guessed type in the Type field, for the person to accept
        private void TakeType(string type)
        {
            ReviewType.Text = type;
            ReadStatus.Text = type + " is in the Type field: Accept stores it.";
        }

        // drawn shape -> the type name the card uses, from every chip and gate box with a type
        private Dictionary<string, string> TypesOnCard()
        {
            Dictionary<string, string> found = new(StringComparer.Ordinal);
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                string? t = boxes[i].Type;
                if (string.IsNullOrEmpty(t) || boxes[i].State == ReviewState.Rejected)
                    continue;
                found.TryAdd(TypeGuesser.Shape(t), t);
            }
            return found;
        }

        // the ND 1976 symbol picture and its description, from catalog/symbols/nd1976
        private (Bitmap? Picture, string Tip) SymbolOf(string shape)
        {
            string? folder = _session?.Editor.Catalog?.Folder;
            if (folder == null)
                return (null, "");
            string dir = Path.Combine(folder, "symbols", "nd1976");
            string json = Path.Combine(dir, shape + ".json");
            string png = Path.Combine(dir, shape + ".png");
            string tip = "";
            if (File.Exists(json))
            {
                using JsonDocument d = JsonDocument.Parse(File.ReadAllText(json));
                string title = d.RootElement.TryGetProperty("title", out JsonElement t) ? t.GetString() ?? "" : "";
                string tells = d.RootElement.TryGetProperty("tells", out JsonElement s) ? s.GetString() ?? "" : "";
                tip = shape + ": " + title + (tells.Length > 0 ? "\n" + tells : "");
            }
            return (File.Exists(png) ? new Bitmap(png) : null, tip);
        }
    }
}

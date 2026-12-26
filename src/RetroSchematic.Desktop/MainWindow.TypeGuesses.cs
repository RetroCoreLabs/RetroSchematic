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
using Avalonia;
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

        // the height of the box picture and of each symbol picture: the same, so the person
        // compares like with like (Ronny, 2026-12-11: 48 px pictures could not be seen)
        private const double PictureHeight = 120;

        private static TypeGuesser? s_guesser;

        // the page picture the guesses were made on: decoded once per page
        private int _guessSource;
        private object? _guessSession;
        private GreyImage? _guessPage;
        private Bitmap? _guessPicture;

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
                    byte[] encoded = _session.Editor.SourcePicture(b.Source, ReadDpi, out _);
                    _guessPage = GreyImage.FromEncoded(encoded);
                    _guessPicture?.Dispose();
                    using MemoryStream ms = new(encoded);
                    _guessPicture = new Bitmap(ms);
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
            ReviewGuessHead.Text = "Best matches: press 1-3 to use";
            // the box itself from the page, at the top, the same size as the symbols below
            Control? boxPicture = BoxPicture(b);
            if (boxPicture != null)
                ReviewGuessButtons.Children.Add(boxPicture);
            // the types already on this card's chip and gate boxes, by drawn shape: a guess the
            // card already has is far more likely than one it has nowhere
            Dictionary<string, string> onCard = TypesOnCard();
            for (int i = 0; i < top.Count; i++)
            {
                string shape = top[i].Type;
                // a card that writes 74LS32 gets 74LS32, not the bare shape
                string type = onCard.TryGetValue(shape, out string? named) ? named : shape;
                string percent = ((int)Math.Round(top[i].P * 100)).ToString(CultureInfo.InvariantCulture) + " %";
                // a type drawn as the same box as another type: the drawing cannot say which of
                // them it is, so the card says so and names the others (models/types-B-alike.txt)
                System.Collections.Generic.IReadOnlyList<string> like = s_guesser!.DrawnLike(shape);
                string likeNote = like.Count > 0 ? "\ndrawn the same as " + string.Join(", ", like) + ": read the written type" : "";
                // the card: the symbol on the left, 120 px high as the box above it, the words on the right
                (Bitmap? picture, string tip) = SymbolOf(shape);
                // the ND cut-outs are wide and flat (a 7400 is about 5 to 1), so the symbol gets the
                // card's whole width and the words go under it
                StackPanel face = new() { Spacing = 4 };
                face.Children.Add(SymbolPicture(picture));
                StackPanel words = new() { Orientation = Avalonia.Layout.Orientation.Horizontal, Spacing = 12 };
                words.Children.Add(new TextBlock { Text = type, FontSize = 20, FontWeight = Avalonia.Media.FontWeight.Bold, VerticalAlignment = Avalonia.Layout.VerticalAlignment.Center });
                words.Children.Add(new TextBlock { Text = percent + " sure\n" + (onCard.ContainsKey(shape) ? "on this card" : "not on this card yet") + likeNote, FontSize = 13, VerticalAlignment = Avalonia.Layout.VerticalAlignment.Center });
                face.Children.Add(words);
                TextBlock key = new() { Text = (i + 1).ToString(CultureInfo.InvariantCulture), FontSize = 20, FontWeight = Avalonia.Media.FontWeight.Bold, HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Right, VerticalAlignment = Avalonia.Layout.VerticalAlignment.Top };
                Panel card = new();
                card.Children.Add(face);
                card.Children.Add(key);
                Button button = new()
                {
                    Content = card,
                    Padding = new Avalonia.Thickness(8),
                    Margin = new Avalonia.Thickness(0, 0, 4, 4),
                    HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Stretch,
                    HorizontalContentAlignment = Avalonia.Layout.HorizontalAlignment.Stretch,
                };
                ToolTip.SetTip(button, (tip.Length > 0 ? tip + "\n" : "") + "Click or key " + (i + 1).ToString(CultureInfo.InvariantCulture) + ": puts " + type + " in the Type field");
                Bind("ui.review.take-type", button, type, (s, e) => TakeType(type));
                ReviewGuessButtons.Children.Add(button);
                TypeGuesses.Add(type);
            }
            ReviewGuessRow.IsVisible = top.Count > 0;
        }

        // the picked box cut from the page with a margin, as the network sees it, PictureHeight high
        private Control? BoxPicture(ReviewBox b)
        {
            if (_guessPicture == null)
                return null;
            double margin = 0.15 * Math.Max(b.Width, b.Height);
            int x = (int)Math.Max(0, Math.Round(b.X - margin));
            int y = (int)Math.Max(0, Math.Round(b.Y - margin));
            int r = (int)Math.Min(_guessPicture.PixelSize.Width, Math.Round(b.X + b.Width + margin));
            int bottom = (int)Math.Min(_guessPicture.PixelSize.Height, Math.Round(b.Y + b.Height + margin));
            if (r <= x || bottom <= y)
                return null;
            CroppedBitmap crop = new(_guessPicture, new Avalonia.PixelRect(x, y, r - x, bottom - y));
            StackPanel p = new() { Spacing = 2 };
            p.Children.Add(new TextBlock { Text = "The box on the page", FontSize = 13 });
            Border frame = new()
            {
                BorderThickness = new Avalonia.Thickness(1),
                HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Left,
                Child = new Image { Source = crop, Height = PictureHeight, Stretch = Avalonia.Media.Stretch.Uniform },
            };
            frame.Bind(Border.BorderBrushProperty, frame.GetResourceObservable("UiLineBrush"));
            p.Children.Add(frame);
            return p;
        }

        // a guess's symbol, PictureHeight high; a type with no symbol in the catalogue gets an
        // empty dashed frame of the same size, so the cards line up
        private static Control SymbolPicture(Bitmap? picture)
        {
            if (picture != null)
                return new Image { Source = picture, MaxHeight = PictureHeight, Stretch = Avalonia.Media.Stretch.Uniform, HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Left, Margin = new Thickness(0, 0, 24, 0) };
            Panel empty = new() { Width = PictureHeight, Height = PictureHeight };
            Avalonia.Controls.Shapes.Rectangle dash = new() { StrokeThickness = 1, StrokeDashArray = new Avalonia.Collections.AvaloniaList<double> { 4, 3 } };
            dash.Bind(Avalonia.Controls.Shapes.Shape.StrokeProperty, dash.GetResourceObservable("UiLineBrush"));
            empty.Children.Add(dash);
            empty.Children.Add(new TextBlock { Text = "no symbol", FontSize = 11, HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Center, VerticalAlignment = Avalonia.Layout.VerticalAlignment.Center });
            return empty;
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
            return (File.Exists(png) ? Trimmed(png) : null, tip);
        }

        // the symbol picture without its white paper round it: the catalogue cut-outs are mostly
        // paper (7400: the drawing is 318 x 60 of 1079 x 275 pixels), so at 120 px high the
        // drawing itself was a few pixels tall (UX review, 2026-12-11)
        private static Bitmap Trimmed(string png)
        {
            byte[] bytes = File.ReadAllBytes(png);
            Bitmap whole;
            using (MemoryStream ms = new(bytes))
                whole = new Bitmap(ms);
            GreyImage g = GreyImage.FromEncoded(bytes);
            int x0 = g.Width, y0 = g.Height, x1 = -1, y1 = -1;
            for (int y = 0; y < g.Height; y++)
            {
                int row = y * g.Width;
                for (int x = 0; x < g.Width; x++)
                {
                    if (g.Pixels[row + x] >= 128)
                        continue;
                    x0 = Math.Min(x0, x);
                    x1 = Math.Max(x1, x);
                    y0 = Math.Min(y0, y);
                    y1 = Math.Max(y1, y);
                }
            }
            if (x1 < 0)
                return whole;
            const int Pad = 6;
            x0 = Math.Max(0, x0 - Pad);
            y0 = Math.Max(0, y0 - Pad);
            x1 = Math.Min(g.Width - 1, x1 + Pad);
            y1 = Math.Min(g.Height - 1, y1 + Pad);
            using CroppedBitmap crop = new(whole, new PixelRect(x0, y0, x1 - x0 + 1, y1 - y0 + 1));
            RenderTargetBitmap cut = new(new PixelSize(x1 - x0 + 1, y1 - y0 + 1));
            using (Avalonia.Media.DrawingContext dc = cut.CreateDrawingContext())
                dc.DrawImage(crop, new Rect(0, 0, x1 - x0 + 1, y1 - y0 + 1));
            whole.Dispose();
            return cut;
        }
    }
}

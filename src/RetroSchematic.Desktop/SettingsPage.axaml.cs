//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The Display section of the Settings tab: every display option, as a default for all sheets and as this
    /// sheet's own value. It holds no rules of its own: the defaults go to
    /// <see cref="UiSettings"/>, the sheet's values to <see cref="SheetSession.SetSheetDisplay"/>,
    /// and which applies is <see cref="DisplaySettings.Resolve"/>.
    /// </summary>
    public partial class SettingsPage : UserControl
    {
        /// <summary>
        /// The keys of the rows, in order.
        /// </summary>
        public static readonly string[] Keys = { "names", "symbols", "theme", "pins", "positions", "arrows", "buses", "pulse", "width" };

        private static readonly string[] s_labels =
        {
            "Active-low signal names", "Symbol style", "Theme", "Show pin numbers", "Show board positions",
            "Show port arrows", "Show buses", "Trace pulse", "Line width",
        };

        private static readonly string[] s_nameChoices = { "/NAME (slash)", "~NAME (tilde)", "NAME with subscript 0/1 (ND)" };
        private static readonly string[] s_symbolChoices = { "ND (1976 manual)", "Modern" };
        /// <summary>
        /// The line width row's choices, in the order of <see cref="DisplaySettings.LineWidthChoices"/>.
        /// </summary>
        private static readonly string[] s_widthChoices = WidthTexts();

        private static readonly string[] s_busChoices = { "NORD-10", "ND-100", "ND-500", "Unknown (warning)" };
        private static readonly MachineBus[] s_buses = { MachineBus.Nord10, MachineBus.Nd100, MachineBus.Nd500, MachineBus.Unknown };
        private const string UseDefault = "Use default";

        private readonly SheetSession? _session;
        private readonly List<string> _themeIds = new();

        /// <summary>
        /// The default-for-all-sheets ComboBox of each row, by key (on/off rows: On, Off).
        /// </summary>
        public Dictionary<string, ComboBox> DefaultControls { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The this-sheet ComboBox of each row, by key; item 0 is always "Use default".
        /// </summary>
        public Dictionary<string, ComboBox> SheetControls { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The text box of each fixed number (settings.json), by its key, holding the value for all
        /// sheets (<see cref="ToolSettings"/>).
        /// </summary>
        public Dictionary<string, TextBox> NumberControls { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The boxes of the web addresses of settings.json, by key.
        /// </summary>
        public Dictionary<string, TextBox> TextControls { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// This sheet's own chips per page (empty = use the value for all sheets).
        /// </summary>
        public TextBox? SheetChipsPerPage { get; private set; }

        /// <summary>
        /// Handles the settings being applied.
        /// </summary>
        public delegate void AppliedHandler();

        /// <summary>
        /// Raised after the settings were applied, so the main window can show them.
        /// </summary>
        public event AppliedHandler? Applied;

        /// <summary>
        /// Handles a request to close the Settings tab.
        /// </summary>
        public delegate void CloseRequestedHandler();

        /// <summary>
        /// Raised when <see cref="Close"/> is called; the main window closes the tab.
        /// </summary>
        public event CloseRequestedHandler? CloseRequested;

        /// <summary>
        /// Needed by the XAML loader; use the constructor with a session.
        /// </summary>
        public SettingsPage()
            : this(null)
        {
        }

        /// <summary>
        /// Creates the page for the open sheet, or for no sheet (then only the defaults can be
        /// changed).
        /// </summary>
        /// <param name="session">
        /// The open sheet, or null.
        /// </param>
        public SettingsPage(SheetSession? session)
        {
            InitializeComponent();
            _session = session;
            IReadOnlyList<ThemeDefinition> themes = ThemeManager.Instance.Themes;
            List<string> themeNames = new();
            for (int i = 0; i < themes.Count; i++)
            {
                _themeIds.Add(themes[i].Id);
                themeNames.Add(themes[i].DisplayName);
            }
            AddHeader();
            for (int r = 0; r < Keys.Length; r++)
                AddRow(r + 1, Keys[r], s_labels[r], r == 0 ? s_nameChoices : r == 1 ? s_symbolChoices : r == 2 ? themeNames.ToArray() : Keys[r] == "width" ? s_widthChoices : null);
            AddBusRow(Keys.Length + 1);
            AddNumberRows(Keys.Length + 2);
            Fill();
        }

        /// <summary>
        /// Why the defaults could not be saved the last time they were applied, or null.
        /// </summary>
        public string? SaveProblem { get; private set; }

        /// <summary>
        /// Stores the defaults and the sheet's values and tells the main window. The sheet is
        /// only changed when one of its values differs from what it holds.
        /// </summary>
        public void ApplyChoices()
        {
            UiSettings.Instance.FromDefaults(ReadDefaults());
            SaveProblem = UiSettings.Instance.Save();
            string? numbers = ApplyNumbers();
            if (numbers != null)
                SaveProblem = SaveProblem == null ? numbers : SaveProblem + " " + numbers;
            if (_session != null)
            {
                SheetDisplay next = ReadSheet();
                if (!Same(next, _session.SheetDisplay))
                    _session.SetSheetDisplay(next);
                MachineBus bus = s_buses[Math.Max(0, SheetControls["bus"].SelectedIndex)];
                if (bus != _session.Bus)
                    _session.SetBus(bus);
            }
            Applied?.Invoke();
        }

        private void AddHeader()
        {
            Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
            AddCell(new TextBlock { Text = "Option", FontWeight = Avalonia.Media.FontWeight.Bold }, 0, 0);
            AddCell(new TextBlock { Text = "Defaults for all sheets", FontWeight = Avalonia.Media.FontWeight.Bold }, 0, 1);
            AddCell(new TextBlock { Text = _session == null ? "This sheet (none open)" : "This sheet", FontWeight = Avalonia.Media.FontWeight.Bold }, 0, 2);
        }

        private void AddRow(int row, string key, string label, string[]? choices)
        {
            Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
            AddCell(new TextBlock { Text = label, VerticalAlignment = VerticalAlignment.Center }, row, 0);
            ComboBox def;
            List<string> sheetItems = new() { UseDefault };
            if (choices == null)
            {
                // on/off as a drop-down too: the app's theme styles drop-downs, not tick boxes
                def = new ComboBox { ItemsSource = new[] { "On", "Off" }, Width = 180 };
                sheetItems.Add("On");
                sheetItems.Add("Off");
            }
            else
            {
                def = new ComboBox { ItemsSource = choices, Width = 180 };
                sheetItems.AddRange(choices);
            }
            ComboBox sheet = new() { ItemsSource = sheetItems, Width = 180, IsEnabled = _session != null };
            SheetControls[key] = sheet;
            AddCell(sheet, row, 2);
            if (key == "theme")
            {
                // the theme for all sheets is chosen in Settings > Appearance (RetroFrame's theme picker, Ronny
                // 2026-12-06); this row keeps only the sheet's own theme
                AddCell(new TextBlock { Text = "(in Appearance)", VerticalAlignment = VerticalAlignment.Center }, row, 1);
                return;
            }

            DefaultControls[key] = def;
            AddCell(def, row, 1);
        }

        /// <summary>
        /// The machine bus row: a fact about the sheet, not a display choice, so it has no
        /// default and no "use default".
        /// </summary>
        /// <param name="row">
        /// The grid row.
        /// </param>
        private void AddBusRow(int row)
        {
            Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
            AddCell(new TextBlock { Text = "Machine bus (picks the catalogues)", VerticalAlignment = VerticalAlignment.Center }, row, 0);
            AddCell(new TextBlock { Text = "(each sheet says its own)", VerticalAlignment = VerticalAlignment.Center }, row, 1);
            ComboBox sheet = new() { ItemsSource = s_busChoices, Width = 180, IsEnabled = _session != null };
            SheetControls["bus"] = sheet;
            AddCell(sheet, row, 2);
        }

        /// <summary>
        /// The fixed numbers and after them the web addresses: one row each with its value for all sheets
        /// (settings.json); the reason is the row's tooltip. Chips per page may also be set for this sheet.
        /// </summary>
        /// <param name="row">
        /// The first grid row.
        /// </param>
        private void AddNumberRows(int row)
        {
            Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
            AddCell(new TextBlock { Text = "Fixed numbers (settings.json)", FontWeight = Avalonia.Media.FontWeight.Bold }, row, 0);
            IReadOnlyList<ToolSetting> all = ToolSettings.All;
            for (int i = 0; i < all.Count; i++)
            {
                int r = row + 1 + i;
                Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
                string tip = all[i].Reason + " Default " + all[i].Default.ToString(System.Globalization.CultureInfo.InvariantCulture) + " " + all[i].Unit + ".";
                TextBlock label = new() { Text = all[i].Key + " (" + all[i].Unit + ")", VerticalAlignment = VerticalAlignment.Center };
                ToolTip.SetTip(label, tip);
                AddCell(label, r, 0);
                TextBox box = new() { Width = 180 };
                ToolTip.SetTip(box, tip);
                NumberControls[all[i].Key] = box;
                AddCell(box, r, 1);
                if (all[i].Key == "pages.chipsPerPage")
                {
                    SheetChipsPerPage = new TextBox { Width = 180, IsEnabled = _session != null, PlaceholderText = UseDefault };
                    AddCell(SheetChipsPerPage, r, 2);
                }
                else
                {
                    AddCell(new TextBlock { Text = "(all sheets)", VerticalAlignment = VerticalAlignment.Center }, r, 2);
                }
            }

            // the web addresses of the same file, after the numbers
            IReadOnlyList<ToolTextSetting> texts = ToolSettings.Texts;
            for (int i = 0; i < texts.Count; i++)
            {
                int r = row + 1 + all.Count + i;
                Rows.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
                string tip = texts[i].Reason + " Default " + texts[i].Default + ".";
                TextBlock label = new() { Text = texts[i].Key + " (web address)", VerticalAlignment = VerticalAlignment.Center };
                ToolTip.SetTip(label, tip);
                AddCell(label, r, 0);
                TextBox box = new() { Width = 180 };
                ToolTip.SetTip(box, tip);
                TextControls[texts[i].Key] = box;
                AddCell(box, r, 1);
                AddCell(new TextBlock { Text = "(all sheets)", VerticalAlignment = VerticalAlignment.Center }, r, 2);
            }
        }

        /// <summary>
        /// Takes the fixed numbers and the web addresses from their boxes into <see cref="ToolSettings.Current"/> and
        /// writes settings.json. A box that does not hold a whole number of at least 1 (a number) or a web
        /// address (an address) keeps the old value, and is named; an empty address box means the default.
        /// </summary>
        /// <returns>
        /// Why a value was not taken or the file not written, or null.
        /// </returns>
        private string? ApplyNumbers()
        {
            ToolSettings next = new();
            List<string> bad = new();
            IReadOnlyList<ToolSetting> all = ToolSettings.All;
            for (int i = 0; i < all.Count; i++)
            {
                string key = all[i].Key;
                next.Set(key, ToolSettings.Current.Get(key));
                if (!double.TryParse(NumberControls[key].Text, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out double v))
                {
                    bad.Add(key);
                    continue;
                }
                try
                {
                    next.Set(key, v);
                }
                catch (ArgumentException)
                {
                    bad.Add(key);
                }
            }
            // the web addresses: an empty box means the default; a text that is not a web address keeps the old one
            List<string> badText = new();
            IReadOnlyList<ToolTextSetting> texts = ToolSettings.Texts;
            for (int i = 0; i < texts.Count; i++)
            {
                string key = texts[i].Key;
                next.SetText(key, ToolSettings.Current.GetText(key));
                string typed = (TextControls[key].Text ?? "").Trim();
                try
                {
                    next.SetText(key, typed.Length == 0 ? texts[i].Default : typed);
                }
                catch (ArgumentException)
                {
                    badText.Add(key);
                }
            }
            ToolSettings.Current = next;
            try
            {
                next.Save(ToolSettings.DefaultFile);
            }
            catch (Exception e) when (e is System.IO.IOException or UnauthorizedAccessException)
            {
                return "The settings file could not be written: " + e.Message;
            }
            string said = bad.Count == 0 ? "" : "Not a whole number of at least 1, kept as it was: " + string.Join(", ", bad) + ".";
            if (badText.Count > 0)
                said += (said.Length > 0 ? " " : "") + "Not a web address that starts with http:// or https://, kept as it was: " + string.Join(", ", badText) + ".";
            return said.Length == 0 ? null : said;
        }

        private void AddCell(Control c, int row, int column)
        {
            c.Margin = new Avalonia.Thickness(2, 4);
            Grid.SetRow(c, row);
            Grid.SetColumn(c, column);
            Rows.Children.Add(c);
        }

        /// <summary>
        /// Shows the current defaults and the sheet's own values.
        /// </summary>
        private void Fill()
        {
            DisplaySettings d = UiSettings.Instance.ToDefaults();
            (DefaultControls["names"]).SelectedIndex = (int)d.NameStyle;
            (DefaultControls["symbols"]).SelectedIndex = d.Symbols == SymbolStyle.Modern ? 1 : 0;
            DefaultControls["pins"].SelectedIndex = d.PinNumbers ? 0 : 1;
            DefaultControls["positions"].SelectedIndex = d.BoardPositions ? 0 : 1;
            DefaultControls["arrows"].SelectedIndex = d.PortArrows ? 0 : 1;
            DefaultControls["buses"].SelectedIndex = d.Buses ? 0 : 1;
            DefaultControls["pulse"].SelectedIndex = d.TracePulse ? 0 : 1;
            DefaultControls["width"].SelectedIndex = WidthIndex(d.LineWidth);

            for (int i = 0; i < ToolSettings.All.Count; i++)
            {
                string key = ToolSettings.All[i].Key;
                NumberControls[key].Text = ToolSettings.Current.Get(key).ToString(System.Globalization.CultureInfo.InvariantCulture);
            }
            for (int i = 0; i < ToolSettings.Texts.Count; i++)
            {
                string key = ToolSettings.Texts[i].Key;
                TextControls[key].Text = ToolSettings.Current.GetText(key);
            }

            SheetDisplay s = _session?.SheetDisplay ?? new SheetDisplay();
            if (SheetChipsPerPage != null)
                SheetChipsPerPage.Text = s.ChipsPerPage?.ToString(System.Globalization.CultureInfo.InvariantCulture) ?? "";
            SheetControls["names"].SelectedIndex = SignalNames.TryParseStyle(s.NameStyle, out SignalNameStyle ns) ? (int)ns + 1 : 0;
            SheetControls["symbols"].SelectedIndex = DisplaySettings.TryParseSymbols(s.Symbols, out SymbolStyle sy) ? (sy == SymbolStyle.Modern ? 2 : 1) : 0;
            SheetControls["theme"].SelectedIndex = s.Theme == null || ThemeIndex(s.Theme) < 0 ? 0 : ThemeIndex(s.Theme) + 1;
            SheetControls["pins"].SelectedIndex = OnOff(s.PinNumbers);
            SheetControls["positions"].SelectedIndex = OnOff(s.BoardPositions);
            SheetControls["arrows"].SelectedIndex = OnOff(s.PortArrows);
            SheetControls["buses"].SelectedIndex = OnOff(s.Buses);
            SheetControls["pulse"].SelectedIndex = OnOff(s.TracePulse);
            SheetControls["width"].SelectedIndex = s.LineWidth == null ? 0 : WidthIndex(s.LineWidth.Value) + 1;
            MachineBus bus = _session?.Bus ?? MachineBus.Unknown;
            for (int i = 0; i < s_buses.Length; i++)
            {
                if (s_buses[i] == bus)
                    SheetControls["bus"].SelectedIndex = i;
            }
        }

        private DisplaySettings ReadDefaults()
        {
            DisplaySettings d = new()
            {
                NameStyle = (SignalNameStyle)Math.Max(0, (DefaultControls["names"]).SelectedIndex),
                Symbols = (DefaultControls["symbols"]).SelectedIndex == 1 ? SymbolStyle.Modern : SymbolStyle.NorskData,
                PinNumbers = DefaultControls["pins"].SelectedIndex == 0,
                BoardPositions = DefaultControls["positions"].SelectedIndex == 0,
                PortArrows = DefaultControls["arrows"].SelectedIndex == 0,
                Buses = DefaultControls["buses"].SelectedIndex == 0,
                TracePulse = DefaultControls["pulse"].SelectedIndex == 0,
                LineWidth = DisplaySettings.LineWidthChoices[Math.Max(0, DefaultControls["width"].SelectedIndex)],
            };
            // the theme for all sheets stays what Settings > Appearance chose
            d.Theme = UiSettings.Instance.Theme ?? "Light";
            return d;
        }

        private SheetDisplay ReadSheet()
        {
            SheetDisplay s = new();
            int i = SheetControls["names"].SelectedIndex;
            if (i > 0)
                s.NameStyle = DisplaySettings.NameStyleText((SignalNameStyle)(i - 1));
            i = SheetControls["symbols"].SelectedIndex;
            if (i > 0)
                s.Symbols = i == 2 ? "modern" : "nd";
            i = SheetControls["theme"].SelectedIndex;
            if (i > 0)
                s.Theme = _themeIds[i - 1];
            s.PinNumbers = ReadOnOff("pins");
            s.BoardPositions = ReadOnOff("positions");
            s.PortArrows = ReadOnOff("arrows");
            s.Buses = ReadOnOff("buses");
            s.TracePulse = ReadOnOff("pulse");
            i = SheetControls["width"].SelectedIndex;
            if (i > 0)
                s.LineWidth = DisplaySettings.LineWidthChoices[i - 1];
            // an empty box (or one that is not a whole number of at least 1) uses the value for all sheets
            if (SheetChipsPerPage != null && int.TryParse(SheetChipsPerPage.Text, System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out int chips) && chips >= 1)
                s.ChipsPerPage = chips;
            return s;
        }

        private bool? ReadOnOff(string key)
        {
            int i = SheetControls[key].SelectedIndex;
            return i <= 0 ? null : i == 1;
        }

        /// <summary>
        /// The texts of the line width choices: "1 x (normal)", "1.5 x" and so on.
        /// </summary>
        private static string[] WidthTexts()
        {
            double[] w = DisplaySettings.LineWidthChoices;
            string[] texts = new string[w.Length];
            for (int i = 0; i < w.Length; i++)
                texts[i] = w[i].ToString("0.##", System.Globalization.CultureInfo.InvariantCulture) + " x" + (w[i] == 1 ? " (normal)" : "");
            return texts;
        }

        /// <summary>
        /// The choice nearest to a line width factor (a hand-written file may hold any value).
        /// </summary>
        private static int WidthIndex(double value)
        {
            double[] w = DisplaySettings.LineWidthChoices;
            int best = 0;
            for (int i = 1; i < w.Length; i++)
            {
                if (Math.Abs(w[i] - value) < Math.Abs(w[best] - value))
                    best = i;
            }
            return best;
        }

        private static int OnOff(bool? v) => v == null ? 0 : v.Value ? 1 : 2;

        private int ThemeIndex(string id)
        {
            for (int i = 0; i < _themeIds.Count; i++)
            {
                if (string.Equals(_themeIds[i], id, StringComparison.OrdinalIgnoreCase))
                    return i;
            }
            return -1;
        }

        private static bool Same(SheetDisplay a, SheetDisplay b)
            => a.NameStyle == b.NameStyle && a.Symbols == b.Symbols && a.Theme == b.Theme && a.PinNumbers == b.PinNumbers
            && a.BoardPositions == b.BoardPositions && a.PortArrows == b.PortArrows && a.Buses == b.Buses && a.TracePulse == b.TracePulse
            && a.LineWidth == b.LineWidth && a.ChipsPerPage == b.ChipsPerPage;

        /// <summary>
        /// Asks the main window to close the Settings tab this page is in.
        /// </summary>
        public void Close() => CloseRequested?.Invoke();
    }
}

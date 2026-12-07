using System;
using System.Collections.Generic;
using System.Text;
using System.Windows.Input;
using Avalonia.Controls;
using Avalonia.Layout;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Puts the window's parts into the RetroFrame frame: the tool row in named groups, the view switch at the
    /// right end of the page tabs, the drawing as the page of those tabs, and the mode text in the title row.
    /// </summary>
    /// <remarks>
    /// The buttons are written once in MainWindow.axaml (inside the hidden Holder panel), so their names, click
    /// handlers and tooltips stay in one place; this file only moves them to where the frame shows them. The
    /// groups follow the owner's choice of 6 December 2026: one tool row with named groups, like a modern office
    /// program (docs/RETROFRAME-MOVE.md).
    /// </remarks>
    public partial class MainWindow
    {
        // True while FillPageTabs rebuilds the tabs: a page tab may only be closed then, never by the user.
        private bool _fillingTabs;

        // The window's named commands by name; filled from the table in MainWindow.Commands.cs.
        private readonly Dictionary<string, UiCommand> _commands = new(StringComparer.Ordinal);

        // The key of the Settings tab in the page strip.
        private const string SettingsKey = "settings";

        // The open Settings tab and its Display page, or null while it is closed.
        private RetroFrame.Avalonia.Controls.SettingsTab? _settingsTab;
        private SettingsPage? _settingsPage;

        // True after the user closed the bar over the drawing with its X or Esc; the next view brings it back.
        private bool _contextBarClosed;

        // The tool windows that are open, one copy each (null while closed); the bus panel and the signal plot
        // keep theirs in MainWindow.Sim.cs.
        private BoardWindow? _boardWindow;
        private BusUseWindow? _busUseWindow;
        private CardLibraryWindow? _cardLibraryWindow;

        /// <summary>
        /// Gets the frame's tool row, for tests and the MCP server.
        /// </summary>
        public RetroFrame.Avalonia.Controls.ToolRow ToolRow => Tools;

        /// <summary>
        /// Gets the window's named commands by name (UI style guide section 13), for tests and the MCP server.
        /// </summary>
        public IReadOnlyDictionary<string, UiCommand> Commands => _commands;

        /// <summary>
        /// Runs one named command as a click on its menu item or button does.
        /// </summary>
        /// <param name="line">
        /// The command's name, <c>ui.thing.verb</c>, then a space and its value when it takes one
        /// (<c>ui.block.open U2</c>).
        /// </param>
        /// <returns>
        /// Null when it ran, otherwise why it did not.
        /// </returns>
        public string? RunCommand(string line)
        {
            line = line.Trim();
            int space = line.IndexOf(' ');
            string name = space < 0 ? line : line.Substring(0, space);
            string? value = space < 0 ? null : line.Substring(space + 1).Trim();
            if (!_commands.TryGetValue(name, out UiCommand? command))
                return "No command is called " + name + "; the list is the window's ui-commands answer.";
            return command.Run(value);
        }

        // one line per command: its name, its value when it takes one, "off" when it cannot be used now, what it
        // does, and where it lives when that is another window
        private string CommandListText()
        {
            StringBuilder sb = new();
            // a Dictionary cannot be indexed: foreach is the only way through it
            foreach (KeyValuePair<string, UiCommand> pair in _commands)
            {
                UiCommand c = pair.Value;
                sb.Append(pair.Key);
                if (c.ValueHint != null)
                    sb.Append(" <").Append(c.ValueHint).Append('>');
                else if (c.Where != null && c.ControlCount == 0)
                    sb.Append(" (window not open)");
                else if (!c.Enabled)
                    sb.Append(" (off now)");
                sb.Append(": ").Append(c.Description);
                if (c.Where != null)
                    sb.Append(" [in ").Append(c.Where).Append(']');
                sb.Append('\n');
            }
            return sb.ToString();
        }

        // a command that takes a value; the controls made for single items attach to it with Bind(name, control,
        // value, handler); where says which other window they live in (null: this one); handler runs a value no
        // control carries now (the items of a right-click menu exist only while it is open)
        private void AddValue(string name, string description, string valueHint, string? where = null, UiCommand.ValueHandler? handler = null)
            => _commands.Add(name, new UiCommand(name, description, valueHint, handler) { Where = where });

        // a command of another window: listed always, its controls attach while that window is open
        private void AddElsewhere(string name, string description, string where)
            => _commands.Add(name, new UiCommand(name, description) { Where = where });

        /// <summary>
        /// Puts one of the window's named commands on a control another window or a list builds.
        /// </summary>
        /// <param name="name">
        /// The command's name.
        /// </param>
        /// <param name="control">
        /// The button or menu item.
        /// </param>
        /// <param name="handler">
        /// What the control does.
        /// </param>
        public void Bind(string name, Control control, UiCommand.Handler handler) => _commands[name].Attach(control, handler);

        /// <summary>
        /// Puts one of the window's named commands that takes a value on a control made for one item.
        /// </summary>
        /// <param name="name">
        /// The command's name.
        /// </param>
        /// <param name="control">
        /// The button or menu item.
        /// </param>
        /// <param name="value">
        /// The item the control stands for.
        /// </param>
        /// <param name="handler">
        /// What the control does.
        /// </param>
        public void Bind(string name, Control control, string value, UiCommand.Handler handler) => _commands[name].Attach(control, value, handler);

        /// <summary>
        /// Takes named commands off the controls of a window that closes.
        /// </summary>
        /// <param name="controls">
        /// The window's controls that carried a command.
        /// </param>
        public void Unbind(params Control[] controls)
        {
            // a Dictionary cannot be indexed: foreach is the only way through it
            foreach (KeyValuePair<string, UiCommand> pair in _commands)
            {
                for (int i = 0; i < controls.Length; i++)
                    pair.Value.Detach(controls[i]);
            }
        }

        // one command of the table in MainWindow.Commands.cs: its name, what it does and the controls that carry it
        private void Add(string name, string description, params (Control Control, UiCommand.Handler Handler)[] on)
        {
            UiCommand command = new(name, description);
            for (int i = 0; i < on.Length; i++)
                command.Attach(on[i].Control, on[i].Handler);
            _commands.Add(name, command);
        }

        private static (Control Control, UiCommand.Handler Handler) On(Control control, UiCommand.Handler handler) => (control, handler);

        private void BuildFrame()
        {
            AddCommands();
            AddToolCommands();
            Tools.AddGroup("History", false, Take(TbBack), Take(TbForward));
            Tools.AddGroup("File", false, Take(TbNew), Take(TbOpen), Take(TbSave), Take(TbExportPng), Take(TbExportSvg));
            Tools.AddGroup("Edit", false, Take(TbUndo), Take(TbRedo), Take(TbEditMode));
            // PickTool keeps one of Select, Place, Wire and Trace on, so the group does not switch them itself
            Tools.AddGroup("Tools", false, Take(TbSelect), Take(TbPlace), Take(TbWire), Take(TbBus), Take(TbTrace));
            Tools.AddGroup("Blocks", false, Take(TbMakeBlock), Take(TbUpLevel));
            Tools.AddGroup("Zoom", false, Take(TbZoomIn), Take(TbZoomOut), Take(TbFit));
            Tools.AddGroup("Show", false, Take(TbPinNumbers), Take(TbBoardPositions), Take(TbPortArrows), Take(TbShowBuses));
            Tools.AddGroup("Simulate", false, Take(TbRun), Take(TbPause), Take(TbStep), Take(TbReset), Take(TbPlot));
            // the group name replaces the old "On photos:" label: these mark the PCB photos, they are not views
            Tools.AddGroup("On photos", false, Take(TbChipBoxes), Take(TbBoardCorners), Take(TbEdgeFingers));
            Tools.AddGroup("Chip", false, Take(ChipBox));

            // the view switch at the right end of the tab strip (owner's choice: pages as tabs, views as a switch)
            StackPanel views = new() { Orientation = Orientation.Horizontal, Spacing = 2 };
            views.Children.Add(Take(TbViewDrawing));
            views.Children.Add(Take(TbViewCard));
            views.Children.Add(Take(TbViewOriginal));
            views.Children.Add(Take(TbViewFront));
            views.Children.Add(Take(TbViewBack));
            PageTabs.Tools = views;

            Frame.TitleRight = Take(ModeText);
            Frame.SettingsCommand = new Run(() => OpenSettings());

            // the drawing page is the content of every drawing tab; the tab only says which page it shows
            Take(DrawingPage);
            // the drawing tabs are opened with userCanClose false: no close button, middle click and Ctrl+W leave
            // them, and only FillPageTabs removes them; Settings closes like any tab
            PageTabs.Closed += key =>
            {
                if (key == SettingsKey)
                {
                    _settingsPage = null;
                    _settingsTab = null;
                }
            };
            PageTabs.Selected += OnPageTabPicked;
            PageTabs.Open("drawing", "Drawing", DrawingPage, userCanClose: false);

            // the bar over the drawing shows while one of the bars inside it has something to show
            Control[] bars = { CardBar, PagePickerBar, PhotoPickerBar, ReadBar };
            for (int i = 0; i < bars.Length; i++)
                bars[i].PropertyChanged += OnInnerBarChanged;
            // Esc closes the bar only when nothing else used it (the drawing's tools use Esc first)
            AddHandler(KeyDownEvent, OnContextBarKey, Avalonia.Interactivity.RoutingStrategies.Bubble);
        }

        /// <summary>
        /// Gets a value indicating whether the bar over the drawing shows, for tests.
        /// </summary>
        public bool ContextBarShown => ContextBar.IsVisible;

        /// <summary>
        /// Closes the bar over the drawing until the view changes, as its X and Esc do.
        /// </summary>
        public void CloseContextBar()
        {
            _contextBarClosed = true;
            ShowContextBar();
        }

        private void ShowContextBar()
        {
            bool any = CardBar.IsVisible || PagePickerBar.IsVisible || PhotoPickerBar.IsVisible || PhotoChipBar.IsVisible || ReadBar.IsVisible;
            ContextBar.IsVisible = any && !_contextBarClosed;
        }

        private void OnInnerBarChanged(object? sender, Avalonia.AvaloniaPropertyChangedEventArgs e)
        {
            if (e.Property == IsVisibleProperty)
                ShowContextBar();
        }

        private void OnCloseContextBar(object? sender, Avalonia.Interactivity.RoutedEventArgs e) => CloseContextBar();

        private void OnContextBarKey(object? sender, Avalonia.Input.KeyEventArgs e)
        {
            if (e.Handled || e.Key != Avalonia.Input.Key.Escape || !ContextBar.IsVisible)
                return;
            CloseContextBar();
            e.Handled = true;
        }

        /// <summary>
        /// Gets the size and place a tool window opens with and keeps, for tests.
        /// </summary>
        /// <param name="key">
        /// The window's name in the settings (<c>board</c>, <c>bus-use</c>, ...).
        /// </param>
        /// <returns>
        /// The remembered size and place; empty numbers before the window was first closed.
        /// </returns>
        public static RetroFrame.Avalonia.Controls.WindowPlacement ToolPlace(string key)
        {
            System.Collections.Generic.Dictionary<string, RetroFrame.Avalonia.Controls.WindowPlacement> places = Themes.UiSettings.Instance.WindowPlaces;
            if (!places.TryGetValue(key, out RetroFrame.Avalonia.Controls.WindowPlacement? place))
            {
                place = new RetroFrame.Avalonia.Controls.WindowPlacement();
                places[key] = place;
            }

            return place;
        }

        // Shows a tool window owned by this one, at its remembered size and place, which it saves when it closes.
        private void ShowTool(Window window, string key)
        {
            ToolPlace(key).Track(window, place => Themes.UiSettings.Instance.Save());
            window.Show(this);
        }

        /// <summary>
        /// Says once, in the status text, which settings files were copied from the old place at this start, or were
        /// kept there for want of room (UI style guide section 17).
        /// </summary>
        /// <param name="copied">
        /// The copies made at this start.
        /// </param>
        internal void TellCopiedSettings(RetroFrame.Storage.CopyResult[] copied)
        {
            string text = "";
            for (int i = 0; i < copied.Length; i++)
            {
                RetroFrame.Storage.CopyResult c = copied[i];
                text += (text.Length == 0 ? "" : " ") + (c.Outcome == RetroFrame.Storage.CopyOutcome.Copied
                    ? c.Name + " copied to " + c.NewPath + "."
                    : c.Name + " stays in " + c.UsePath + ": not enough free space for a copy.");
            }

            StatusText.Text = text;
        }

        // Takes a control out of the panel it was written in, so it can be put into the frame.
        private static T Take<T>(T control)
            where T : Control
        {
            if (control.Parent is Panel panel)
                panel.Children.Remove(control);
            return control;
        }

        private void OnPageTabPicked(string? key)
        {
            if (_fillingTabs || key == null || key == SettingsKey)
                return;
            if (key == "card")
            {
                if (_view != ViewOverview)
                    ShowView(ViewOverview);
                return;
            }

            if (key.StartsWith("page:", StringComparison.Ordinal) && _session != null)
            {
                int index = int.Parse(key.AsSpan(5), System.Globalization.CultureInfo.InvariantCulture);
                if (_view == ViewOverview || index != _session.PageIndex)
                    ShowDrawnPage(index);
            }
        }

        // A command that runs one action, for the frame's Settings button.
        private sealed class Run : ICommand
        {
            private readonly Action _action;

            public Run(Action action) => _action = action;

            public event EventHandler? CanExecuteChanged
            {
                add { }
                remove { }
            }

            public bool CanExecute(object? parameter) => true;

            public void Execute(object? parameter) => _action();
        }
    }
}

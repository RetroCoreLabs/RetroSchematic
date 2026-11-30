//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Globalization;
using System.IO;
using System.Text;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Media.Imaging;
using Avalonia.Threading;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The window link: an in-memory record of what the window shows (<see cref="State"/>),
    /// kept current as the view changes, and the local pipe that answers questions about it
    /// (<see cref="WindowLinkServer"/>; the MCP server's <c>window_*</c> tools ask it).
    /// </summary>
    public partial class MainWindow
    {
        private WindowLinkServer? _link;
        private bool _statePending;
        private bool _stateHooked;
        private DispatcherTimer? _stateTimer;

        /// <summary>
        /// What the window shows now. Filled on the UI thread each time the view, the pick or the
        /// status bar may have changed, and again for every window link request.
        /// </summary>
        public ShownState State { get; } = new();

        /// <summary>
        /// The window link served, or null when it is not started.
        /// </summary>
        public WindowLinkServer? Link => _link;

        /// <summary>
        /// Starts the window link: the pipe answers until the window closes.
        /// </summary>
        /// <param name="pipeName">
        /// The pipe name; null for <see cref="WindowLinkServer.NameForThisProcess"/>.
        /// </param>
        /// <returns>
        /// The server.
        /// </returns>
        public WindowLinkServer StartLink(string? pipeName = null)
        {
            if (_link != null)
                return _link;
            HookState();
            RefreshState();
            _link = new WindowLinkServer(pipeName ?? WindowLinkServer.NameForThisProcess(), AnswerOnUiThreadAsync);
            _link.Start();
            Closed += OnLinkWindowClosed;
            return _link;
        }

        /// <summary>
        /// Stops the window link, if it runs.
        /// </summary>
        public void StopLink()
        {
            _link?.Dispose();
            _link = null;
            _stateTimer?.Stop();
        }

        /// <summary>
        /// Fills <see cref="State"/> from what the window shows now. Must run on the UI thread.
        /// </summary>
        public void RefreshState()
        {
            _statePending = false;
            ShownState s = State;
            s.BeginFill();
            SheetSession? session = _session;
            s.CardFile = session?.SheetPath ?? "";
            s.SheetName = session == null ? "" : session.Editor.Root.Sheet.Id + " " + session.Editor.Root.Sheet.Title;
            s.View = _view;
            s.ViewText = ViewInWords();
            s.Level = session == null ? "" : string.Join("/", session.Editor.LevelPath);
            s.Page = session == null || session.Pages == null ? ""
                : (session.PageIndex + 1).ToString(CultureInfo.InvariantCulture) + " of " + session.PageCount.ToString(CultureInfo.InvariantCulture)
                    + (session.CurrentPage == null ? "" : " (id " + session.CurrentPage.Id + ")");
            s.Layout = session?.Editor.ShownLayout ?? "";
            s.Symbols = session == null
                ? (UiSettings.Instance.NdSymbols ? "ND 1976" : "modern") + " (no sheet open)"
                : session.Style == SymbolStyle.NorskData ? "ND 1976" : "modern";
            s.Zoom = ZoomShown();
            s.EditMode = session != null && session.EditMode;
            s.Tool = TbSelect.IsChecked == true ? "select" : TbPlace.IsChecked == true ? "place chip" + (ChipBox.SelectedItem is string chip ? " " + chip : "")
                : TbWire.IsChecked == true ? "wire" : TbTrace.IsChecked == true ? "trace" : "none";
            s.Simulation = _simulation == null ? "off" : (SimRunning ? "running" : "paused") + ", " + _simulation.Status().Replace('\n', ' ');

            Toggle(s, PinNumbersItem);
            Toggle(s, BoardPositionsItem);
            Toggle(s, PortArrowsItem);
            Toggle(s, SupplyPortsItem);
            Toggle(s, ShowBusesItem);
            Toggle(s, ScanBehindItem);
            Toggle(s, SplitPagesItem);
            Toggle(s, PlanePortsFaceItem);
            Toggle(s, ChipBoxesItem);
            Toggle(s, BoardCornersItem);
            Toggle(s, EdgeFingersItem);
            Toggle(s, SimLogicOnlyItem);
            s.Toggles.Add(new("Original: pick the page by hand", PageByHand.IsChecked == true));
            s.Toggles.Add(new("Original: wire assist", WireAssist.IsChecked == true));
            s.Toggles.Add(new("Original: draw box", DrawBox.IsChecked == true));

            UiSettings u = UiSettings.Instance;
            s.Settings.Add(new("theme", u.Theme ?? "(default)"));
            s.Settings.Add(new("signal names", session == null ? u.NameStyle : session.NameStyle.ToString()));
            s.Settings.Add(new("line width", u.LineWidth.ToString("0.##", CultureInfo.InvariantCulture)));
            s.Settings.Add(new("trace pulse", u.TracePulse ? "on" : "off"));
            s.Settings.Add(new("simulation mode", SimModeChoice.ToString()));
            s.Settings.Add(new("bus", session == null ? "(no sheet)" : SheetSession.BusText(session.Bus)));
            s.Settings.Add(new("chip catalogue", session?.Editor.Catalog == null ? "(none found)" : "found"));
            s.Settings.Add(new("unsaved changes", session != null && session.Editor.Modified ? "yes" : "no"));

            string picked = session?.Selected ?? "";
            s.Picked = picked;
            s.PickedName = session == null || picked.Length == 0 ? "" : session.PlaceNow().Label;
            s.PickedSignal = session == null || picked.Length == 0 ? "" : session.SignalAt(picked);
            s.Traced = session == null || session.Traced.Length == 0 ? "" : session.TracedName;
            s.PhotoPick = _view == ViewFront ? FrontView.PickedRef ?? "" : _view == ViewBack ? BackView.PickedRef ?? "" : "";
            s.Hover = Canvas.HoverText ?? "";
            s.Details = Details.PlainText;
            s.Status = StatusText.Text ?? "";
            if (session?.BusWarning != null)
                s.Warnings.Add(session.BusWarning);
            if (_pcbProblem.Length > 0)
                s.Warnings.Add(_pcbProblem);
            if (u.LoadProblem != null)
                s.Warnings.Add(u.LoadProblem);
            if (ReadBar.IsVisible && !string.IsNullOrEmpty(ReadStatus.Text))
                s.Warnings.Add("reading bar: " + ReadStatus.Text);
            if (_link?.LastProblem != null)
                s.Warnings.Add("window link: " + _link.LastProblem);
            s.EndFill();
        }

        /// <summary>
        /// Answers one window link request. Must run on the UI thread.
        /// </summary>
        /// <param name="topic">
        /// The topic (<see cref="WindowTopics"/>).
        /// </param>
        /// <param name="argument">
        /// For <see cref="WindowTopics.Picture"/>: the largest width in pixels, or empty for the
        /// size on screen. Not used by the other topics.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public WindowLinkReply Answer(string topic, string argument)
        {
            // every answer reads the window as it is at this moment
            RefreshState();
            switch (topic)
            {
                case WindowTopics.Topics:
                    return WindowLinkReply.FromText(WindowTopics.Describe());
                case WindowTopics.Hello:
                    return WindowLinkReply.FromText(State.HelloText());
                case WindowTopics.View:
                    return WindowLinkReply.FromText(State.ViewAnswer());
                case WindowTopics.Selection:
                    return WindowLinkReply.FromText(State.SelectionAnswer());
                case WindowTopics.Problems:
                    return WindowLinkReply.FromText(ProblemsText());
                case WindowTopics.Picture:
                    return Picture(argument);
                default:
                    // the topics that change what the window shows or holds (MainWindow.Control.cs)
                    WindowLinkReply? done = AnswerControl(topic, argument);
                    if (done != null)
                        return done;
                    return WindowLinkReply.FromError("No topic called '" + topic + "'. The topics are:\n" + WindowTopics.Describe());
            }
        }

        /// <summary>
        /// The <see cref="WindowTopics.Problems"/> answer: the sheet check of the open sheet and
        /// the warnings of the drawing shown.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public string ProblemsText()
        {
            if (_session == null)
                return "No sheet is open.\n";
            StringBuilder sb = new();
            sb.Append("sheet check (whole sheet, every level):\n");
            sb.Append(SheetCheck.Report(SheetCheck.Run(_session.Editor.Root, _session.Editor.Catalog)));
            sb.Append("\ndrawing warnings for what is shown (view ").Append(_view);
            sb.Append(State.Level.Length > 0 ? ", level " + State.Level : "").Append(State.Page.Length > 0 ? ", page " + State.Page : "").Append("):\n");
            SchematicDrawing d = _session.Drawing;
            int count = 0;
            for (int i = 0; i < d.BusProblems.Count; i++, count++)
                sb.Append("  bus: ").Append(d.BusProblems[i]).Append('\n');
            for (int i = 0; i < d.Rerouted.Count; i++, count++)
                sb.Append("  wire rerouted: ").Append(d.Rerouted[i]).Append(i < d.RerouteReasons.Count ? " - " + d.RerouteReasons[i] : "").Append('\n');
            for (int i = 0; i < d.LabelNotes.Count; i++, count++)
                sb.Append("  label: ").Append(d.LabelNotes[i]).Append('\n');
            if (_session.BusWarning != null)
            {
                sb.Append("  sheet: ").Append(_session.BusWarning).Append('\n');
                count++;
            }
            if (_pcbProblem.Length > 0)
            {
                sb.Append("  photos: ").Append(_pcbProblem).Append('\n');
                count++;
            }
            if (count == 0)
                sb.Append("  (none)\n");
            return sb.ToString();
        }

        // the link's requests come on a pool thread; the window is read on its own thread
        private Task<WindowLinkReply> AnswerOnUiThreadAsync(string topic, string argument)
            => Dispatcher.UIThread.InvokeAsync(() => Answer(topic, argument)).GetTask();

        private WindowLinkReply Picture(string argument)
        {
            Control area = DrawingArea;
            int w = (int)Math.Ceiling(area.Bounds.Width), h = (int)Math.Ceiling(area.Bounds.Height);
            if (w <= 0 || h <= 0)
                return WindowLinkReply.FromError("The drawing area has no size yet (the window is not shown or is minimised).");
            double scale = 1;
            if (argument.Length > 0)
            {
                if (!int.TryParse(argument, NumberStyles.Integer, CultureInfo.InvariantCulture, out int most) || most < 16)
                    return WindowLinkReply.FromError("The picture argument is the largest width in pixels (16 or more), or empty; '" + argument + "' is not.");
                if (w > most)
                    scale = (double)most / w;
            }
            PixelSize size = new(Math.Max(1, (int)(w * scale)), Math.Max(1, (int)(h * scale)));
            // drawn by the window's own renderer into a bitmap, never taken from the screen
            using RenderTargetBitmap bmp = new(size, new Vector(96 * scale, 96 * scale));
            bmp.Render(area);
            using MemoryStream ms = new();
            bmp.Save(ms);
            return WindowLinkReply.FromPng(ms.ToArray());
        }

        private string ViewInWords()
        {
            if (_session == null)
                return "no sheet open";
            switch (_view)
            {
                case ViewDrawing:
                    return "our drawing" + (_session.Pages != null ? ", drawn page " + (_session.PageIndex + 1).ToString(CultureInfo.InvariantCulture) : "");
                case ViewCard:
                    return "the whole card, every block on one plane" + (CardBlockShown.Length > 0 ? ", " + CardBlockShown : "");
                case ViewOverview:
                    return "the card overview (its pages and photos)";
                case ViewOriginal:
                    return "original page " + (PagePicker.SelectedIndex + 1).ToString(CultureInfo.InvariantCulture) + " of "
                        + PagePicker.ItemCount.ToString(CultureInfo.InvariantCulture) + (PagePicker.SelectedItem is string t ? ": " + t : "");
                case ViewFront:
                    return "PCB photo, component side" + (PhotoPicker.SelectedItem is string f ? ": " + f : "");
                case ViewBack:
                    return "PCB photo, solder side" + (PhotoPicker.SelectedItem is string b ? ": " + b : "");
                default:
                    return _view;
            }
        }

        private double ZoomShown()
        {
            if (_view == ViewOriginal)
                return OriginalView.Zoom;
            if (_view == ViewFront)
                return FrontView.Zoom;
            if (_view == ViewBack)
                return BackView.Zoom;
            if (_view == ViewOverview)
                return 0;
            return Canvas.Zoom;
        }

        private static void Toggle(ShownState s, MenuItem item)
            => s.Toggles.Add(new((item.Header as string ?? item.Name ?? "").Replace("_", ""), item.IsChecked));

        // every click, key, wheel turn and status text change may change what is shown; one
        // refresh is queued for each burst of them
        private void HookState()
        {
            if (_stateHooked)
                return;
            _stateHooked = true;
            AddHandler(Button.ClickEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            AddHandler(MenuItem.ClickEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            AddHandler(PointerReleasedEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            AddHandler(PointerWheelChangedEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            AddHandler(KeyUpEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            AddHandler(SelectingItemsControl.SelectionChangedEvent, OnStateInput, RoutingStrategies.Bubble, handledEventsToo: true);
            StatusText.PropertyChanged += OnStatusTextChanged;
            // the simulation's time goes on without any input: read it once a second
            _stateTimer = new DispatcherTimer(TimeSpan.FromSeconds(1), DispatcherPriority.Background, OnStateTimer);
            _stateTimer.Start();
        }

        private void OnStateInput(object? sender, RoutedEventArgs e) => QueueRefresh();

        private void OnStatusTextChanged(object? sender, AvaloniaPropertyChangedEventArgs e)
        {
            if (e.Property == TextBlock.TextProperty)
                QueueRefresh();
        }

        private void OnStateTimer(object? sender, EventArgs e)
        {
            if (_simulation != null)
                QueueRefresh();
        }

        private void QueueRefresh()
        {
            if (_statePending)
                return;
            _statePending = true;
            Dispatcher.UIThread.Post(RefreshState, DispatcherPriority.Background);
        }

        private void OnLinkWindowClosed(object? sender, EventArgs e) => StopLink();
    }
}

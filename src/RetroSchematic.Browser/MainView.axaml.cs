//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Net.Http;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media.Imaging;
using Avalonia.Platform.Storage;
using Avalonia.Threading;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The one view of the web page, laid out as the desktop window is (MainView.axaml): the card
    /// picker, the left panel with the search box and the Parts, Signals and Found lists, the drawn
    /// pages as tabs with a picker for what to show (the drawing, an original page or a board
    /// photo), the Details panel with Back and Forward, and the status line. The drawing control,
    /// the picture view, the Details panel and the list rows are the desktop program's own.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The model and layout code read files with the ordinary file calls. In a browser those
    /// work on files held in memory, so this view fetches what is needed from the web server
    /// first and writes it under <see cref="_root"/> with the same folder layout as
    /// <c>src/</c>: the whole catalogue once at the start (one zip file), a card's file when the
    /// card is opened, a picture when it is first shown.
    /// </para>
    /// <para>
    /// The status line gives the time each step took, so the speed in a browser can be read off
    /// the page.
    /// </para>
    /// <para>
    /// This view only joins the parts: what a pick shows, what a search finds, where Back goes
    /// and what a list row says are worked out by the library (<see cref="SheetSession"/>,
    /// <see cref="NavHistory"/>) and by <see cref="SideRows"/>, as in the desktop window.
    /// </para>
    /// </remarks>
    internal sealed partial class MainView : UserControl, ISimulationHost, IDrawingMenuHost, IBoardPanelHost, IPhotoEditHost, IBusUseHost, IPhotoChipCheckHost, IPageBoxCheckHost
    {
        // where the data comes from (the web server in a browser, the repository's files in a test)
        private readonly IPageData _data;

        // where the fetched files are kept (the page's in-memory files in a browser); data/ on the
        // web server has the same layout under it
        private readonly string _root;

        // the first entry of the "show" picker
        private const string DrawingEntry = "Drawing";

        // the key of the one tab of a card without drawn pages, and the start of a drawn page's tab key
        private const string DrawingTab = "drawing";
        private const string PageTabStart = "page:";

        private readonly ComboBox _shows = new() { MinWidth = 260, VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _fit = new() { Content = "Fit", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _zoomIn = new() { Content = "Zoom in", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _zoomOut = new() { Content = "Zoom out", VerticalAlignment = VerticalAlignment.Center };

        // opens a card file from this computer, such as one handed over earlier by Download card
        private readonly Button _openFile = new() { Content = "Open file", VerticalAlignment = VerticalAlignment.Center };

        // on the drawing: every block of the card on one plane, as the desktop program's Whole card view
        private readonly ToggleButton _wholeCard = new() { Content = "Whole card", VerticalAlignment = VerticalAlignment.Center };

        // on the drawing of a card with blocks: back out of the block that was opened by a double click
        private readonly Button _up = new() { Content = "Up one level", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // on the drawing: edit mode, its undo and redo, and the changed card as a download
        private readonly ToggleButton _edit = new() { Content = "Edit", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _undo = new() { Content = "Undo", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _redo = new() { Content = "Redo", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _download = new() { Content = "Download card", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // in edit mode: remove what is picked, and the chip type a click on empty paper places
        private readonly Button _delete = new() { Content = "Delete", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ComboBox _placeType = new() { MinWidth = 130, VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // in edit mode, on what is picked: turn the chip (a small menu with the three choices), keep
        // the signal's wire path as drawn, or let it be routed automatically again
        private readonly Button _turn = new() { Content = "Turn chip", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _fixWire = new() { Content = "Fix wire", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _freeWire = new() { Content = "Route again", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // in edit mode: draw a wire path by hand, and the three things asked for in a panel under
        // the drawing (the desktop program asks for them in a dialog)
        private readonly Button _drawWire = new() { Content = "Draw wire", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _passive = new() { Content = "Passive part", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _newBus = new() { Content = "New bus", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _makeBlock = new() { Content = "Make block", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _boardFacts = new() { Content = "Board facts", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // the desktop program's exports, each handed to the browser as a download
        private readonly Button _export = new() { Content = "Export", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // the sheet's layouts (the desktop program's Layout menu), in a panel under the drawing
        private readonly Button _layouts = new() { Content = "Layouts", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private LayoutsPanel? _layoutsPanel;

        // the report of bus use over all cards (the desktop program's Bus use window), under the drawing
        private readonly Button _busUse = new() { Content = "Bus use", VerticalAlignment = VerticalAlignment.Center };
        private BusUsePanel? _busUsePanel;

        // the page actions of edit mode, in a panel under the drawing
        private readonly Button _pages = new() { Content = "Pages", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // a new, empty sheet (the desktop program's File > New)
        private readonly Button _new = new() { Content = "New", VerticalAlignment = VerticalAlignment.Center };

        // the card overview (the desktop program's Overview view): the card's pages, each a button
        private readonly Button _overview = new() { Content = "Overview", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private StackPanel? _overviewPanel;

        // the desktop program's View switches: what the drawing shows
        private readonly ToggleButton _modern = new() { Content = "Modern symbols", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _pinNumbers = new() { Content = "Pin numbers", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _positions = new() { Content = "Positions", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _portArrows = new() { Content = "Port arrows", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _supplyPorts = new() { Content = "Supply ports", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _showBuses = new() { Content = "Buses", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _scanBehind = new() { Content = "Scan behind", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _splitPages = new() { Content = "Split pages", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // the original page drawn faded under the drawing, and which of the card's pages it is (-1: none)
        private Bitmap? _scan;
        private int _scanSource = -1;

        // the check of the chips stored on a photo of the component side (the desktop program's
        // photo chip check): its state and rules, its button and its panel under the photo
        private readonly PhotoChipCheck _photoCheck;
        private readonly ToggleButton _checkChips = new() { Content = "Check chips", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private PhotoCheckPanel? _photoCheckPanel;

        // the check of the boxes stored on the card's original pages (the desktop program's check
        // on its Original view): its state and rules, its button and its panel under the page
        private readonly PageBoxCheck _pageCheck;
        private readonly ToggleButton _checkBoxes = new() { Content = "Check boxes", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private PageCheckPanel? _pageCheckPanel;

        // the original page in view (1 = the card's first), 0 when the view shows something else
        private int _shownSource;

        // the box to zoom to once the page being fetched is in view, or null
        private Rect? _zoomWhenShown;

        // on a board photo of the component side: stores the row lines shown as the card's rows
        private readonly Button _acceptRows = new() { Content = "Accept rows", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // the View switches as they stand for every card shown in this visit (a card's own values
        // win over them, as in the desktop program), and the one switch the card file has no value for
        private DisplaySettings _viewDefaults = new();
        private bool _showSupply = true;

        // the Settings tab (the desktop program's Display page in RetroFrame's settings tab), or
        // null while it is closed
        private const string SettingsKey = "settings";
        private readonly Button _settings = new() { Content = "Settings", VerticalAlignment = VerticalAlignment.Center };
        private SettingsPage? _settingsPage;
        private RetroFrame.Avalonia.Controls.SettingsTab? _settingsTab;

        // the theme in use before a card with a theme of its own was shown, to go back to
        private string? _themeBefore;

        // true while the View switches are set from the card, so that does not count as a click
        private bool _settingView;

        // the board panel under the drawing while it is open (the desktop program's Board window)
        private BoardPanel? _boardPanel;

        // the simulation of the card shown: Run lets time go on by itself, Step moves it one step,
        // Reset ends it. All the logic is in SheetSimulation (Render library), as in the desktop window
        private readonly Button _simRun = new() { Content = "Run", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _simPause = new() { Content = "Pause", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _simStep = new() { Content = "Step", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly Button _simReset = new() { Content = "Reset", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // logic only: every gate answers at once, no delays; off is the desktop program's starting choice
        private readonly ToggleButton _simLogicOnly = new() { Content = "Logic only", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // under the drawing: the signal plot, or the bus panel (one at a time)
        private readonly ToggleButton _simPlot = new() { Content = "Plot", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private readonly ToggleButton _simBus = new() { Content = "Bus panel", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };
        private SheetSimulation? _simulation;
        private DispatcherTimer? _simTimer;

        // on a board photo: draw the box of every chip, not only the one under the pointer and the one picked
        private readonly ToggleButton _chips = new() { Content = "Chips", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // on a board photo: draw the board's outline, the four corners the chip boxes are placed from
        private readonly ToggleButton _corners = new() { Content = "Corners", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // on a board photo: name the gold fingers of the card edge with their pins and signals
        private readonly ToggleButton _fingers = new() { Content = "Fingers", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // on a board photo: draw the board's grid, the column numbers and the row letters
        private readonly ToggleButton _grid = new() { Content = "Grid", VerticalAlignment = VerticalAlignment.Center, IsEnabled = false };

        // the edge fingers of the photo shown, the pins of the connector they belong to, and what
        // the grid's rows come from when the card has none stored
        private List<EdgeFinger> _photoFingers = new();
        private ConnectorInfo? _fingerPins;
        private string _rowsFrom = "";

        // the board photo in the picture view now (null for an original page or no picture), its
        // place in the card's list of photos, and where the board is on it: what the edit drags
        // on the photo work from
        private BoardPhoto? _shownPhoto;
        private int _shownPhotoIndex = -1;
        private GridPoint[]? _shownCorners;
        private PhotoScale? _shownScale;

        // the edit drags on a board photo (corners, row lines, fingers, chip boxes): the desktop program's own
        private readonly PhotoEdit _photoEdit;

        // where the outline of the photo shown came from: saved with the card, found in the picture, or the whole picture
        private string _cornersFrom = "";
        private readonly SchematicCanvas _canvas = new();
        private readonly ImageView _image = new() { IsVisible = false };

        // the page every tab shows: the drawing control and the picture view, one of them visible
        // the drawing (or a picture) on top; under it, when asked for, the signal plot or the bus
        // panel with a bar to drag between them
        private readonly Grid _drawingPage = new() { RowDefinitions = new RowDefinitions("*,Auto,0") };
        private readonly GridSplitter _simSplit = new() { Height = 4, IsVisible = false, ResizeDirection = GridResizeDirection.Rows };
        private readonly Border _simArea = new() { IsVisible = false };
        private SignalPlotPanel? _plot;
        private BusPanel? _busPanel;

        // in edit mode, in the right panel under Details: the picked signal's name, level, drive and
        // pull-up, and the picked part's and pin's confidence and note. The fields and the work are
        // the desktop program's own (FactsEditor); the two panels have the layout of its window's
        private readonly StackPanel _signalFactsPanel = new() { IsVisible = false, Margin = new Thickness(0, 8, 0, 0), Spacing = 4 };
        private readonly StackPanel _partFactsPanel = new() { IsVisible = false, Margin = new Thickness(0, 8, 0, 0), Spacing = 4 };
        private readonly FactsEditor _facts;

        // and under those: the picked signal's description, where it is read, tags and notes
        private readonly SignalTextEditor _signalText = new(new SignalTextFields());

        // with a bus picked: its signals, with Add, Remove picked, Redraw path and Delete bus
        private readonly BusMembersEditor _busMembers = new(new BusMembersFields());

        // with a switch block shown in Details: what it sets and its levers (edit mode)
        private readonly SwitchEditor _switches = new(new StackPanel { IsVisible = false, Margin = new Thickness(0, 8, 0, 0), Spacing = 4 });

        // what Details shows now; a switch block is not a pick on the drawing, so this is the
        // only place that knows one is shown
        private string _shownOwner = "";

        // the panel under the drawing that asks for something now (null when none does), and which
        // of the three it is
        private Control? _asking;
        private bool _areaAsks;
        private AddPassivePanel? _passivePanel;
        private NewBusPanel? _newBusPanel;
        private MakeBlockPanel? _makeBlockPanel;

        // the height the plot or the bus panel opens with
        private const double SimAreaHeight = 300;

        // the height a panel that asks for something opens with: room for its four fields and buttons
        private const double AskAreaHeight = 380;

        // Back and Forward through the picks, traces and page changes, as in the desktop window
        private readonly NavHistory _history = new();

        // the owner behind each row of the three lists
        private readonly List<string> _partOwners = new();
        private readonly List<string> _netOwners = new();
        private readonly List<string> _foundOwners = new();

        // true while the code fills or selects in a list or the tabs, so that is not taken for a pick
        private bool _syncingLists;
        private bool _settingWholeCard;
        private bool _settingEdit;

        // under the Details sections, on the whole-card view: one tick per block of the card. A block
        // without its tick is folded into a small box on the plane (as in the desktop window's list)
        private readonly StackPanel _blockTicks = new() { Spacing = 2 };
        private readonly Border _blockCard = new() { IsVisible = false };
        private bool _fillingBlocks;

        // under the Details sections: the board information, shown by the Board info button
        private readonly BoardInfoPanel _boardInfo = new();
        private bool _fillingTabs;
        private bool _navigating;

        // the card file (its path under data/sheets, with forward slashes) behind each row of the card
        // picker; null for a row that is a machine's heading
        private readonly List<string?> _cardFiles = new();

        // every card of the list, whatever the search box holds (the picker's rows are the ones that match)
        private readonly List<CardEntry> _allCards = new();

        // the file of the card that is open, as the card list names it; empty before the first
        private string _openedFile = "";

        // true while the picker's rows are replaced, so the picker's own selection change opens nothing
        private bool _fillingCards;

        // over the Drawing view of a card that has nothing drawn: says so, with a button to the original pages
        private readonly Border _emptyNote = new() { IsVisible = false, HorizontalAlignment = HorizontalAlignment.Center, VerticalAlignment = VerticalAlignment.Center, MaxWidth = 520 };
        // texts a person may want to copy are selectable (SelectableTextBlock): drag over them, then Ctrl+C
        private readonly SelectableTextBlock _emptyText = new() { TextWrapping = Avalonia.Media.TextWrapping.Wrap, FontSize = 15 };
        // "where am I" over the drawing of a card drawn in blocks: the card, then each block entered,
        // the last one being the level in view; a click on an earlier one goes back up to it
        private readonly Border _where = new() { IsVisible = false, HorizontalAlignment = HorizontalAlignment.Left, VerticalAlignment = VerticalAlignment.Top, Margin = new Thickness(8), Padding = new Thickness(8, 4) };
        private readonly StackPanel _whereParts = new() { Orientation = Orientation.Horizontal, Spacing = 6 };
        private readonly Button _emptyShow = new() { Content = "Show the original pages", HorizontalAlignment = HorizontalAlignment.Left, Margin = new Thickness(0, 10, 0, 0) };

        // the picture file behind each entry of the "show" picker; null for the drawing
        private readonly List<string?> _showFiles = new();

        // the entries of _showFiles that are not a file of the card but the web address of a photo the card
        // links in the ND PCB catalogue, and the photos fetched from those addresses so far
        private readonly HashSet<string> _showLinked = new(StringComparer.Ordinal);
        private readonly Dictionary<string, byte[]> _linkedPhotos = new(StringComparer.Ordinal);

        // the board type of the card shown (catalog/boards), or null, and then why there is none
        private BoardTemplate? _template;
        private string _templateProblem = "";

        // the chip boxes of the board photo shown, in the photo's pixels; empty for an original page
        private List<PcbBox> _photoBoxes = new();

        // the board outline found in each photo of the card shown that has no saved corners (null: none found)
        private readonly Dictionary<string, GridPoint[]?> _foundCorners = new(StringComparer.Ordinal);

        private SheetSession? _session;
        private bool _started;

        /// <summary>
        /// All the work the page has started that waits for data (the start, opening a card,
        /// showing a picture, a download). The page's tests wait for it; it never fails, because
        /// a failure is written to the status line.
        /// </summary>
        internal Task Work { get; private set; } = Task.CompletedTask;

        // Adds a piece of started work to Work. The work is started first (it is the argument) and
        // may start more work before it comes back (the start opens the card named in the address),
        // so Work is read after that and nothing started is lost.
        private void Track(Task work) => Work = Task.WhenAll(Work, work);

        /// <summary>
        /// The card shown, or null before one is opened.
        /// </summary>
        public SheetSession? Session => _session;

        /// <summary>
        /// The simulation running on the card shown, or null when none is.
        /// </summary>
        public SheetSimulation? Simulation => _simulation;

        /// <summary>
        /// The signal plot under the drawing, or null until the Plot button has shown it once.
        /// </summary>
        internal SignalPlotPanel? Plot => _plot;

        /// <summary>
        /// The bus panel under the drawing, or null until the Bus panel button has shown it once.
        /// </summary>
        internal BusPanel? BusPanel => _busPanel;

        // the status line of the card opened last (size and times), kept in front of a picture's line
        private string _opened = "";

        // the entry of the "show" picker (1 = the drawing) the page's address asked for; used once,
        // for the card the address named
        private int _showAtStart = 1;

        /// <summary>
        /// Builds the view; the data is fetched once the view is on the page.
        /// </summary>
        /// <summary>
        /// The drawing's edit tool (hand wire, bus path, place, move); null before a card is open.
        /// The tests click out a bus path through it.
        /// </summary>
        internal EditTool? Tool => _canvas.Tool;

        /// <summary>
        /// The editor of the picked signal's and part's facts (edit mode), for the tests.
        /// </summary>
        internal FactsEditor Facts => _facts;

        /// <summary>
        /// The panel with the picked signal's fields; visible in edit mode with a signal picked.
        /// </summary>
        internal StackPanel SignalFactsPanel => _signalFactsPanel;

        /// <summary>
        /// The panel with the picked part's and pin's fields; visible in edit mode with a part picked.
        /// </summary>
        internal StackPanel PartFactsPanel => _partFactsPanel;

        /// <summary>
        /// The fields of the picked signal's description, source, tags and notes (edit mode).
        /// </summary>
        internal SignalTextFields SignalText => _signalText.Fields;

        /// <summary>
        /// The controls of the bus panel (a bus picked): its signals and the four buttons.
        /// </summary>
        internal BusMembersFields BusMembers => _busMembers.Fields;

        /// <summary>
        /// The panel of the switch fields (edit mode, a switch block shown in Details).
        /// </summary>
        internal StackPanel SwitchPanel => _switches.Panel;

        /// <summary>
        /// What each row of the Parts list stands for, in the list's order ("part:13D",
        /// "switch:15E").
        /// </summary>
        internal IReadOnlyList<string> PartOwners => _partOwners;

        internal MainView(IPageData data)
        {
            _data = data;
            _root = data.Root;
            _photoCheck = new PhotoChipCheck(this);
            _pageCheck = new PageBoxCheck(this);
            // the settings of earlier visits, or the desktop program's defaults
            _viewDefaults = UiSettings.Instance.ToDefaults();
            _showSupply = UiSettings.Instance.ShowSupplyPorts;
            // makes the named parts of MainView.axaml (Frame, Cards, PartsList, Details, PageTabs, ...)
            InitializeComponent();

            _drawingPage.Children.Add(_canvas);
            _drawingPage.Children.Add(_image);
            // on top of the drawing, in the look of a Details section
            StackPanel emptyParts = new() { Margin = new Thickness(16) };
            emptyParts.Children.Add(_emptyText);
            emptyParts.Children.Add(_emptyShow);
            _emptyNote.Child = emptyParts;
            _emptyNote.Classes.Add("detail-card");
            _emptyShow.Click += OnEmptyShow;
            _drawingPage.Children.Add(_emptyNote);
            _where.Child = _whereParts;
            _where.Classes.Add("detail-card");
            _drawingPage.Children.Add(_where);
            Grid.SetRow(_simSplit, 1);
            Grid.SetRow(_simArea, 2);
            _drawingPage.Children.Add(_simSplit);
            _drawingPage.Children.Add(_simArea);
            _simArea.Bind(Border.BackgroundProperty, _simArea.GetResourceObservable("UiWindowBrush"));

            // at the right end of the tab strip: what the tab shows (the drawing, an original page, a photo)
            StackPanel tools = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(8, 0) };
            tools.Children.Add(_shows);
            PageTabs.Tools = tools;

            // the frame's tool row, in named groups as the desktop window has them (UI style guide section 18)
            _facts = new FactsEditor(_signalFactsPanel, _partFactsPanel);
            _facts.Said += OnFactsSaid;
            _facts.ButtonMade += OnFactsButtonMade;
            // under the Details rows, as in the desktop window: the frame's right panel is one
            // scrolling area, so the fields are reached by scrolling down past the rows
            RightStack.Children.Add(_signalFactsPanel);
            RightStack.Children.Add(_partFactsPanel);
            _signalText.Said += OnFactsSaid;
            _signalText.Fields.Save.Click += OnSaveSignalText;
            RightStack.Children.Add(_signalText.Fields.Panel);
            _busMembers.Said += OnFactsSaid;
            _busMembers.Fields.Add.Click += OnBusAdd;
            _busMembers.Fields.RemovePicked.Click += OnBusRemove;
            _busMembers.Fields.RedrawPath.Click += OnBusRedraw;
            _busMembers.Fields.DeleteBus.Click += OnBusDelete;
            RightStack.Children.Add(_busMembers.Fields.Panel);
            _switches.Said += OnFactsSaid;
            _switches.ButtonMade += OnSwitchButtonMade;
            RightStack.Children.Add(_switches.Panel);
            RightStack.Children.Add(BuildBlockCard());
            RightStack.Children.Add(_boardInfo);
            Tools.AddGroup("Edit", false, _edit, _undo, _redo, _delete, _download);
            Tools.AddGroup("Place chip", false, _placeType);
            Tools.AddGroup("Picked", false, _turn, _fixWire, _freeWire);
            Tools.AddGroup("Add", false, _drawWire, _passive, _newBus, _makeBlock);
            // one group: two groups of the same name stood as "Card" twice in the row's "more" menu
            Tools.AddGroup("Card", false, _boardFacts, _export, _layouts, _overview, _pages);
            ToolTip.SetTip(_layouts, "The sheet's layouts: show another set of places for the parts and wires, or add, copy, rename or delete one");
            _layouts.Click += OnLayouts;
            ToolTip.SetTip(_pages, "Give the sheet a pages list, add a page, or put the picked part on another page");
            _pages.Click += OnPages;
            ToolTip.SetTip(_overview, "The card's pages, each with its count of chips and parts and the original page it was read from; click one to draw it");
            _overview.Click += OnOverview;
            ToolTip.SetTip(_export, "The drawing as an SVG or PNG picture, or the card for KiCad, Logisim or Verilog: a file in the browser's downloads");
            MenuFlyout exportMenu = new();
            exportMenu.Items.Add(ExportItem("Drawing as SVG", OnExportSvg));
            exportMenu.Items.Add(ExportItem("Drawing as PNG", OnExportPng));
            exportMenu.Items.Add(ExportItem("KiCad", OnExportKiCad));
            exportMenu.Items.Add(ExportItem("Logisim", OnExportLogisim));
            exportMenu.Items.Add(ExportItem("Verilog", OnExportVerilog));
            exportMenu.Items.Add(ExportItem("Verilog for an FPGA", OnExportVerilogFpga));
            _export.Flyout = exportMenu;
            ToolTip.SetTip(_boardFacts, "Change the board's facts and its connectors, and take an original page or a photo off the card");
            _boardFacts.Click += OnBoardFacts;
            MenuItem turnRound = new() { Header = "Turned round" };
            MenuItem turnNever = new() { Header = "Never turned" };
            MenuItem turnAuto = new() { Header = "The layout decides" };
            turnRound.Click += OnTurnRound;
            turnNever.Click += OnTurnNever;
            turnAuto.Click += OnTurnAuto;
            MenuFlyout turnMenu = new();
            turnMenu.Items.Add(turnRound);
            turnMenu.Items.Add(turnNever);
            turnMenu.Items.Add(turnAuto);
            _turn.Flyout = turnMenu;
            ToolTip.SetTip(_turn, "Turn the picked chip round, never turn it, or let the layout decide");
            ToolTip.SetTip(_fixWire, "Keep the picked signal's wire path as it is drawn now; it is saved with the card");
            ToolTip.SetTip(_freeWire, "Route the picked signal automatically again");
            ToolTip.SetTip(_drawWire, "Draw a wire path by hand: click a pin, then the corners, then the pin it ends on");
            ToolTip.SetTip(_passive, "Add a passive part: a resistor, capacitor, diode, strap, resistor pack or DIP switch");
            ToolTip.SetTip(_newBus, "Make a bus of signals, then click out its path on the drawing");
            ToolTip.SetTip(_makeBlock, "Make a block from the picked parts: Ctrl-click them, or drag a box round them");
            ToolTip.SetTip(_delete, "Remove the part, wire or signal that is picked");
            ToolTip.SetTip(_placeType, "Pick a chip type, then click on empty paper to place one; (none) goes back to picking");
            ToolTip.SetTip(_undo, "Take back the last change");
            ToolTip.SetTip(_redo, "Make the change taken back again");
            Tools.AddGroup("Blocks", false, _up, _wholeCard);
            Tools.AddGroup("View", false, _modern, _pinNumbers, _positions, _portArrows, _supplyPorts, _showBuses, _scanBehind, _splitPages);
            ToolTip.SetTip(_splitPages, "Draw a crowded page as several drawn pages; off draws one page for each original page");
            _splitPages.IsCheckedChanged += OnSplitPages;
            ToolTip.SetTip(_scanBehind, "Draw the original page faded behind the drawing, to compare the two");
            _scanBehind.IsCheckedChanged += OnScanBehind;
            ToolTip.SetTip(_modern, "Draw the gates with modern symbols; off draws them as Norsk Data did in 1976");
            ToolTip.SetTip(_pinNumbers, "Write the pin number at every pin");
            ToolTip.SetTip(_positions, "Write each chip's position on the board (13D) at its symbol");
            ToolTip.SetTip(_portArrows, "Draw an arrow at each port of a block, in the direction its signal goes");
            ToolTip.SetTip(_supplyPorts, "Draw the block ports that carry only supply lines (GND, +5V, H)");
            ToolTip.SetTip(_showBuses, "Draw the buses; off draws each of their signals as a wire of its own");
            _modern.IsCheckedChanged += OnViewSwitch;
            _pinNumbers.IsCheckedChanged += OnViewSwitch;
            _positions.IsCheckedChanged += OnViewSwitch;
            _portArrows.IsCheckedChanged += OnViewSwitch;
            _supplyPorts.IsCheckedChanged += OnViewSwitch;
            _showBuses.IsCheckedChanged += OnViewSwitch;
            Tools.AddGroup("Simulate", false, _simRun, _simPause, _simStep, _simReset, _simLogicOnly, _simPlot, _simBus);
            ToolTip.SetTip(_simLogicOnly, "Simulate the logic only: every gate answers at once, without delays. A running simulation starts again at 0");
            ToolTip.SetTip(_simPlot, "Show the signal plot under the drawing: pick signals and see their levels over time");
            ToolTip.SetTip(_simBus, "Show the bus panel under the drawing: drive the card's bus with an address and a value");
            ToolTip.SetTip(_simRun, "Start the simulation and let time go on by itself; click a connector pin or a signal to set it");
            ToolTip.SetTip(_simPause, "Stop time; the values stay on the drawing");
            ToolTip.SetTip(_simStep, "Start the simulation if none runs, then move time on by one step");
            ToolTip.SetTip(_simReset, "End the simulation: the colours go and editing comes back");
            Tools.AddGroup("On photos", false, _chips, _corners, _fingers, _grid, _acceptRows, _checkChips);
            Tools.AddGroup("On pages", false, _checkBoxes);
            ToolTip.SetTip(_checkBoxes, "Check the boxes stored on the card's original pages one by one (chips, gates, pin numbers, codes): accept, reject, fix the box, add a box");
            _checkBoxes.IsCheckedChanged += OnCheckBoxes;
            ToolTip.SetTip(_checkChips, "Check the chips stored on this photo one by one: accept, reject, fix the box, add a box");
            _checkChips.IsCheckedChanged += OnCheckChips;
            KeyDown += OnCheckKeys;
            ToolTip.SetTip(_acceptRows, "Store the row lines shown (marked with a question mark) as the board's rows; a line can still be dragged after");
            _acceptRows.Click += OnAcceptRows;
            ToolTip.SetTip(_fingers, "Name the gold fingers of the card edge: point at one for its pin and signal, click to pick the signal");
            ToolTip.SetTip(_grid, "Draw the board's grid on the photo: column numbers and row letters");
            ToolTip.SetTip(_corners, "Draw the board's outline on the photo: the four corners the chip boxes are placed from");
            Tools.AddGroup("Zoom", false, _fit, _zoomIn, _zoomOut);
            Tools.AddGroup("File", false, _new, _openFile, _busUse, _settings);
            ToolTip.SetTip(_settings, "The settings: the theme, how every card is drawn, what this card draws its own way, and the fixed numbers");
            _settings.Click += OnSettings;
            PageTabs.Closed += OnPageTabClosed;
            ToolTip.SetTip(_busUse, "Bus use, all cards: every backplane signal each card uses and the chip pins it reaches. Fetches every card first");
            _busUse.Click += OnBusUse;
            ToolTip.SetTip(_new, "Start a new, empty sheet: for any machine, or a card for the NORD-10, the ND-100 or the ND-500");
            MenuFlyout newMenu = new();
            newMenu.Items.Add(ExportItem("New sheet", OnNewSheet));
            newMenu.Items.Add(ExportItem("New NORD-10 card", OnNewNord10));
            newMenu.Items.Add(ExportItem("New ND-100 card", OnNewNd100));
            newMenu.Items.Add(ExportItem("New ND-500 card", OnNewNd500));
            _new.Flyout = newMenu;
            ToolTip.SetTip(_zoomIn, "Zoom in on the middle of the drawing or picture");
            ToolTip.SetTip(_zoomOut, "Zoom out from the middle of the drawing or picture");
            ToolTip.SetTip(_openFile, "Open a card file from this computer, such as one saved earlier with Download card");
            _zoomIn.Click += OnZoomIn;
            _zoomOut.Click += OnZoomOut;
            _openFile.Click += OnOpenFile;
            ToolTip.SetTip(_chips, "Draw a box on every chip of the board photo");
            ToolTip.SetTip(_wholeCard, "Every block of the card drawn on one plane");
            ToolTip.SetTip(_up, "Leave the block shown and go back to the level above it");
            ToolTip.SetTip(_edit, "Let the drawing take changes. Nothing is saved on the web: Download card gives the changed file");
            ToolTip.SetTip(_download, "Save the card as it is now to this computer's downloads");
            ToolTip.SetTip(_fit, "The whole drawing or picture in view");
            PageTabs.Open(DrawingTab, "Drawing", _drawingPage, userCanClose: false);
            PageTabs.Selected += OnPageTabPicked;

            _shows.SelectionChanged += OnShowPicked;
            _fit.Click += OnFit;
            _chips.IsCheckedChanged += OnChipsToggled;
            _wholeCard.IsCheckedChanged += OnWholeCardToggled;
            _corners.IsCheckedChanged += OnCornersToggled;
            _fingers.IsCheckedChanged += OnFingersToggled;
            _grid.IsCheckedChanged += OnGridToggled;
            _edit.IsCheckedChanged += OnEditToggled;
            _undo.Click += OnUndo;
            _redo.Click += OnRedo;
            _download.Click += OnDownload;
            _delete.Click += OnDelete;
            _fixWire.Click += OnFixWire;
            _freeWire.Click += OnFreeWire;
            _drawWire.Click += OnDrawWire;
            _passive.Click += OnAddPassive;
            _newBus.Click += OnNewBus;
            _makeBlock.Click += OnMakeBlock;
            _simRun.Click += OnSimRun;
            _simPause.Click += OnSimPause;
            _simStep.Click += OnSimStep;
            _simReset.Click += OnSimReset;
            _canvas.SimulationClicked += OnSimClick;
            _simLogicOnly.IsCheckedChanged += OnLogicOnlyToggled;
            _simPlot.IsCheckedChanged += OnSimPlotToggled;
            _simBus.IsCheckedChanged += OnSimBusToggled;
            _placeType.SelectionChanged += OnPlaceTypePicked;
            _up.Click += OnUp;
            _canvas.InstanceOpened += OnInstanceOpened;
            _canvas.MenuRequested += OnMenuRequested;
            _photoEdit = new PhotoEdit(this);
            _image.EditStart = OnPhotoEditStart;
            _image.EditMove = OnPhotoEditMove;
            _image.EditEnd = OnPhotoEditEnd;
            _image.PictureMoved += OnPhotoMoved;
            _image.PictureClicked += OnPhotoClicked;
            _canvas.ToolMessage += OnToolMessage;
            Details.PinClicked += CentreOnPin;
            Details.SignalClicked += OnDetailsSignalClicked;
            Status = "Loading ...";
        }

        // the text of the frame's bottom row
        internal string Status
        {
            get => Frame.StatusText ?? "";
            set => Frame.StatusText = value;
        }

        /// <summary>
        /// Starts fetching the card list and the catalogue the first time the view is shown.
        /// </summary>
        /// <param name="e">
        /// The event data.
        /// </param>
        protected override void OnAttachedToVisualTree(VisualTreeAttachmentEventArgs e)
        {
            base.OnAttachedToVisualTree(e);
            if (_started)
                return;
            _started = true;
            Track(StartAndReportAsync());
        }

        private async Task StartAndReportAsync()
        {
            try
            {
                await StartAsync();
            }
            catch (Exception ex)
            {
                // reported on the page: there is no other place a web page can say it
                Status = "The data could not be loaded: " + ex.Message;
            }
        }

        // Fetches the file list and the catalogue, then fills the card picker.
        private async Task StartAsync()
        {
            Stopwatch watch = Stopwatch.StartNew();
            Status = "Fetching the card list and the catalogue ...";

            // the card list the publish step wrote: machine, number and title of every card, sorted
            // by machine and then by sheet number, as the desktop program's card library lists them
            List<CardEntry> cards = CardIndex.Read(System.Text.Encoding.UTF8.GetString(await FetchAsync("cards.txt")));

            byte[] zip = await FetchAsync("catalog.zip");
            long fetched = watch.ElapsedMilliseconds;
            using (MemoryStream ms = new(zip, writable: false))
                ZipFile.ExtractToDirectory(ms, _root + "/catalog", overwriteFiles: true);
            long unpacked = watch.ElapsedMilliseconds;

            _allCards.Clear();
            _allCards.AddRange(cards);
            FillCardFilter();
            FillCardPicker(CardSearch.Text ?? "");
            Status = cards.Count.ToString(CultureInfo.InvariantCulture) + " cards. Catalogue: "
                + (zip.Length / 1024).ToString(CultureInfo.InvariantCulture) + " KB fetched in " + Ms(fetched)
                + ", unpacked in " + Ms(unpacked - fetched) + ".";

            // a card named in the page's address is opened at once; picking it in the picker opens
            // it (OnCardPicked), and its "show" entry is chosen when the card is there
            string? card = QueryValue("card");
            if (card != null)
            {
                int index = _cardFiles.IndexOf(card);
                if (index < 0)
                    Status = "The address names the card " + card + ", which is not in the card list.";
                else
                {
                    _showAtStart = int.TryParse(QueryValue("show"), NumberStyles.None, CultureInfo.InvariantCulture, out int show) ? show : 1;
                    Cards.SelectedIndex = index;
                }
            }
        }

        // One value of the page address's query ("?card=a&show=2"), unescaped, or null when it is not there.
        private string? QueryValue(string name)
        {
            string[] pairs = _data.Query.TrimStart('?').Split('&');
            for (int i = 0; i < pairs.Length; i++)
            {
                int eq = pairs[i].IndexOf('=');
                if (eq > 0 && string.Equals(pairs[i].Substring(0, eq), name, StringComparison.Ordinal))
                    return Uri.UnescapeDataString(pairs[i].Substring(eq + 1));
            }
            return null;
        }

        // the stages in the order of the filter's entries after "All cards"
        private static readonly CardStage[] FilterStages = { CardStage.Drawn, CardStage.ChipsPlaced, CardStage.ChipsChecked, CardStage.ChipsMarked, CardStage.ScanOnly, CardStage.Nothing };

        // What a stage is called in the filter and at the end of a picker row.
        private static string StageName(CardStage stage) => stage switch
        {
            CardStage.Drawn => "drawn",
            CardStage.ChipsPlaced => "chips placed, not wired",
            CardStage.ChipsChecked => "not drawn, chips checked on the scan",
            CardStage.ChipsMarked => "not drawn, chips marked, not all checked",
            CardStage.ScanOnly => "not drawn, scan only",
            _ => "nothing yet",
        };

        // Fills the filter beside the search box: all cards, then one entry per stage with its number of cards.
        private void FillCardFilter()
        {
            Span<int> counts = stackalloc int[FilterStages.Length];
            for (int i = 0; i < _allCards.Count; i++)
                counts[Array.IndexOf(FilterStages, _allCards[i].Stage)]++;
            List<string> names = new(FilterStages.Length + 1);
            names.Add("All cards (" + _allCards.Count.ToString(CultureInfo.InvariantCulture) + ")");
            for (int i = 0; i < FilterStages.Length; i++)
            {
                string name = StageName(FilterStages[i]);
                names.Add(char.ToUpperInvariant(name[0]) + name.Substring(1) + " (" + counts[i].ToString(CultureInfo.InvariantCulture) + ")");
            }
            _fillingCards = true;
            try
            {
                CardFilter.ItemsSource = names;
                CardFilter.SelectedIndex = 0;
            }
            finally
            {
                _fillingCards = false;
            }
        }

        // Another entry was picked in the filter: the picker keeps the cards of that stage.
        private void OnCardFilterPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_fillingCards || _allCards.Count == 0)
                return;
            int matches = FillCardPicker(CardSearch.Text ?? "");
            Status = matches.ToString(CultureInfo.InvariantCulture) + " of " + _allCards.Count.ToString(CultureInfo.InvariantCulture)
                + " cards" + (CardFilter.SelectedIndex > 0 ? " are " + StageName(FilterStages[CardFilter.SelectedIndex - 1]) : "")
                + ((CardSearch.Text ?? "").Trim().Length > 0 ? " and match the search" : "") + ".";
        }

        // Fills the card picker with the cards that hold every word of the search text (in the card's
        // number, sheet number, title, machine or file name; upper and lower case are the same), one row
        // per card under a heading row for each machine. A heading cannot be picked. The card that is
        // open stays picked when it is among them.
        private int FillCardPicker(string search)
        {
            string[] words = search.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            List<ComboBoxItem> rows = new(_allCards.Count + 8);
            _cardFiles.Clear();
            string family = "";
            int matches = 0;
            int picked = -1;
            for (int i = 0; i < _allCards.Count; i++)
            {
                CardEntry c = _allCards[i];
                // the filter beside the search box: only the cards that have come that far
                bool all = CardFilter.SelectedIndex <= 0 || c.Stage == FilterStages[CardFilter.SelectedIndex - 1];
                for (int w = 0; w < words.Length && all; w++)
                {
                    all = c.Number.Contains(words[w], StringComparison.OrdinalIgnoreCase)
                        || c.Id.Contains(words[w], StringComparison.OrdinalIgnoreCase)
                        || c.Title.Contains(words[w], StringComparison.OrdinalIgnoreCase)
                        || c.Family.Contains(words[w], StringComparison.OrdinalIgnoreCase)
                        || c.File.Contains(words[w], StringComparison.OrdinalIgnoreCase);
                }
                if (!all)
                    continue;
                if (!string.Equals(c.Family, family, StringComparison.Ordinal))
                {
                    family = c.Family;
                    rows.Add(new ComboBoxItem { Content = family, IsEnabled = false, FontWeight = Avalonia.Media.FontWeight.Bold });
                    _cardFiles.Add(null);
                }

                // a card without a title is called by its file name
                string title = c.Title.Length > 0 ? c.Title : c.File.Substring(c.File.LastIndexOf('/') + 1);
                // a card with a drawing says so in its row, and so does one that has its chips and
                // no wires, so that nobody takes it for a finished drawing
                rows.Add(new ComboBoxItem
                {
                    Content = c.Number + "   " + title + (c.Stage == CardStage.Drawn ? "   (drawn)"
                        : c.Stage == CardStage.ChipsPlaced ? "   (chips placed, not wired)" : ""),
                });
                if (string.Equals(c.File, _openedFile, StringComparison.Ordinal))
                    picked = _cardFiles.Count;
                _cardFiles.Add(c.File);
                matches++;
            }
            _fillingCards = true;
            try
            {
                Cards.ItemsSource = rows;
                Cards.SelectedIndex = picked;
            }
            finally
            {
                _fillingCards = false;
            }
            Cards.PlaceholderText = words.Length == 0 && CardFilter.SelectedIndex <= 0 ? "Pick a card"
                : matches == 0 ? "No card matches"
                : matches.ToString(CultureInfo.InvariantCulture) + (matches == 1 ? " card matches: pick it here" : " cards match: pick one here");
            return matches;
        }

        // The text in the card search box changed: the picker keeps the cards that match.
        private void OnCardSearchChanged(object? sender, TextChangedEventArgs e)
        {
            if (_allCards.Count == 0)
                return;
            string text = CardSearch.Text ?? "";
            int matches = FillCardPicker(text);
            if (text.Trim().Length > 0)
                Status = matches == 0 ? "No card has \"" + text.Trim() + "\" in its number, title, machine or file name."
                    : matches.ToString(CultureInfo.InvariantCulture) + " of " + _allCards.Count.ToString(CultureInfo.InvariantCulture)
                        + " cards match. Enter opens the first; the list beside the search box has them all.";
        }

        // Enter in the card search box opens the first card that matches.
        private void OnCardSearchKey(object? sender, Avalonia.Input.KeyEventArgs e)
        {
            if (e.Key != Avalonia.Input.Key.Enter)
                return;
            e.Handled = true;
            OpenFirstMatch();
        }

        /// <summary>
        /// Opens the first card the search box's text leaves in the picker, as Enter in the box does.
        /// </summary>
        /// <returns>
        /// True when there was a card to open.
        /// </returns>
        internal bool OpenFirstMatch()
        {
            for (int i = 0; i < _cardFiles.Count; i++)
            {
                if (_cardFiles[i] != null)
                {
                    Cards.SelectedIndex = i;
                    return true;
                }
            }
            return false;
        }

        // The button on the note over an empty drawing: the first original page, as its entry in the Show picker.
        private void OnEmptyShow(object? sender, RoutedEventArgs e)
        {
            if (_showFiles.Count > 1)
                _shows.SelectedIndex = 1;
        }

        /// <summary>
        /// True while the note "this card is not redrawn yet" is over the Drawing view.
        /// </summary>
        internal bool EmptyNoteShown => _emptyNote.IsVisible;

        // The note over the Drawing view of a card with nothing drawn (no parts, no gates and no blocks
        // at its top level): what the card file does hold, and a button to its original pages. Not in
        // edit mode, where an empty sheet is where the drawing starts. A card drawn in blocks (3207)
        // has only block boxes at its top level, and those are a drawing: the note said "not redrawn
        // yet" on it until the blocks were counted (seen on the live page, 2026-12-25).
        private void ShowEmptyNote()
        {
            bool empty = _canvas.IsVisible && _session != null && !_session.EditMode && !_session.WholeCard
                && _session.Editor.LevelPath.Count == 0
                && _session.Editor.Root.Parts.Count == 0 && _session.Editor.Root.Gates.Count == 0
                && (_session.Editor.Root.Instances?.Count ?? 0) == 0;
            if (empty)
            {
                int pages = _session!.Editor.Root.Sources?.Count ?? 0;
                int photos = _session.Editor.Root.Photos?.Count ?? 0;
                _emptyText.Text = pages > 0
                    ? "This card is not redrawn yet. Its file holds " + pages.ToString(CultureInfo.InvariantCulture)
                        + (pages == 1 ? " scanned original page" : " scanned original pages")
                        + (photos > 0 ? " and " + photos.ToString(CultureInfo.InvariantCulture) + (photos == 1 ? " board photo" : " board photos") : "")
                        + ", but no parts and no wires, so there is nothing to draw here. The original pages are also in the picker at the right end of the tab strip."
                    : "This card is not redrawn yet, and its file holds no scanned original page either" + (photos > 0 ? ". Its board photos are in the picker at the right end of the tab strip." : ".");
                _emptyShow.Content = pages == 1 ? "Show the original page" : "Show the original pages";
                _emptyShow.IsVisible = pages > 0;
            }
            _emptyNote.IsVisible = empty;
        }

        /// <summary>
        /// The "where am I" line over the drawing as one text ("3207 SCSI/FLOPPY > U1 > U4"), or an
        /// empty text while it is not shown.
        /// </summary>
        internal string WhereText { get; private set; } = "";

        /// <summary>
        /// Goes back up to a level of the "where am I" line: 0 is the card's top level, 1 the first
        /// block entered, and so on. Does what a click on that part of the line does.
        /// </summary>
        /// <param name="level">
        /// How many blocks deep the level to show is.
        /// </param>
        internal void GoToLevel(int level)
        {
            if (_session == null || level < 0)
                return;
            if (_session.WholeCard)
            {
                // the first part of the line on the whole-card view: back to the card's top level
                _session.SetWholeCard(false);
            }
            while (_session.Editor.LevelPath.Count > level)
                _session.LeaveInstance();
            Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);
            Status = _session.Editor.LevelPath.Count == 0 ? "At the top level." : "Inside " + string.Join("/", _session.Editor.LevelPath) + ".";
        }

        // The "where am I" line: shown over the drawing of a card that has blocks, at its top level, inside
        // a block and on the whole-card view. A card with no blocks has one level, so it has no line.
        private void ShowWhere()
        {
            SheetSession? session = _session;
            bool blocks = session != null && ((session.Editor.Root.Instances?.Count ?? 0) > 0 || session.Editor.LevelPath.Count > 0);
            // chips and not one wire: the chips were placed from the checked boxes; the line says
            // so, so that nobody takes the card for a finished drawing
            bool noWires = session != null && session.Editor.Root.Parts.Count > 0 && CardLibrary.WiredSignals(session.Editor.Root) == 0;
            if (!_canvas.IsVisible || session == null || (!blocks && !noWires))
            {
                _where.IsVisible = false;
                WhereText = "";
                return;
            }
            Sheet sheet = session.Editor.Root.Sheet;
            string card = (sheet.Id + "  " + sheet.Title).Trim();
            if (card.Length == 0)
                card = "Card";
            if (!blocks)
            {
                _whereParts.Children.Clear();
                _whereParts.Children.Add(WhereHere(card + "  (chips placed from the checked boxes; the wires are not read yet)"));
                WhereText = card + " (chips placed, not wired)";
                _where.IsVisible = true;
                return;
            }
            IReadOnlyList<string> path = session.Editor.LevelPath;
            _whereParts.Children.Clear();
            System.Text.StringBuilder text = new(card);
            if (session.WholeCard)
            {
                _whereParts.Children.Add(WhereStep(card, 0));
                _whereParts.Children.Add(WhereArrow());
                _whereParts.Children.Add(WhereHere("whole card, every block on one plane"));
                text.Append(" > whole card");
            }
            else if (path.Count == 0)
            {
                _whereParts.Children.Add(WhereHere(card + "  (top level: click a block to open it)"));
            }
            else
            {
                _whereParts.Children.Add(WhereStep(card, 0));
                for (int i = 0; i < path.Count; i++)
                {
                    _whereParts.Children.Add(WhereArrow());
                    _whereParts.Children.Add(i == path.Count - 1 ? WhereHere(path[i]) : WhereStep(path[i], i + 1));
                    text.Append(" > ").Append(path[i]);
                }
            }
            WhereText = text.ToString();
            _where.IsVisible = true;
        }

        // A level above the one in view: a button that goes back up to it.
        private Button WhereStep(string name, int level)
        {
            Button b = new() { Content = name, Tag = level, Padding = new Thickness(6, 1), VerticalAlignment = VerticalAlignment.Center };
            ToolTip.SetTip(b, "Go back up to " + name);
            b.Click += OnWhereStep;
            return b;
        }

        // The level in view, in bold; selectable so it can be copied.
        private static SelectableTextBlock WhereHere(string name)
        {
            return new SelectableTextBlock { Text = name, FontWeight = Avalonia.Media.FontWeight.SemiBold, VerticalAlignment = VerticalAlignment.Center };
        }

        private static TextBlock WhereArrow()
        {
            return new TextBlock { Text = ">", VerticalAlignment = VerticalAlignment.Center };
        }

        private void OnWhereStep(object? sender, RoutedEventArgs e)
        {
            if (sender is Button b && b.Tag is int level)
                GoToLevel(level);
        }

        // A card was picked in the card picker.
        private void OnCardPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_fillingCards)
                return;
            int index = Cards.SelectedIndex;
            if (index < 0 || index >= _cardFiles.Count || _cardFiles[index] is not string file)
                return;
            Track(OpenAndReportAsync(file));
        }

        private async Task OpenAndReportAsync(string file)
        {
            try
            {
                await OpenCardAsync(file);
            }
            catch (Exception ex)
            {
                Status = "The card could not be opened: " + ex.Message;
            }
        }

        // Fetches the card's file if it is not here yet, lays the card out and shows its drawing.
        private async Task OpenCardAsync(string relative)
        {
            Status = "Opening " + relative + " ...";
            Stopwatch watch = Stopwatch.StartNew();
            string path = _root + "/sheets/" + relative;
            long size = await FetchToFileAsync(path);
            long fetched = watch.ElapsedMilliseconds;

            // let the status line paint before the layout holds the page (a browser page has one thread)
            await Dispatcher.UIThread.InvokeAsync(static () => { }, DispatcherPriority.Background);

            watch.Restart();
            SheetSession session = new(path, SymbolStyle.NorskData, _root + "/catalog");
            long laidOut = watch.ElapsedMilliseconds;

            Show(session);
            ShowDrawing();
            Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);

            Netlist n = session.Editor.Root;
            _openedFile = relative;
            _opened = relative + ": " + (size / 1024).ToString(CultureInfo.InvariantCulture) + " KB, fetched in " + Ms(fetched)
                + ", read and laid out in " + Ms(laidOut) + ", " + session.Drawing.Items.Count.ToString(CultureInfo.InvariantCulture)
                + " drawing steps, " + (n.Sources?.Count ?? 0).ToString(CultureInfo.InvariantCulture) + " original page(s), "
                + (n.Photos?.Count ?? 0).ToString(CultureInfo.InvariantCulture) + " photo(s).";
            Status = _opened;
            // last: picking an entry other than the drawing starts fetching its picture
            FillShows(n);
        }

        // Makes a sheet the one shown: listens to it, hands it to the drawing control, and fills the
        // tabs, the lists and the Details panel. The same steps as the desktop window's Show.
        private void Show(SheetSession session)
        {
            // a simulation belongs to the card it was started on
            if (_simulation != null)
                EndSimulation("Simulation ended.");
            if (_session != null)
            {
                _session.SelectionChanged -= OnSelectionChanged;
                _session.DrawingChanged -= OnDrawingChanged;
                _session.Editor.Changed -= OnCardChanged;
                _session.PageChanged -= OnPageChanged;
            }
            _session = session;
            // the scan behind the drawing belonged to the card shown before
            DropScan();
            ApplyView(session);
            if (_scanBehind.IsChecked == true)
                Track(ShowScanAsync(session, false));
            _history.Clear();
            LoadBoardType(session);
            // a card just opened shows its drawing at the top level
            _settingWholeCard = true;
            _wholeCard.IsChecked = false;
            _settingWholeCard = false;
            _up.IsEnabled = false;
            session.SelectionChanged += OnSelectionChanged;
            session.DrawingChanged += OnDrawingChanged;
            session.Editor.Changed += OnCardChanged;
            FillPlaceTypes(session);
            // the plot lists this card's signals, the bus panel starts on this card's bus
            _plot?.Reload();
            _busPanel?.Reload();
            // a panel that asks for something asks about the card before; the bus use report is
            // about all cards and stays (a click on one of its chips opens that chip's card)
            if (_busUsePanel == null)
                EndAsking();
            // the board information shown belongs to the card before
            _boardInfo.Hide();
            // and so do the block ticks: a card just opened shows its drawing, not the whole-card plane
            _blockTicks.Children.Clear();
            _blockCard.IsVisible = false;
            // a card just opened is read-only
            _settingEdit = true;
            _edit.IsChecked = false;
            _settingEdit = false;
            ShowEditButtons();
            session.PageChanged += OnPageChanged;
            _canvas.Session = session;
            FillPageTabs();
            FillLists();
            ShowDetails(session, "");
            Record(session);
        }

        // One tab per drawn page, or one "Drawing" tab for a card without pages; every tab shows the
        // same page (the drawing control), the tab picks which drawn page it draws.
        private void FillPageTabs()
        {
            if (_session == null)
                return;
            PageSet? set = _session.Pages;
            _fillingTabs = true;
            try
            {
                List<string> keep = new();
                string shown;
                // an open Settings tab stays over a change of card or page
                if (_settingsPage != null)
                    keep.Add(SettingsKey);
                if (set == null)
                {
                    keep.Add(DrawingTab);
                    PageTabs.CloseAllExcept(keep);
                    PageTabs.Open(DrawingTab, "Drawing", _drawingPage, userCanClose: false);
                    shown = DrawingTab;
                }
                else
                {
                    for (int i = 0; i < set.Pages.Count; i++)
                        keep.Add(PageTabStart + i.ToString(CultureInfo.InvariantCulture));
                    PageTabs.CloseAllExcept(keep);
                    for (int i = 0; i < set.Pages.Count; i++)
                    {
                        DrawnPage page = set.Pages[i];
                        string title = page.Title.Length > 28 ? page.Title.Substring(0, 27) + "..." : page.Title;
                        string key = PageTabStart + i.ToString(CultureInfo.InvariantCulture);
                        PageTabs.Open(key, page.Id + "  " + title, _drawingPage, userCanClose: false);
                        PageTabs.SetTitle(key, page.Id + "  " + title);
                        PageTabs.SetDetail(key, page.Title);
                    }
                    shown = PageTabStart + _session.PageIndex.ToString(CultureInfo.InvariantCulture);
                }
                if (_settingsPage == null || PageTabs.SelectedKey != SettingsKey)
                    PageTabs.Show(shown);
            }
            finally
            {
                _fillingTabs = false;
            }
        }

        // A tab was picked: draw that page, and go back to the drawing if a picture was shown.
        private void OnPageTabPicked(string? key)
        {
            // the Settings tab is no drawing
            if (_fillingTabs || _session == null || key == null || key == SettingsKey)
                return;
            // a page tab shows one drawn page: the whole-card view is left first
            _wholeCard.IsChecked = false;
            if (key.StartsWith(PageTabStart, StringComparison.Ordinal)
                && int.TryParse(key.AsSpan(PageTabStart.Length), NumberStyles.None, CultureInfo.InvariantCulture, out int index))
                _session.SetPage(index);
            _shows.SelectedIndex = 0;
        }

        // The sheet went to another drawn page (a tab, a pick in a list, Back or Forward).
        private void OnPageChanged(SheetSession session)
        {
            FillPageTabs();
            // another page is another drawing: show all of it
            _canvas.FitToWindow();
            // a page change is a step in the Back / Forward history
            Record(session);
            Status = "Page " + (session.CurrentPage?.Id ?? "") + ": " + (session.CurrentPage?.Title ?? "");
        }

        // Fills the Parts and Signals lists from the sheet, then the Found list from the search text.
        private void FillLists()
        {
            _syncingLists = true;
            _partOwners.Clear();
            _netOwners.Clear();
            List<SideRow> parts = new();
            List<SideRow> nets = new();
            Netlist n = _session!.Netlist;
            for (int i = 0; i < n.Parts.Count; i++)
            {
                SideRow row = SideRows.Part(n.Parts[i]);
                parts.Add(row);
                _partOwners.Add(row.Owner);
            }
            // the switch blocks: not chips, so they are not on the drawing; picked here
            List<SwitchBlock>? switches = _session.Editor.Root.Switches;
            for (int i = 0; switches != null && i < switches.Count; i++)
            {
                SideRow row = SideRows.Switch(switches[i]);
                parts.Add(row);
                _partOwners.Add(row.Owner);
            }
            for (int i = 0; i < n.Nets.Count; i++)
            {
                string owner = "net:" + SheetLayout.NetKey(n.Nets[i]);
                nets.Add(SideRows.Signal(_session, n.Nets[i], owner));
                _netOwners.Add(owner);
            }
            PartsList.ItemTemplate = SideList.Parts;
            NetsList.ItemTemplate = SideList.Signals;
            PartsList.ItemsSource = parts;
            NetsList.ItemsSource = nets;
            _syncingLists = false;
            FillFound();
        }

        // Fills the Found list with what the search text finds on the sheet.
        private void FillFound()
        {
            _syncingLists = true;
            _foundOwners.Clear();
            List<SideRow> shown = new();
            if (_session != null)
            {
                List<string> found = _session.Search(SearchBox.Text ?? "");
                for (int i = 0; i < found.Count; i++)
                {
                    _foundOwners.Add(found[i]);
                    shown.Add(SideRows.Found(_session, found[i]));
                }
            }
            FoundList.ItemTemplate = SideList.Found;
            FoundList.ItemsSource = shown;
            SearchClear.IsVisible = !string.IsNullOrEmpty(SearchBox.Text);
            _syncingLists = false;
        }

        // The search text changed: find again and show the Found list.
        private void OnSearchChanged(object? sender, TextChangedEventArgs e)
        {
            FillFound();
            if (!string.IsNullOrWhiteSpace(SearchBox.Text))
                ListTabs.SelectedItem = FoundTab;
        }

        // The button in the search box that empties it.
        private void OnSearchClear(object? sender, RoutedEventArgs e)
        {
            SearchBox.Text = "";
            SearchBox.Focus();
        }

        // A row of the Parts list was picked. A switch block is not on the drawing: only Details shows it.
        private void OnPartPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_syncingLists || _session == null || PartsList.SelectedIndex < 0)
                return;
            string owner = _partOwners[PartsList.SelectedIndex];
            if (owner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal))
                ShowDetails(_session, owner);
            else
                PickFromList(owner);
        }

        // A row of the Signals list was picked.
        private void OnNetPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (!_syncingLists && _session != null && NetsList.SelectedIndex >= 0)
                PickFromList(_netOwners[NetsList.SelectedIndex]);
        }

        // A row of the Found list was picked.
        private void OnFoundPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (!_syncingLists && _session != null && FoundList.SelectedIndex >= 0)
                PickFromList(_foundOwners[FoundList.SelectedIndex]);
        }

        // A signal row of the Details panel was clicked: the same as picking it in the Signals list.
        private void OnDetailsSignalClicked(string netKey) => PickFromList("net:" + netKey);

        // Picks an item by name, as a click on the drawing does (a signal is traced), and moves the
        // view to show it.
        private void PickFromList(string owner)
        {
            if (_session == null)
                return;
            _shows.SelectedIndex = 0;
            _session.PickAndTrace(owner);
            if (_session.Traced.Length > 0)
                Status = "Tracing " + _session.TracedName + ": " + _session.TracedPins().Count.ToString(CultureInfo.InvariantCulture) + " pins.";
            if (_session.AreaOf(owner, out double[] area, out DrawPoint first))
                _canvas.ShowArea(area, first);
        }

        // A pin row of the Details panel was clicked: the drawing is centred on that pin.
        private void CentreOnPin(string at)
        {
            if (_session != null && _session.Drawing.Pins.TryGetValue(at, out DrawPoint p))
                _canvas.CentreOn(p.X, p.Y);
        }

        // Something was picked on the drawing or by name: a history step, the Details panel, and the
        // lists kept in step.
        private void OnSelectionChanged(SheetSession session, string owner)
        {
            Record(session);
            ShowDetails(session, owner);
            // the picked chip keeps its frame on a board photo; a pick on the whole-card view carries its block
            _image.PickedRef = owner.StartsWith("part:", StringComparison.Ordinal) ? session.PartRefOf(owner) : "";
            // a picked signal marks its gold finger on a photo
            _image.PickedNet = owner.StartsWith("net:", StringComparison.Ordinal) ? owner : "";
            _image.InvalidateVisual();
            // Turn chip, Fix wire and Route again follow what is picked
            ShowEditButtons();
            _syncingLists = true;
            PartsList.SelectedIndex = _partOwners.IndexOf(owner);
            NetsList.SelectedIndex = _netOwners.IndexOf(owner);
            _syncingLists = false;
        }

        // The Edit button: the drawing takes changes (edit mode), or refuses every change (read-only).
        // The same switch as the desktop window's edit mode, without its dialogs and editors.
        private void OnEditToggled(object? sender, RoutedEventArgs e)
        {
            if (_settingEdit || _session == null)
                return;
            bool on = _edit.IsChecked == true;
            if (on && _simulation != null)
            {
                // the sheet stays read-only while it is simulated (Reset ends the simulation)
                _settingEdit = true;
                _edit.IsChecked = false;
                _settingEdit = false;
                Status = "The sheet is read-only while it is simulated: press Reset to end the simulation first.";
                return;
            }
            _session.SetEditMode(on);
            if (!on && _canvas.Tool != null)
                _canvas.Tool.Cancel();
            ShowEditButtons();
            // the fact editors come with edit mode and go with it
            ShowFacts(_session, _shownOwner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal) ? _shownOwner : _session.Selected);
            Status = on
                ? "Edit mode. Changes stay in this page only: Download card saves the changed card file to this computer."
                : (_session.Editor.Modified ? "Read-only again. The card has changes that are not downloaded yet." : "Read-only.");
        }

        private void OnUndo(object? sender, RoutedEventArgs e)
        {
            _canvas.Tool?.Undo();
            OnToolMessage(_canvas.Tool?.Message ?? "");
            // a change made on a board photo is taken back there too
            RefreshPhoto(false);
        }

        private void OnRedo(object? sender, RoutedEventArgs e)
        {
            _canvas.Tool?.Redo();
            OnToolMessage(_canvas.Tool?.Message ?? "");
            RefreshPhoto(false);
        }

        // Download card: the card is saved to its in-memory file by the same code as the desktop
        // program's Save (checked by reading it back), and that file's text goes to the browser as
        // a download under the card's own file name.
        private void OnDownload(object? sender, RoutedEventArgs e)
        {
            if (_session == null || _session.SheetPath == null)
                return;
            Track(DownloadAsync(_session));
        }

        private async Task DownloadAsync(SheetSession session)
        {
            _download.IsEnabled = false;
            try
            {
                // Save checks that every picture the card links to is where the card says, as it
                // does on a disk. The page fetches a picture only when it is shown, so the ones not
                // shown yet are fetched first; Save then runs unchanged.
                await FetchLinkedFilesAsync(session);
                if (session != _session)
                    return;
                session.Editor.Save(session.SheetPath!);
                string text = File.ReadAllText(session.SheetPath!);
                string name = Path.GetFileName(session.SheetPath!);
                _data.Download(name, text);
                Status = name + " handed to the browser as a download (" + (text.Length / 1024).ToString(CultureInfo.InvariantCulture)
                    + " KB, file revision " + (session.Editor.Root.File?.Revision ?? 0).ToString(CultureInfo.InvariantCulture)
                    + "). Put it over the same file in the repository's sheets folder to keep the changes.";
            }
            catch (Exception ex) when (ex is SheetEditException || ex is NetlistException || ex is IOException || ex is HttpRequestException)
            {
                Status = "The card could not be saved for download: " + ex.Message;
            }
            finally
            {
                // the button was greyed while the pictures were fetched; back to what the card's state says
                ShowEditButtons();
            }
        }

        // Fetches every original page and photo the card links to that is not in the page's memory yet.
        private async Task FetchLinkedFilesAsync(SheetSession session)
        {
            Netlist n = session.Editor.Root;
            List<string> files = new();
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
                files.Add(n.Sources[i].File);
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
                files.Add(n.Photos[i].File);
            for (int i = 0; i < files.Count; i++)
            {
                string? path = session.Editor.Files.PathOf(files[i]);
                if (path == null)
                    continue;
                path = path.Replace('\\', '/');
                if (File.Exists(path))
                    continue;
                Status = "Fetching the card's pictures before saving: " + (i + 1).ToString(CultureInfo.InvariantCulture) + " of "
                    + files.Count.ToString(CultureInfo.InvariantCulture) + " ...";
                await FetchToFileAsync(path, session);
            }
        }

        // The card was changed, or a change was undone: the buttons follow.
        private void OnCardChanged(SheetEditor editor)
        {
            ShowEditButtons();
        }

        // The buttons stay in the tool row and are greyed out when they do not apply, as in the desktop
        // window. Undo and Redo work in edit mode when there is something to undo or redo; Download card
        // works in edit mode, and after it for as long as the card has changes that were not downloaded.
        private void ShowEditButtons()
        {
            // the note over an empty drawing follows the same changes (another view, edit mode, a part placed)
            ShowEmptyNote();
            ShowWhere();
            bool drawing = _canvas.IsVisible;
            bool on = _session != null && _session.EditMode;
            bool changed = _session != null && _session.Editor.Modified;
            // a board photo takes changes too (its corners, the row lines, the fingers, a chip box),
            // so edit mode, Undo, Redo and the download are there with the drawing or a photo in view
            bool photo = _image.IsVisible && _shownPhoto != null;
            // and so does an original page of the card: the boxes stored on it are checked there
            bool page = _image.IsVisible && _shownSource > 0;
            _edit.IsEnabled = drawing || photo || page;
            _undo.IsEnabled = (drawing || photo || page) && on && _session!.Editor.CanUndo;
            _redo.IsEnabled = (drawing || photo || page) && on && _session!.Editor.CanRedo;
            _download.IsEnabled = (drawing || photo || page) && (on || changed);
            _delete.IsEnabled = drawing && on;
            // the same rules as the desktop window's Edit menu
            bool editing = drawing && on;
            bool plane = _session != null && _session.WholeCard;
            bool netPicked = editing && _session!.Selected.StartsWith("net:", StringComparison.Ordinal);
            _fixWire.IsEnabled = netPicked;
            _freeWire.IsEnabled = netPicked;
            _drawWire.IsEnabled = editing && !plane;
            _turn.IsEnabled = editing && !plane && _session!.Selected.StartsWith("part:", StringComparison.Ordinal);
            _passive.IsEnabled = editing;
            _newBus.IsEnabled = editing;
            _makeBlock.IsEnabled = editing;
            _boardFacts.IsEnabled = editing;
            _pages.IsEnabled = editing;
            // the row lines shown are a suggestion until stored: with the grid on a component-side photo, in edit mode
            // the chip check takes changes: in edit mode, on a photo of the component side
            _checkChips.IsEnabled = photo && on && _shownPhoto!.Side == BoardSide.Component;
            if (!_checkChips.IsEnabled && _photoCheckPanel != null)
                _checkChips.IsChecked = false;
            // the box check takes changes: in edit mode, on an original page of the card
            _checkBoxes.IsEnabled = on && _image.IsVisible && _shownSource > 0;
            if (!_checkBoxes.IsEnabled && _pageCheckPanel != null)
                _checkBoxes.IsChecked = false;
            _acceptRows.IsEnabled = photo && on && _grid.IsChecked == true && _shownPhoto!.Side == BoardSide.Component && !_photoEdit.RowsStored;
            bool card = _session != null && drawing;
            _scanBehind.IsEnabled = card;
            // only a card with a pages list has pages to split (the desktop window's rule)
            bool paged = card && CardPages.HasPages(_session!.Editor.Root);
            _settingView = true;
            _splitPages.IsEnabled = paged;
            _splitPages.IsChecked = paged && _session!.Editor.Root.PageLayout == PageLayoutMode.Split;
            _settingView = false;
            _export.IsEnabled = card;
            _layouts.IsEnabled = card;
            _overview.IsEnabled = card;
            _modern.IsEnabled = card;
            _pinNumbers.IsEnabled = card;
            _positions.IsEnabled = card;
            _portArrows.IsEnabled = card;
            _supplyPorts.IsEnabled = card;
            _showBuses.IsEnabled = card;
            // a panel that asks for a change goes when changes are not taken any more; the layouts
            // panel stays while the drawing is in view, since a layout is drawing only
            if (!editing && _photoCheckPanel == null && _pageCheckPanel == null && ((_layoutsPanel == null && _overviewPanel == null && _busUsePanel == null) || !card))
                EndAsking();
            // the bus panel follows what is picked and the bus's signals as they are now (the
            // desktop window brings it up to date at the same moments)
            _busMembers.Show(_session);
            // the simulation buttons follow the same things: a card, and the drawing in view
            ShowSimButtons();
            _placeType.IsEnabled = drawing && on && _session!.Editor.Catalog != null;
            // leaving edit mode puts the place tool away
            if (!on && _placeType.SelectedIndex > 0)
                _placeType.SelectedIndex = 0;
        }

        // The chip types of the catalogue, with "(none)" first (as the desktop window's chip box).
        private void FillPlaceTypes(SheetSession session)
        {
            List<string> types = new() { "(none)" };
            if (session.Editor.Catalog != null)
                types.AddRange(session.Editor.Catalog.Types());
            _placeType.ItemsSource = types;
            _placeType.SelectedIndex = 0;
        }

        // A chip type was picked: the next click on empty paper places one. "(none)" ends placing.
        private void OnPlaceTypePicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_canvas.Tool == null)
                return;
            _canvas.Tool.PlaceType = _placeType.SelectedIndex > 0 ? _placeType.SelectedItem as string : null;
            if (_canvas.Tool.PlaceType != null)
                Status = "Click on the sheet to place a " + _canvas.Tool.PlaceType + ".";
        }

        // The Delete button: what is picked is removed (the edit tool says what, or why not).
        private void OnDelete(object? sender, RoutedEventArgs e)
        {
            _canvas.Tool?.DeleteSelected();
            OnToolMessage(_canvas.Tool?.Message ?? "");
        }

        /// <summary>
        /// Turns the picked chip round by hand (true), never turns it (false), or lets the layout
        /// decide (null). The Turn chip button's three choices; the work is the desktop program's
        /// own (<see cref="EditActions.TurnPickedChip"/>).
        /// </summary>
        /// <param name="turned">
        /// True, false or null as above.
        /// </param>
        internal void TurnPickedChip(bool? turned)
        {
            if (_session == null)
                return;
            string said = EditActions.TurnPickedChip(_session, turned);
            if (said.Length == 0)
                return;
            Status = said;
            ShowEditButtons();
        }

        // Fills the two fact editors for what is picked, or hides them: the signal's for a signal
        // or anything of one, the part's for a part; both only in edit mode. The same rule as the
        // desktop window's.
        private void ShowFacts(SheetSession session, string owner)
        {
            string key = session.Editor.ReadOnly || owner.Length == 0 ? "" : session.SignalAt(owner);
            Net? n = key.Length == 0 ? null : session.Editor.FindNetByKey(key);
            _facts.ShowSignal(session, n, key);
            _facts.ShowPart(session, owner);
            _signalText.Show(session, n, key);
            _switches.Show(session, owner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal)
                ? session.Editor.FindSwitch(owner.Substring(SideRows.SwitchOwner.Length)) : null);
        }

        /// <summary>
        /// Saves the switch fields into the switch block shown in Details (the Save switch button).
        /// </summary>
        internal void SaveSwitch()
        {
            // the save draws the sheet again, and Details then follows the drawing's pick, which a
            // switch block is not: the block is kept here and shown again, as it is now
            string owner = _shownOwner;
            if (!owner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal) || !_switches.Save(_session))
                return;
            ShowEditButtons();
            ShowDetails(_session!, owner);
        }

        private void OnSwitchSave(object? sender, RoutedEventArgs e) => SaveSwitch();

        // the editor makes its save button anew for each switch block it shows
        private void OnSwitchButtonMade(string which, Button button) => button.Click += OnSwitchSave;

        /// <summary>
        /// Saves the signal text fields into the picked signal (the Save signal text button).
        /// </summary>
        internal void SaveSignalText()
        {
            _signalText.Save(_session);
            ShowEditButtons();
        }

        private void OnSaveSignalText(object? sender, RoutedEventArgs e) => SaveSignalText();

        // a change tried on a picked bus (taken or refused) brings the buttons and the list up to date
        private void AfterBus(bool busPicked)
        {
            if (busPicked)
                ShowEditButtons();
        }

        private void OnBusAdd(object? sender, RoutedEventArgs e) => AfterBus(_busMembers.AddTyped(_session));

        private void OnBusRemove(object? sender, RoutedEventArgs e) => AfterBus(_busMembers.RemovePicked(_session));

        private void OnBusDelete(object? sender, RoutedEventArgs e) => AfterBus(_busMembers.DeleteBus(_session));

        private void OnBusRedraw(object? sender, RoutedEventArgs e) => AfterBus(_busMembers.RedrawPath(_session, _canvas.Tool));

        /// <summary>
        /// Saves the signal fields into the picked signal (the Save signal button).
        /// </summary>
        /// <returns>
        /// True when every change was taken; false when one was refused (the status line says why).
        /// </returns>
        internal bool SaveSignalFacts() => AfterFactsSave(_facts.SaveSignal(_session));

        /// <summary>
        /// Saves the part's confidence and note into the picked part (the Save part button).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status line says why).
        /// </returns>
        internal bool SavePartFacts() => AfterFactsSave(_facts.SavePart(_session));

        /// <summary>
        /// Saves the pin's confidence and note into the pin picked in the fields (the Save pin button).
        /// </summary>
        /// <returns>
        /// True when taken; false when refused (the status line says why).
        /// </returns>
        internal bool SavePinFacts() => AfterFactsSave(_facts.SavePin(_session));

        // a save that got as far as the card (taken or refused) brings the buttons up to date
        private bool AfterFactsSave(bool taken)
        {
            if (_facts.Tried)
                ShowEditButtons();
            return taken;
        }

        private void OnFactsSaid(string text) => Status = text;

        // each time the editor is filled it makes its save button anew
        private void OnFactsButtonMade(string which, Button button)
        {
            if (which == FactsEditor.SignalButton)
                button.Click += OnSaveSignal;
            else if (which == FactsEditor.PartButton)
                button.Click += OnSavePart;
            else if (which == FactsEditor.PinButton)
                button.Click += OnSavePin;
        }

        private void OnSaveSignal(object? sender, RoutedEventArgs e) => SaveSignalFacts();

        private void OnSavePart(object? sender, RoutedEventArgs e) => SavePartFacts();

        private void OnSavePin(object? sender, RoutedEventArgs e) => SavePinFacts();

        private void OnTurnRound(object? sender, RoutedEventArgs e) => TurnPickedChip(true);

        private void OnTurnNever(object? sender, RoutedEventArgs e) => TurnPickedChip(false);

        private void OnTurnAuto(object? sender, RoutedEventArgs e) => TurnPickedChip(null);

        private void OnFixWire(object? sender, RoutedEventArgs e) => WireOfPicked(true);

        private void OnFreeWire(object? sender, RoutedEventArgs e) => WireOfPicked(false);

        // Fix wire and Route again; the work is the desktop program's own (EditActions)
        private void WireOfPicked(bool fix)
        {
            if (_session == null)
                return;
            string said = EditActions.WireOfPickedSignal(_session, fix);
            if (said.Length == 0)
                return;
            Status = said;
            ShowEditButtons();
        }

        // starts drawing a wire path by hand on the drawing; the status line follows the tool
        private void OnDrawWire(object? sender, RoutedEventArgs e)
        {
            if (_canvas.Tool == null)
                return;
            _canvas.Tool.StartHandWire();
            Status = _canvas.Tool.Message;
            _canvas.Focus();
        }

        private void OnAddPassive(object? sender, RoutedEventArgs e) => OpenAddPassive();

        private void OnNewBus(object? sender, RoutedEventArgs e) => OpenNewBus();

        private void OnMakeBlock(object? sender, RoutedEventArgs e) => OpenMakeBlock();

        /// <summary>
        /// Shows the panel that asks for a passive part under the drawing.
        /// </summary>
        /// <returns>
        /// The panel, already shown, or null outside edit mode.
        /// </returns>
        internal AddPassivePanel? OpenAddPassive()
        {
            if (_session == null || _session.Editor.ReadOnly)
            {
                Status = "Switch on edit mode to add a passive part.";
                return null;
            }
            AddPassivePanel panel = new(_session);
            panel.WireButtons();
            panel.Closed += OnPassiveClosed;
            Ask("Add passive part", panel);
            _passivePanel = panel;
            return panel;
        }

        private void OnPassiveClosed()
        {
            string? added = _passivePanel?.Added;
            EndAsking();
            if (added != null)
                Status = "Added " + added + ".";
            ShowEditButtons();
        }

        /// <summary>
        /// Shows the panel that asks for a new bus under the drawing; when the bus is made, the
        /// drawing starts taking the clicks of its path.
        /// </summary>
        /// <returns>
        /// The panel, already shown, or null outside edit mode.
        /// </returns>
        internal NewBusPanel? OpenNewBus()
        {
            if (_session == null || _session.Editor.ReadOnly)
            {
                Status = "Switch on edit mode to make a bus.";
                return null;
            }
            NewBusPanel panel = new(_session);
            panel.WireButtons();
            panel.Closed += OnNewBusClosed;
            Ask("New bus", panel);
            _newBusPanel = panel;
            return panel;
        }

        private void OnNewBusClosed()
        {
            string? created = _newBusPanel?.Created;
            EndAsking();
            if (created != null && _canvas.Tool != null)
            {
                _canvas.Tool.StartBusPath(created);
                OnToolMessage(_canvas.Tool.Message);
            }
            ShowEditButtons();
        }

        /// <summary>
        /// Shows the panel that asks for a block made from the picked parts under the drawing.
        /// </summary>
        /// <returns>
        /// The panel, already shown, or null outside edit mode or with nothing picked.
        /// </returns>
        internal MakeBlockPanel? OpenMakeBlock()
        {
            if (_session == null || _session.Editor.ReadOnly)
            {
                Status = "Switch on edit mode to make a block.";
                return null;
            }
            List<string> members = _session.PickedMembers();
            if (members.Count == 0)
            {
                Status = "Pick the parts first: Ctrl-click them, or drag a box round them.";
                return null;
            }
            MakeBlockPanel panel = new(_session, members);
            panel.WireButtons();
            panel.Closed += OnMakeBlockClosed;
            Ask("Make block", panel);
            _makeBlockPanel = panel;
            return panel;
        }

        private void OnMakeBlockClosed()
        {
            string? created = _makeBlockPanel?.Created;
            EndAsking();
            if (created != null)
                Status = "Made instance " + created + ". Double-click it to open it.";
            ShowEditButtons();
        }

        // Puts a panel that asks for something under the drawing, with its name over it (in the
        // desktop program the name is the dialog's title). It takes the place of the signal plot,
        // the bus panel or another such panel.
        private void Ask(string title, Control panel)
        {
            EndAsking();
            DockPanel all = new();
            TextBlock name = new() { Text = title, FontSize = 15, Margin = new Thickness(10, 8, 10, 0) };
            DockPanel.SetDock(name, Dock.Top);
            all.Children.Add(name);
            all.Children.Add(panel);
            _asking = all;
            _simPlot.IsChecked = false;
            _simBus.IsChecked = false;
            _simArea.Child = all;
            ShowSimArea();
        }

        // Takes the panel that asks for something away (nothing happens when there is none).
        private void EndAsking()
        {
            if (_asking == null)
                return;
            if (ReferenceEquals(_simArea.Child, _asking))
                _simArea.Child = null;
            _asking = null;
            _passivePanel = null;
            _newBusPanel = null;
            _makeBlockPanel = null;
            _boardPanel?.Release();
            _boardPanel = null;
            _layoutsPanel = null;
            _overviewPanel = null;
            _busUsePanel?.Release();
            _busUsePanel = null;
            bool checking = _pageCheckPanel != null || _photoCheckPanel != null;
            if (_pageCheckPanel != null)
            {
                _pageCheckPanel = null;
                _checkBoxes.IsChecked = false;
                _pageCheck.Picked = 0;
                _pageCheck.SetFix(false);
                _pageCheck.AddKind = "";
                // the boxes go from the page
                _image.Finds = null;
                _image.InvalidateVisual();
            }
            if (_photoCheckPanel != null)
            {
                _photoCheckPanel = null;
                _checkChips.IsChecked = false;
                _photoCheck.Picked = -1;
                _photoCheck.FixArmed = false;
                _photoCheck.AddArmed = false;
                // the picked mark goes from the photo
                RefreshPhoto(false);
            }
            if (checking)
            {
                // the marks of a check are drawn only while it is open, or with the Chips switch
                ShowMarksOrNot();
                _image.InvalidateVisual();
            }
            ShowSimArea();
        }

        // The Whole card button: every block of the card on one plane, or back to the card's drawing.
        private void OnWholeCardToggled(object? sender, RoutedEventArgs e)
        {
            bool on = _wholeCard.IsChecked == true;
            if (_settingWholeCard || _session == null || on == _session.WholeCard)
                return;
            // the plane is a drawing: a picture shown gives way to it
            _shows.SelectedIndex = 0;
            // the blocks folded at the last look at this card are folded again
            if (on)
                _session.SetHiddenBlocks(SavedHiddenBlocks(_session));
            _session.SetWholeCard(on);
            Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);
            Status = on
                ? "Whole card: " + _session.CardBlocks().Count.ToString(CultureInfo.InvariantCulture) + " block(s) with chips on one plane."
                : "The card's drawing.";
        }

        // Builds the box that holds the block ticks, in the look of the Details panel's sections.
        private Border BuildBlockCard()
        {
            TextBlock head = new() { Text = "Blocks on the plane", Margin = new Thickness(10, 6, 10, 0) };
            head.Classes.Add("detail-title");
            Button all = new() { Content = "Show all" };
            Button none = new() { Content = "Fold all" };
            all.Click += OnBlocksShowAll;
            none.Click += OnBlocksFoldAll;
            ToolTip.SetTip(all, "Draw every block in full");
            ToolTip.SetTip(none, "Fold every block into a small box");
            StackPanel buttons = new() { Orientation = Orientation.Horizontal, Spacing = 6, Margin = new Thickness(0, 6, 0, 0) };
            buttons.Children.Add(all);
            buttons.Children.Add(none);
            StackPanel body = new();
            body.Classes.Add("detail-body");
            body.Children.Add(_blockTicks);
            body.Children.Add(buttons);
            StackPanel inner = new();
            inner.Children.Add(head);
            inner.Children.Add(body);
            _blockCard.Child = inner;
            _blockCard.Classes.Add("detail-card");
            return _blockCard;
        }

        // One tick per block of the card, shown on the whole-card view only. Filled again whenever the
        // plane is drawn again, so a block folded by its corner switch on the plane loses its tick too.
        private void FillBlockTicks(SheetSession session)
        {
            _blockTicks.Children.Clear();
            _blockCard.IsVisible = session.WholeCard;
            if (!session.WholeCard)
                return;
            // a tick or a corner switch on the drawing changed what is folded: remembered
            SaveHiddenBlocks(session);
            _fillingBlocks = true;
            List<string> blocks = session.CardBlocks();
            for (int i = 0; i < blocks.Count; i++)
            {
                // the name goes in as a text block: a plain string would lose its underscores, which a
                // tick box reads as keyboard-shortcut marks (DIFF_SCSI was shown as DIFFSCSI)
                CheckBox c = new() { Content = new TextBlock { Text = blocks[i] }, Tag = blocks[i], IsChecked = !session.HiddenBlocks.Contains(blocks[i]) };
                c.IsCheckedChanged += OnBlockTicked;
                _blockTicks.Children.Add(c);
            }
            _fillingBlocks = false;
        }

        private void OnBlockTicked(object? sender, RoutedEventArgs e)
        {
            if (_fillingBlocks || _session == null || sender is not CheckBox c || c.Tag is not string block)
                return;
            bool shown = c.IsChecked == true;
            // the plane is drawn again, which fills this list again: after this handler has returned
            SheetSession session = _session;
            Dispatcher.UIThread.Post(() => session.SetBlockShown(block, shown));
            Status = shown ? "Block " + block + " is drawn in full." : "Block " + block + " is folded into a small box.";
        }

        // The name a card's folded blocks are remembered under: its file under the data folder.
        private string? CardKey(SheetSession session)
            => session.SheetPath == null ? null : Path.GetRelativePath(_root, session.SheetPath).Replace('\\', '/').ToLowerInvariant();

        // The blocks folded when this card's whole-card view was last used; none for a first look.
        private List<string> SavedHiddenBlocks(SheetSession session)
        {
            string? key = CardKey(session);
            if (key != null && UiSettings.Instance.HiddenBlocks.TryGetValue(key, out List<string>? saved))
                return saved;
            return new List<string>();
        }

        // Remembers the card's folded blocks in the settings, as the desktop program does; nothing
        // is written when they are as remembered.
        private void SaveHiddenBlocks(SheetSession session)
        {
            string? key = CardKey(session);
            if (key == null)
                return;
            // a set has no index to walk, so foreach is used here
            List<string> hidden = new();
            foreach (string b in session.HiddenBlocks)
                hidden.Add(b);
            hidden.Sort(StringComparer.Ordinal);
            List<string> before = SavedHiddenBlocks(session);
            bool same = before.Count == hidden.Count;
            for (int i = 0; same && i < hidden.Count; i++)
                same = string.Equals(before[i], hidden[i], StringComparison.Ordinal);
            if (same)
                return;
            UiSettings.Instance.HiddenBlocks[key] = hidden;
            SaveSettings();
        }

        private void OnBlocksShowAll(object? sender, RoutedEventArgs e)
        {
            _session?.SetHiddenBlocks(Array.Empty<string>());
        }

        private void OnBlocksFoldAll(object? sender, RoutedEventArgs e)
        {
            if (_session != null)
                _session.SetHiddenBlocks(_session.CardBlocks());
        }

        // A block's box was double clicked on the drawing: its inside is shown.
        /// <summary>
        /// Opens the right-click menu for a point on the drawing: Make block when parts are
        /// picked, Open and Dissolve on a block, the edge and place of a port on a port pin, Up
        /// one level inside a block. The desktop program's own menu.
        /// </summary>
        /// <param name="owner">
        /// What was under the pointer.
        /// </param>
        /// <returns>
        /// The menu, or null when it would be empty.
        /// </returns>
        internal ContextMenu? ShowDrawingMenu(string owner)
        {
            if (_session == null)
                return null;
            ContextMenu? menu = DrawingMenu.Build(_session, owner, this);
            if (menu == null)
                return null;
            menu.Open(_canvas);
            return menu;
        }

        private void OnMenuRequested(string owner) => ShowDrawingMenu(owner);

        private static MenuItem ExportItem(string text, EventHandler<RoutedEventArgs> click)
        {
            MenuItem item = new() { Header = text };
            item.Click += click;
            return item;
        }

        private void OnExportSvg(object? sender, RoutedEventArgs e) => Export(CardExportKind.Svg);

        private void OnExportKiCad(object? sender, RoutedEventArgs e) => Export(CardExportKind.KiCad);

        private void OnExportLogisim(object? sender, RoutedEventArgs e) => Export(CardExportKind.Logisim);

        private void OnExportVerilog(object? sender, RoutedEventArgs e) => Export(CardExportKind.Verilog);

        private void OnExportVerilogFpga(object? sender, RoutedEventArgs e) => Export(CardExportKind.VerilogFpga);

        private void OnExportPng(object? sender, RoutedEventArgs e) => ExportPng();

        /// <summary>
        /// Makes one of the desktop program's exports of the card shown and hands each of its
        /// files to the browser as a download (KiCad gives two: the netlist and the schematic).
        /// </summary>
        /// <param name="kind">
        /// The export.
        /// </param>
        internal void Export(CardExportKind kind)
        {
            if (_session == null)
                return;
            string name = CardExports.SuggestedName(_session, kind);
            List<CardExportFile> files = CardExports.Make(_session, kind, Path.GetFileNameWithoutExtension(name), out string summary);
            if (files.Count == 0)
            {
                // refused: the summary is the whole line, with the reasons
                Status = summary;
                return;
            }
            string handed = name;
            _data.Download(name, files[0].Text);
            for (int i = 1; i < files.Count; i++)
            {
                string beside = Path.ChangeExtension(name, files[i].Extension);
                _data.Download(beside, files[i].Text);
                handed += " and " + beside;
            }
            Status = handed + " handed to the browser as " + (files.Count == 1 ? "a download" : "downloads") + summary + ".";
        }

        /// <summary>
        /// Gets the drawing, for tests that look at what is drawn behind it.
        /// </summary>
        internal SchematicCanvas Drawing => _canvas;

        /// <summary>
        /// Hands the drawing shown to the browser as a PNG picture, drawn at twice its size as the
        /// desktop program's Export PNG does.
        /// </summary>
        internal void ExportPng()
        {
            if (_session == null)
                return;
            string name = _session.Netlist.Sheet.Id + ".png";
            // the drawing's own export writes a file; the page has only its in-memory files
            string path = Path.Combine(Path.GetTempPath(), "export-" + name);
            try
            {
                _canvas.ExportPng(path, 2);
                byte[] bytes = File.ReadAllBytes(path);
                _data.Download(name, bytes);
                Status = name + " handed to the browser as a download (" + (bytes.Length / 1024).ToString(CultureInfo.InvariantCulture) + " KB).";
            }
            catch (Exception ex) when (ex is IOException || ex is UnauthorizedAccessException)
            {
                Status = "Could not export " + name + ": " + ex.Message;
            }
            finally
            {
                if (File.Exists(path))
                    File.Delete(path);
            }
        }

        // A View switch was clicked. The rule is the desktop program's: a value the card has of its
        // own is turned over in the card (a change to download); else the value for every card of
        // this visit is. Symbols and supply ports have no value in a card.
        private void OnViewSwitch(object? sender, RoutedEventArgs e)
        {
            if (_settingView || _session == null)
                return;
            try
            {
                if (ReferenceEquals(sender, _modern))
                    _viewDefaults.Symbols = _modern.IsChecked == true ? SymbolStyle.Modern : SymbolStyle.NorskData;
                else if (ReferenceEquals(sender, _supplyPorts))
                    _showSupply = _supplyPorts.IsChecked == true;
                else
                {
                    DisplayOption option = ReferenceEquals(sender, _pinNumbers) ? DisplayOption.PinNumbers
                        : ReferenceEquals(sender, _positions) ? DisplayOption.BoardPositions
                        : ReferenceEquals(sender, _portArrows) ? DisplayOption.PortArrows : DisplayOption.Buses;
                    if (_session.ToggleSheetValue(option))
                    {
                        ShowEditButtons();
                        Status = "Changed this card's own setting (Download card keeps it).";
                    }
                    else if (option == DisplayOption.PinNumbers)
                        _viewDefaults.PinNumbers = !_viewDefaults.PinNumbers;
                    else if (option == DisplayOption.BoardPositions)
                        _viewDefaults.BoardPositions = !_viewDefaults.BoardPositions;
                    else if (option == DisplayOption.PortArrows)
                        _viewDefaults.PortArrows = !_viewDefaults.PortArrows;
                    else
                        _viewDefaults.Buses = !_viewDefaults.Buses;
                }
            }
            catch (SheetEditException ex)
            {
                Status = ex.Message;
            }
            // a value for every card is a setting: kept for the next visit, as the desktop program
            // saves a View switch
            UiSettings u = UiSettings.Instance;
            if (u.NdSymbols != (_viewDefaults.Symbols == SymbolStyle.NorskData) || u.PinNumbers != _viewDefaults.PinNumbers
                || u.BoardPositions != _viewDefaults.BoardPositions || u.PortArrows != _viewDefaults.PortArrows
                || u.ShowBuses != _viewDefaults.Buses || u.ShowSupplyPorts != _showSupply)
            {
                u.NdSymbols = _viewDefaults.Symbols == SymbolStyle.NorskData;
                u.PinNumbers = _viewDefaults.PinNumbers;
                u.BoardPositions = _viewDefaults.BoardPositions;
                u.PortArrows = _viewDefaults.PortArrows;
                u.ShowBuses = _viewDefaults.Buses;
                u.ShowSupplyPorts = _showSupply;
                SaveSettings();
            }
            ApplyView(_session);
        }

        // Saves the settings and hands them to the browser to keep; a problem goes on the status line.
        private void SaveSettings()
        {
            string? problem = UiSettings.Instance.Save() ?? PageSettings.Keep(_data);
            if (problem != null)
                Status = problem;
        }

        /// <summary>
        /// Opens Settings as a tab of the page strip, as the desktop program does: Appearance
        /// first (the theme, which applies at once), then Display (the desktop program's own
        /// page: how every card is drawn, what this card draws its own way, the fixed numbers;
        /// kept by Save), About last.
        /// </summary>
        /// <returns>
        /// The Display section's page; the one already open when the tab is open.
        /// </returns>
        internal SettingsPage OpenSettings()
        {
            if (_settingsPage != null)
            {
                PageTabs.Show(SettingsKey);
                return _settingsPage;
            }
            SettingsPage page = new(_session);
            page.Applied += OnSettingsApplied;
            page.CloseRequested += CloseSettings;
            RetroFrame.Avalonia.Controls.SettingsTab tab = new()
            {
                About = "RetroSchematic - Norsk Data card schematics, read from the drawings\n\n"
                    + "The web page: the desktop program's drawing, lists and tools in a browser.\n\n"
                    + "Copyright (c) 1985-2026 Ronny Hansen\nRetroCore Labs - https://github.com/RetroCoreLabs",
                SaveCommand = new PageCommand(SaveAndCloseSettings),
                CancelCommand = new PageCommand(CloseSettings),
            };
            tab.Sections.Add(new RetroFrame.Avalonia.Controls.SettingsSection { Title = "Display", Content = page });
            _settingsPage = page;
            _settingsTab = tab;
            PageTabs.Open(SettingsKey, "Settings", tab);
            return page;
        }

        /// <summary>
        /// Gets a value indicating whether the Settings tab is open.
        /// </summary>
        internal bool SettingsOpen => _settingsPage != null;

        /// <summary>
        /// Gets the Settings tab's content with its Save and Cancel, or null while it is closed.
        /// </summary>
        internal RetroFrame.Avalonia.Controls.SettingsTab? SettingsTab => _settingsTab;

        private void OnSettings(object? sender, RoutedEventArgs e) => OpenSettings();

        // The Settings tab's Save button.
        private void SaveAndCloseSettings()
        {
            _settingsPage?.ApplyChoices();
            CloseSettings();
        }

        // Closes the Settings tab, if it is open.
        private void CloseSettings()
        {
            if (_settingsPage == null)
                return;
            _settingsPage = null;
            _settingsTab = null;
            PageTabs.Close(SettingsKey);
        }

        // The Settings tab was closed with its own close button.
        private void OnPageTabClosed(string key)
        {
            if (key == SettingsKey)
            {
                _settingsPage = null;
                _settingsTab = null;
            }
        }

        // The settings were saved: the card in view is drawn by them, and the browser keeps them.
        private void OnSettingsApplied()
        {
            SettingsPage? page = _settingsPage;
            _viewDefaults = UiSettings.Instance.ToDefaults();
            _showSupply = UiSettings.Instance.ShowSupplyPorts;
            if (_session != null)
                ApplyView(_session);
            ShowEditButtons();
            string? problem = page?.SaveProblem ?? PageSettings.Keep(_data);
            if (problem != null)
                Status = problem;
        }

        // Gives a card the View switches as they stand and makes the buttons show what applies to
        // it (the card's own values win), as the desktop window's ApplyDisplay does.
        private void ApplyView(SheetSession session)
        {
            session.SetDefaults(_viewDefaults);
            session.SetShowSupplyPorts(_showSupply);
            DisplaySettings d = session.Display;
            _settingView = true;
            _modern.IsChecked = d.Symbols == SymbolStyle.Modern;
            _pinNumbers.IsChecked = d.PinNumbers;
            _positions.IsChecked = d.BoardPositions;
            _portArrows.IsChecked = d.PortArrows;
            _supplyPorts.IsChecked = _showSupply;
            _showBuses.IsChecked = d.Buses;
            _settingView = false;
            _canvas.TracePulse = d.TracePulse;
            // a card with a theme of its own shows in it; the saved choice is not changed, and the
            // next card without one goes back to the theme that was in use
            string? own = session.SheetDisplay?.Theme;
            if (!string.IsNullOrEmpty(own))
            {
                if (!string.Equals(ThemeManager.Instance.ActiveThemeId, own, StringComparison.OrdinalIgnoreCase))
                {
                    _themeBefore ??= ThemeManager.Instance.ActiveThemeId;
                    ThemeManager.Instance.Apply(own, persist: false);
                }
            }
            else if (_themeBefore != null)
            {
                ThemeManager.Instance.Apply(_themeBefore, persist: false);
                _themeBefore = null;
            }
            _canvas.InvalidateVisual();
        }

        /// <summary>
        /// Opens the board panel under the drawing (the Board facts button): the board's facts
        /// and connectors to change, and the original pages and photos to take off the card.
        /// </summary>
        /// <returns>
        /// The panel, or null when no card is shown or changes are not taken.
        /// </returns>
        internal BoardPanel? OpenBoardFacts()
        {
            if (_session == null || _session.Editor.ReadOnly)
                return null;
            BoardPanel panel = new(_session, this);
            panel.Said += OnBoardSaid;
            Button close = new() { Content = "Close", HorizontalAlignment = HorizontalAlignment.Right, Margin = new Thickness(10, 4, 10, 0) };
            close.Click += OnBoardClose;
            DockPanel all = new();
            DockPanel.SetDock(close, Dock.Top);
            all.Children.Add(close);
            all.Children.Add(panel);
            Ask("Board - " + _session.Editor.Root.Sheet.Id, all);
            _boardPanel = panel;
            return panel;
        }

        private void OnBoardFacts(object? sender, RoutedEventArgs e) => OpenBoardFacts();

        private void OnLayouts(object? sender, RoutedEventArgs e) => OpenLayouts();

        private void OnOverview(object? sender, RoutedEventArgs e) => OpenOverview();

        private void OnPages(object? sender, RoutedEventArgs e) => OpenPages();

        private void OnBusUse(object? sender, RoutedEventArgs e) => Track(OpenBusUseAsync());

        /// <summary>
        /// Opens the bus use report under the drawing (the Bus use button). The report reads
        /// every card, so the cards not fetched yet are fetched first; the status line counts them.
        /// </summary>
        /// <returns>
        /// The panel, or null when the card list is not here yet.
        /// </returns>
        internal async Task<BusUsePanel?> OpenBusUseAsync()
        {
            if (_allCards.Count == 0)
            {
                Status = "The list of cards is not here yet.";
                return null;
            }
            _busUse.IsEnabled = false;
            int failed = 0;
            string firstProblem = "";
            try
            {
                // every card of the list, not only the ones the search box leaves in the picker
                for (int i = 0; i < _allCards.Count; i++)
                {
                    string file = _allCards[i].File;
                    string path = _root + "/sheets/" + file;
                    if (File.Exists(path))
                        continue;
                    Status = "Bus use: fetching the cards, " + (i + 1).ToString(CultureInfo.InvariantCulture) + " of "
                        + _allCards.Count.ToString(CultureInfo.InvariantCulture) + " ...";
                    try
                    {
                        await FetchToFileAsync(path);
                    }
                    catch (Exception ex) when (ex is HttpRequestException || ex is IOException)
                    {
                        // the report is made of the cards that came; the status line says which did not
                        failed++;
                        if (firstProblem.Length == 0)
                            firstProblem = file + ": " + ex.Message;
                    }
                }
            }
            finally
            {
                _busUse.IsEnabled = true;
            }
            BusUsePanel panel = new(this);
            Button close = new() { Content = "Close", HorizontalAlignment = HorizontalAlignment.Right, Margin = new Thickness(10, 4, 10, 0) };
            close.Click += OnBoardClose;
            DockPanel all = new();
            DockPanel.SetDock(close, Dock.Top);
            all.Children.Add(close);
            all.Children.Add(panel);
            Ask("Bus use - all cards", all);
            _busUsePanel = panel;
            Status = failed == 0 ? "Bus use: " + panel.Status
                : "Bus use: " + failed.ToString(CultureInfo.InvariantCulture) + " card(s) could not be fetched and are not in the report (" + firstProblem + ").";
            return panel;
        }

        /// <inheritdoc/>
        SheetSession? IBusUseHost.Session => _session;

        /// <inheritdoc/>
        string? IBusUseHost.CatalogFolder => _root + "/catalog";

        /// <inheritdoc/>
        void IBusUseHost.BindButton(Button button, string command, EventHandler<RoutedEventArgs> click) => button.Click += click;

        /// <inheritdoc/>
        void IBusUseHost.UnbindButtons(Control[] buttons)
        {
            // the page has no named commands: the buttons were never bound
        }

        /// <inheritdoc/>
        void IBusUseHost.ShowBusChip(string sheetFile, string path, string part) => Track(ShowBusChipAsync(sheetFile, path, part));

        /// <inheritdoc/>
        Task<string?> IBusUseHost.SaveReportAsync(string suggestedName, string markdown)
        {
            _data.Download(suggestedName, markdown);
            return Task.FromResult<string?>(suggestedName + " handed to the browser as a download.");
        }

        // A chip of the bus use report was clicked: its card is opened when another is shown, then
        // the chip is shown inside its block and picked (BusUsePanel.ShowChip, as the desktop does).
        private async Task ShowBusChipAsync(string sheetFile, string path, string part)
        {
            string wanted = sheetFile.Replace('\\', '/');
            string shown = (_session?.SheetPath ?? "").Replace('\\', '/');
            if (wanted.Length > 0 && !string.Equals(wanted, shown, StringComparison.OrdinalIgnoreCase))
            {
                string start = _root + "/sheets/";
                if (!wanted.StartsWith(start, StringComparison.OrdinalIgnoreCase))
                {
                    Status = "Bus use: " + sheetFile + " is not one of the page's cards.";
                    return;
                }
                try
                {
                    await OpenCardAsync(wanted.Substring(start.Length));
                }
                catch (Exception ex) when (ex is NetlistException || ex is SheetEditException || ex is IOException || ex is HttpRequestException)
                {
                    Status = "Bus use: the card could not be opened: " + ex.Message;
                    return;
                }
            }
            if (_session == null)
                return;
            _wholeCard.IsChecked = false;
            _shows.SelectedIndex = 0;
            Status = BusUsePanel.ShowChip(_session, path, part);
            ShowEditButtons();
        }

        /// <summary>
        /// Opens the pages panel under the drawing (the Pages button, edit mode).
        /// </summary>
        /// <returns>
        /// The panel, or null when no card is shown or changes are not taken.
        /// </returns>
        internal PagesPanel? OpenPages()
        {
            if (_session == null || _session.Editor.ReadOnly)
                return null;
            PagesPanel panel = new(_session);
            panel.Said += OnPagesSaid;
            panel.Closed += EndAsking;
            Ask("Pages - " + _session.Editor.Root.Sheet.Id, panel);
            return panel;
        }

        // a page action was tried: the new page is shown, the tabs and buttons follow, and the
        // words go on the status line last (showing a page writes there too)
        private void OnPagesSaid(string text, int drawnPage)
        {
            if (drawnPage >= 0 && _session != null)
                _session.SetPage(drawnPage);
            FillPageTabs();
            ShowEditButtons();
            Status = text;
        }

        private void OnNewSheet(object? sender, RoutedEventArgs e) => Track(NewSheetAsync(MachineBus.Unknown));

        private void OnNewNord10(object? sender, RoutedEventArgs e) => Track(NewSheetAsync(MachineBus.Nord10));

        private void OnNewNd100(object? sender, RoutedEventArgs e) => Track(NewSheetAsync(MachineBus.Nd100));

        private void OnNewNd500(object? sender, RoutedEventArgs e) => Track(NewSheetAsync(MachineBus.Nd500));

        /// <summary>
        /// Starts a new, empty sheet and switches edit mode on, as the desktop program's File >
        /// New does. The sheet is the same (<see cref="SheetEditor.NewSheet"/>); here it gets a
        /// file name at once, new-design.rsc, the name Download card hands it over under.
        /// </summary>
        /// <param name="bus">
        /// Which machine bus the card is for; it picks the bus catalogues.
        /// </param>
        /// <returns>
        /// A task that ends when the sheet is shown.
        /// </returns>
        internal async Task NewSheetAsync(MachineBus bus)
        {
            const string relative = "local/new-design.rsc";
            string path = _root + "/sheets/" + relative;
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            File.WriteAllText(path, NetlistReader.Write(SheetEditor.NewSheet("NEW", "New design", bus)));
            try
            {
                await OpenCardAsync(relative);
            }
            catch (Exception ex) when (ex is NetlistException || ex is SheetEditException || ex is IOException)
            {
                Status = "The new sheet could not be made: " + ex.Message;
                return;
            }
            _edit.IsChecked = true;
            Status = "New sheet. Pick a chip to place." + (_session?.BusWarning == null ? "" : " " + _session.BusWarning);
        }

        /// <summary>
        /// Opens the card overview under the drawing (the Overview button): the card's title, its
        /// board, and a button for each of its pages that draws that page. The words are the
        /// desktop program's (<see cref="CardOverview"/>).
        /// </summary>
        /// <returns>
        /// The panel, or null when no card is shown.
        /// </returns>
        internal StackPanel? OpenOverview()
        {
            if (_session == null)
                return null;
            Netlist n = _session.Editor.Root;
            StackPanel panel = new() { Spacing = 4, Margin = new Thickness(10, 8) };
            Button close = new() { Content = "Close", HorizontalAlignment = HorizontalAlignment.Right };
            close.Click += OnBoardClose;
            panel.Children.Add(close);
            panel.Children.Add(new SelectableTextBlock { Text = CardOverview.Title(n), TextWrapping = Avalonia.Media.TextWrapping.Wrap });
            string? board = CardOverview.BoardLine(n);
            if (board != null)
                panel.Children.Add(new SelectableTextBlock { Text = board, TextWrapping = Avalonia.Media.TextWrapping.Wrap });
            panel.Children.Add(new SelectableTextBlock { Text = CardOverview.PagesHeading(n, ""), TextWrapping = Avalonia.Media.TextWrapping.Wrap });
            List<CardOverviewRow> rows = CardOverview.Pages(n);
            for (int i = 0; i < rows.Count; i++)
            {
                Button b = new() { Content = rows[i].Text, Tag = rows[i].DrawnPage, HorizontalAlignment = HorizontalAlignment.Stretch, HorizontalContentAlignment = HorizontalAlignment.Left };
                b.Click += OnOverviewPage;
                panel.Children.Add(b);
            }
            int photos = n.Photos?.Count ?? 0;
            panel.Children.Add(new SelectableTextBlock
            {
                Text = photos == 0 ? "No board photos." : "Board photos: " + photos.ToString(CultureInfo.InvariantCulture) + ". Each is in the Show list over the drawing.",
                TextWrapping = Avalonia.Media.TextWrapping.Wrap,
            });
            ScrollViewer scroll = new() { Content = panel };
            Ask("Overview", scroll);
            _overviewPanel = panel;
            return panel;
        }

        // A page of the overview was clicked: that drawn page is shown, as a page tab does it.
        private void OnOverviewPage(object? sender, RoutedEventArgs e)
        {
            if (_session == null || sender is not Button b || b.Tag is not int index)
                return;
            _wholeCard.IsChecked = false;
            _session.SetPage(index);
            _shows.SelectedIndex = 0;
            Status = "Drawn page " + (index + 1).ToString(CultureInfo.InvariantCulture) + " of " + _session.PageCount.ToString(CultureInfo.InvariantCulture) + ".";
        }

        /// <summary>
        /// Opens the layouts panel under the drawing (the Layouts button). A layout is drawing
        /// only, so it is there without edit mode too, as in the desktop program.
        /// </summary>
        /// <returns>
        /// The panel, or null when no card is shown.
        /// </returns>
        internal LayoutsPanel? OpenLayouts()
        {
            if (_session == null)
                return null;
            LayoutsPanel panel = new(_session);
            panel.Said += OnLayoutSaid;
            panel.Closed += EndAsking;
            Ask("Layouts - " + _session.Editor.Root.Sheet.Id, panel);
            _layoutsPanel = panel;
            return panel;
        }

        // a layout change was tried: its words on the status line, and the buttons up to date
        // (a change of layout is a change of the card, to download)
        private void OnLayoutSaid(string text)
        {
            Status = text;
            ShowEditButtons();
        }

        private void OnBoardClose(object? sender, RoutedEventArgs e) => EndAsking();

        // a change tried in the board panel: its words on the status line, the buttons and Details up to date
        private void OnBoardSaid(string text)
        {
            Status = text;
            ShowEditButtons();
            if (_session != null && _shownOwner.Length == 0)
                ShowDetails(_session, "");
        }

        /// <inheritdoc/>
        bool IBoardPanelHost.FilesOnThisComputer => false;

        // the page has no named commands: the panel keeps its own clicks
        /// <inheritdoc/>
        bool IBoardPanelHost.BindButton(Button button, string command, string? value, EventHandler<RoutedEventArgs> click) => false;

        /// <inheritdoc/>
        void IBoardPanelHost.UnbindButtons(Control[] buttons)
        {
        }

        // nothing is imported in the page (FilesOnThisComputer is false), so the panel never asks
        /// <inheritdoc/>
        Task<string?> IBoardPanelHost.PickFileAsync(string title, string[] patterns) => Task.FromResult<string?>(null);

        /// <inheritdoc/>
        Task<string?> IBoardPanelHost.AskPagesAsync(string file, int count) => Task.FromResult<string?>(null);

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuMakeBlock() => OpenMakeBlock();

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuOpenBlock(string instance) => OnInstanceOpened("inst:" + instance);

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuDissolveBlock(string instance)
        {
            if (_session == null)
                return;
            Status = EditActions.DissolveInstance(_session, instance);
            ShowEditButtons();
        }

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuPortEdge(string instance, string port, string edge)
        {
            int side = Array.IndexOf(DrawingMenu.Edges, edge);
            if (side < 0)
                return;
            AfterPort(EditActions.PortEdge(_session, instance, port, (PortSide)side, out string text), text);
        }

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuPortAlong(string instance, string port, int step)
            => AfterPort(EditActions.PortAlong(_session, instance, port, step, out string text), text);

        /// <inheritdoc/>
        void IDrawingMenuHost.MenuUpOneLevel() => OnUp(null, new RoutedEventArgs());

        // a port move's words go on the status line; one that reached the card brings the buttons up to date
        private void AfterPort(bool tried, string text)
        {
            Status = text;
            if (tried)
                ShowEditButtons();
        }

        private void OnInstanceOpened(string owner)
        {
            if (_session == null)
                return;
            string instance = owner.Substring(5);
            try
            {
                _session.OpenInstance(instance);
                // another level is another drawing: show all of it
                Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);
                Status = "Inside " + instance + ". Up one level goes back.";
            }
            catch (SheetEditException ex)
            {
                Status = ex.Message;
            }
        }

        // The Up one level button.
        private void OnUp(object? sender, RoutedEventArgs e)
        {
            if (_session == null || _session.Editor.LevelPath.Count == 0)
                return;
            _session.LeaveInstance();
            Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);
            Status = _session.Editor.LevelPath.Count == 0 ? "At the top level." : "Inside " + string.Join("/", _session.Editor.LevelPath) + ".";
        }

        // The drawing was made again (another page, another level): the lists and Details follow.
        private void OnDrawingChanged(SheetSession session)
        {
            // inside a block there is a way back up (Back, Forward and a pick on a photo change the level too)
            _up.IsEnabled = _canvas.IsVisible && session.Editor.LevelPath.Count > 0 && !session.WholeCard;
            ShowWhere();
            // the drawn pages belong to the top level: inside a block there is one Drawing tab
            FillPageTabs();
            FillBlockTicks(session);
            FillLists();
            ShowDetails(session, session.Selected);
            // the scan behind the drawing follows the page shown and the drawing's new size
            if (_scanBehind.IsChecked == true)
                Track(ShowScanAsync(session, false));
        }

        // Split pages: the desktop program's switch (EditActions.SplitPages); the page tabs follow.
        private void OnSplitPages(object? sender, RoutedEventArgs e)
        {
            if (_settingView || _session == null || !CardPages.HasPages(_session.Editor.Root))
                return;
            string done = EditActions.SplitPages(_session, _splitPages.IsChecked == true);
            FillPageTabs();
            ShowEditButtons();
            Status = done;
        }

        private void OnScanBehind(object? sender, RoutedEventArgs e)
        {
            if (_session != null)
                Track(ShowScanAsync(_session, true));
        }

        // Draws (or takes away) the original page under the drawing for the page shown now: the
        // desktop window's rule (MainWindow.Scan.cs), with the picture fetched first. The status
        // line is told when asked, or when another page is loaded.
        private async Task ShowScanAsync(SheetSession session, bool tell)
        {
            if (_scanBehind.IsChecked != true)
            {
                DropScan();
                return;
            }
            Netlist n = session.Editor.Root;
            int source = (session.CurrentPage?.Source ?? 1) - 1;
            if (n.Sources == null || n.Sources.Count == 0)
            {
                DropScan();
                _scanBehind.IsChecked = false;
                Status = "This card has no original page to show behind the drawing.";
                return;
            }
            if (source < 0 || source >= n.Sources.Count)
                source = 0;
            if (_scan == null || _scanSource != source)
            {
                tell = true;
                DropScan();
                string file = n.Sources[source].File;
                string? path = session.Editor.Files.PathOf(file);
                if (SheetAttachments.IsPdf(file) || path == null)
                {
                    _scanBehind.IsChecked = false;
                    Status = path == null ? "The card does not say where " + file + " is." : file + " is a PDF page; this page shows pictures only so far.";
                    return;
                }
                path = path.Replace('\\', '/');
                try
                {
                    await FetchToFileAsync(path);
                }
                catch (Exception ex) when (ex is HttpRequestException || ex is IOException)
                {
                    _scanBehind.IsChecked = false;
                    Status = "The original page could not be fetched: " + ex.Message;
                    return;
                }
                // another card, or the switch turned off, while the picture was on its way
                if (session != _session || _scanBehind.IsChecked != true)
                    return;
                using (MemoryStream m = new(File.ReadAllBytes(path)))
                    _scan = new Bitmap(m);
                _scanSource = source;
            }
            PartFrame box = ScanUnderlay.Fit(session.Drawing, _scan.PixelSize.Width, _scan.PixelSize.Height);
            _canvas.SetUnderlay(_scan, box);
            if (tell)
                Status = "Page " + (source + 1).ToString(CultureInfo.InvariantCulture) + " behind the drawing. " + ScanUnderlay.Note;
        }

        private void DropScan()
        {
            _canvas.SetUnderlay(null, default);
            _scan?.Dispose();
            _scan = null;
            _scanSource = -1;
        }

        // Accept rows: the row lines shown become the card's rows, as a drag of one does.
        private void OnAcceptRows(object? sender, RoutedEventArgs e)
        {
            try
            {
                _photoEdit.AcceptRows();
            }
            catch (SheetEditException ex)
            {
                Status = ex.Message;
            }
            ShowEditButtons();
        }

        // Shows what an owner is in the Details panel. The same order of cases as the desktop
        // window's ShowDetails, without its editors (the page is read-only) and its simulation.
        private void ShowDetails(SheetSession session, string owner)
        {
            _shownOwner = owner;
            ShowFacts(session, owner);
            if (owner.Length == 0)
            {
                Details.ShowBoard(session.Editor.Root, ShowBoardInfo);
                return;
            }
            if (owner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal) && session.Editor.FindSwitch(owner.Substring(SideRows.SwitchOwner.Length)) is SwitchBlock sw)
            {
                Details.ShowSwitch(sw);
                return;
            }
            if (owner.StartsWith("part:", StringComparison.Ordinal) && session.PartInfoOf(owner.Substring(5)) is PartInfo part)
            {
                Details.ShowPart(part);
                return;
            }
            if (SignalList.Of(session, owner) is SignalList list)
            {
                Details.ShowList(list);
                return;
            }
            string key = session.SignalAt(owner);
            SignalInfo? info = key.Length == 0 ? null : session.SignalInfoOf(key);
            if (info != null)
            {
                Details.ShowSignal(info);
                ShowSimulationDetails(key);
            }
            else
                Details.ShowText("Details", session.Describe());
        }

        private void OnSimRun(object? sender, RoutedEventArgs e) => SimRun();

        private void OnSimPause(object? sender, RoutedEventArgs e) => SimPause();

        private void OnSimStep(object? sender, RoutedEventArgs e) => SimStep();

        /// <summary>
        /// Run: starts the simulation if none is running and lets time go on by itself, one step
        /// every 100 ms (the desktop window's pace).
        /// </summary>
        public void SimRun()
        {
            if (!EnsureSimulation())
                return;
            if (_simTimer == null)
            {
                _simTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(100) };
                _simTimer.Tick += OnSimTick;
            }
            _simTimer.Start();
            ShowSimButtons();
        }

        /// <summary>
        /// Pause: time stops; the values stay on the drawing.
        /// </summary>
        public void SimPause()
        {
            _simTimer?.Stop();
            ShowSimButtons();
        }

        /// <summary>
        /// Step: starts the simulation if none is running, then moves time on by one step.
        /// </summary>
        public void SimStep()
        {
            if (!EnsureSimulation())
                return;
            _simulation!.Step();
            AfterSimChange();
        }

        /// <summary>
        /// Runs simulator steps for the bus panel: starts the simulation if none runs, runs the
        /// steps, and updates the colours, Details and the plot. The same as the desktop window's.
        /// </summary>
        /// <param name="bus">
        /// The bus picked in the panel.
        /// </param>
        /// <param name="script">
        /// The steps.
        /// </param>
        /// <returns>
        /// What the steps did, or why they were refused.
        /// </returns>
        public string BusSteps(MachineBus bus, string script)
        {
            if (!EnsureSimulation())
                return "No card's drawing is in view.";
            string said = _simulation!.RunBusSteps(bus, script);
            AfterSimChange();
            return said;
        }

        // Logic only (every gate at once) or with delays. A running simulation starts again at 0 in
        // the new mode, as in the desktop program.
        private void OnLogicOnlyToggled(object? sender, RoutedEventArgs e)
        {
            if (_simulation == null)
                return;
            _simulation.Sim.SetMode(SimModeChoice);
            // starts again at 0 and clears the change and conflict records the colours read
            _simulation.Reset();
            AfterSimChange();
        }

        // the mode the next run uses, and the running one
        private SimMode SimModeChoice => _simLogicOnly.IsChecked == true ? SimMode.LogicOnly : SimMode.Delays;

        private void OnSimPlotToggled(object? sender, RoutedEventArgs e)
        {
            if (_simPlot.IsChecked == true)
            {
                if (_plot == null)
                {
                    _plot = new SignalPlotPanel(this);
                    _plot.WireButtons();
                }
                // one at a time: the plot takes the bus panel's place, and that of a panel that asks
                EndAsking();
                _simBus.IsChecked = false;
                _simArea.Child = _plot;
                _plot.Refresh();
            }
            ShowSimArea();
        }

        private void OnSimBusToggled(object? sender, RoutedEventArgs e)
        {
            if (_simBus.IsChecked == true)
            {
                if (_busPanel == null)
                {
                    _busPanel = new BusPanel(this);
                    _busPanel.WireButtons();
                }
                EndAsking();
                _simPlot.IsChecked = false;
                _simArea.Child = _busPanel;
            }
            ShowSimArea();
        }

        // The area under the drawing is there while one of its two buttons is down, or a panel asks
        // for something there.
        private void ShowSimArea()
        {
            bool on = _simPlot.IsChecked == true || _simBus.IsChecked == true || _asking != null;
            bool asks = _asking != null;
            // the height is set when the area comes, goes or changes kind; in between it is the
            // reader's own (the bar above the area can be dragged)
            if (on == _simArea.IsVisible && asks == _areaAsks)
                return;
            _areaAsks = asks;
            _simArea.IsVisible = on;
            _simSplit.IsVisible = on;
            _drawingPage.RowDefinitions[2].Height = new GridLength(!on ? 0 : asks ? AskAreaHeight : SimAreaHeight);
        }

        private void OnSimReset(object? sender, RoutedEventArgs e) => EndSimulation("Simulation ended.");

        // Ends the simulation: the colours go, and editing comes back as it was.
        private void EndSimulation(string said)
        {
            _simTimer?.Stop();
            if (_simulation != null)
            {
                _simulation.Stop();
                _simulation = null;
                Status = said;
            }
            _canvas.SimulationClicks = false;
            ShowSimButtons();
            ShowEditButtons();
            _plot?.Refresh();
            if (_session != null)
                ShowDetails(_session, _session.Selected);
        }

        // A left click on the drawing while the simulation runs: the connector pin or signal hit is
        // set (0, 1, released in turn), and the signal is picked so Details shows its value.
        private void OnSimClick(string owner) => SimClick(owner);

        /// <summary>
        /// Sets the input a simulation click hit (a connector pin or a signal) and picks its
        /// signal, so Details shows the value. The same as the desktop window's SimClick.
        /// </summary>
        /// <param name="owner">
        /// What the click hit, as the drawing names it.
        /// </param>
        internal void SimClick(string owner)
        {
            if (_simulation == null || _session == null)
                return;
            string said = _simulation.Toggle(owner);
            if (said.Length == 0)
            {
                Status = "Not an input: click a connector pin or a signal to set it.";
                return;
            }
            Status = said;
            // the signal that was set is picked ("net:KEY", as a click on its wire picks it), so
            // Details shows the value. A pin is no chip and no block: asking for "the whole thing
            // it is part of" gave nothing and cleared what was picked (found 2026-12-24)
            string key = _session.SignalAt(owner);
            _session.Select(key.Length == 0 ? "" : "net:" + key);
            AfterSimChange();
        }

        private bool EnsureSimulation()
        {
            if (_session == null || !_canvas.IsVisible)
                return false;
            if (_simulation != null)
                return true;
            if (_canvas.Tool != null)
                _canvas.Tool.Cancel();
            _simulation = new SheetSimulation(_session, SimModeChoice);
            _canvas.SimulationClicks = true;
            ShowEditButtons();
            AfterSimChange();
            return true;
        }

        private void OnSimTick(object? sender, EventArgs e)
        {
            if (_simulation == null)
            {
                _simTimer?.Stop();
                return;
            }
            _simulation.Step();
            AfterSimChange();
        }

        // After time moved or an input was set: the status line, Details and the buttons.
        private void AfterSimChange()
        {
            if (_simulation == null)
                return;
            Status = _simulation.Status();
            if (_session != null && _session.Selected.Length > 0)
                ShowDetails(_session, _session.Selected);
            _plot?.Refresh();
            ShowSimButtons();
        }

        private void ShowSimButtons()
        {
            bool drawing = _session != null && _canvas.IsVisible;
            bool running = _simTimer != null && _simTimer.IsEnabled;
            _simRun.IsEnabled = drawing && !running;
            _simPause.IsEnabled = running;
            _simStep.IsEnabled = drawing;
            _simLogicOnly.IsEnabled = drawing;
            _simPlot.IsEnabled = drawing;
            _simBus.IsEnabled = drawing;
            // a picture is in view: the plot and the bus panel have nothing to show
            if (!drawing)
            {
                _simPlot.IsChecked = false;
                _simBus.IsChecked = false;
            }
            _simReset.IsEnabled = _simulation != null;
        }

        // The simulation's card under a signal shown in Details (the desktop window's words).
        private void ShowSimulationDetails(string key)
        {
            if (_simulation == null || key.Length == 0)
                return;
            SignalValue v = _simulation.ValueOf(key);
            if (v == SignalValue.NotSimulated)
                return;
            string word = v switch
            {
                SignalValue.Zero => "0",
                SignalValue.One => "1",
                SignalValue.NotDriven => "Z (nothing drives it)",
                SignalValue.Conflict => "X (two drivers fight)",
                _ => "X (not known)",
            };
            Details.AddSimulation(word + " at " + _simulation.TimeText(), _simulation.WhyUnknown(key));
        }

        // The Details panel's Board info button: the board's description and a row per original page
        // and photo, under the Details sections. Read-only; the desktop's Board window also edits them.
        private void ShowBoardInfo()
        {
            if (_session == null)
                return;
            _boardInfo.Show(_session.Editor.Root, OnBoardInfoShow);
            Status = "Board info: " + _boardInfo.PageRows.ToString(CultureInfo.InvariantCulture) + " original page(s), "
                + _boardInfo.PhotoRows.ToString(CultureInfo.InvariantCulture) + " photo(s). Show opens one.";
        }

        // A row's Show button in the board information: the same as picking it in the Show picker.
        private void OnBoardInfoShow(string file)
        {
            for (int i = 0; i < _showFiles.Count; i++)
            {
                if (_showFiles[i] == file)
                {
                    _shows.SelectedIndex = i;
                    return;
                }
            }
        }

        private void OnBack(object? sender, RoutedEventArgs e) => Navigate(back: true);

        private void OnForward(object? sender, RoutedEventArgs e) => Navigate(back: false);

        // Keeps the view of the place being left, so going back to it puts the view back too.
        private void KeepView()
        {
            NavPlace? cur = _history.Current;
            if (cur == null)
                return;
            Avalonia.Point c = _canvas.ViewCentre;
            cur.CentreX = c.X;
            cur.CentreY = c.Y;
            cur.Zoom = _canvas.Zoom;
            cur.HasView = true;
        }

        // Notes the place shown now as a new history step (unless going back or forward).
        private void Record(SheetSession session)
        {
            if (_navigating)
                return;
            NavPlace now = session.PlaceNow();
            NavPlace? cur = _history.Current;
            if (cur != null && !cur.SameAs(now))
                KeepView();
            _history.Push(now);
            ShowNav();
        }

        // Goes one step back or forward in the history, with the view that step had.
        private void Navigate(bool back)
        {
            if (_session == null || (back ? !_history.CanBack : !_history.CanForward))
                return;
            KeepView();
            NavPlace p = back ? _history.Back()! : _history.Forward()!;
            _navigating = true;
            try
            {
                _session.GoTo(p);
            }
            finally
            {
                _navigating = false;
            }
            _shows.SelectedIndex = 0;
            if (p.HasView)
                _canvas.SetView(p.CentreX, p.CentreY, p.Zoom);
            ShowNav();
        }

        // The Back and Forward buttons: on when there is somewhere to go, naming where.
        private void ShowNav()
        {
            NavPlace? b = _history.BackPlace;
            NavPlace? f = _history.ForwardPlace;
            DetailsBack.IsEnabled = b != null;
            DetailsForward.IsEnabled = f != null;
            ToolTip.SetTip(DetailsBack, b == null ? "Back" : "Back to " + b.Label);
            ToolTip.SetTip(DetailsForward, f == null ? "Forward" : "Forward to " + f.Label);
        }

        // Fills the "show" picker: the drawing, then every original page, then every board photo.
        private void FillShows(Netlist n)
        {
            List<string> names = new();
            _showFiles.Clear();
            names.Add(DrawingEntry);
            _showFiles.Add(null);
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
            {
                SourcePage page = n.Sources[i];
                names.Add("Original " + (i + 1).ToString(CultureInfo.InvariantCulture) + ": " + (string.IsNullOrEmpty(page.Title) ? page.File : page.Title));
                _showFiles.Add(page.File);
            }
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                BoardPhoto photo = n.Photos[i];
                names.Add((photo.Side == BoardSide.Component ? "PCB front: " : "PCB back: ") + photo.File);
                _showFiles.Add(photo.File);
            }
            // a side the card has no photo file of: the photos it links in the ND PCB catalogue, which are
            // fetched from the catalogue's web site (the desktop window does the same)
            _showLinked.Clear();
            AddLinkedShows(n, BoardSide.Component, names);
            AddLinkedShows(n, BoardSide.Solder, names);
            _shows.ItemsSource = names;
            _shows.SelectedIndex = Math.Clamp(_showAtStart, 1, names.Count) - 1;
            _showAtStart = 1;
        }

        // Adds the linked photos of one side to the "show" picker, when the card has no photo file of that side.
        private void AddLinkedShows(Netlist n, BoardSide side, List<string> names)
        {
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                if (n.Photos[i].Side == side)
                    return;
            }
            List<CardPhotoLink> links = LinkedPhotos.Of(n, side);
            for (int i = 0; i < links.Count; i++)
            {
                string address = LinkedPhotos.Address(links[i]);
                if (!_showLinked.Add(address))
                    continue;
                names.Add((side == BoardSide.Component ? "PCB front (ND PCB catalogue): " : "PCB back (ND PCB catalogue): ") + LinkedPhotos.Title(links[i]));
                _showFiles.Add(address);
            }
        }

        // An entry was picked in the "show" picker.
        private void OnShowPicked(object? sender, SelectionChangedEventArgs e)
        {
            int index = _shows.SelectedIndex;
            if (_session == null || index < 0 || index >= _showFiles.Count)
                return;
            string? file = _showFiles[index];
            if (file == null)
            {
                ShowDrawing();
                return;
            }
            Track(ShowPictureAndReportAsync(_session, file));
        }

        // Fetches a photo the card links in the ND PCB catalogue from the catalogue's web site, once, and
        // shows it in the picture view. A fetch that fails is said with the address and the setting that
        // holds the site's address; nothing is shown in the photo's place.
        private async Task ShowLinkedPictureAsync(SheetSession session, string address)
        {
            if (!_linkedPhotos.TryGetValue(address, out byte[]? bytes))
            {
                Status = "Fetching " + address + " ...";
                try
                {
                    bytes = await _data.FetchWebAsync(address);
                }
                catch (Exception ex) when (ex is HttpRequestException || ex is IOException || ex is TaskCanceledException)
                {
                    throw new IOException("the photo could not be fetched from the ND PCB catalogue's site (" + address + "): " + ex.Message
                        + " The site's address is catalogue.webAddress in the settings.", ex);
                }
                _linkedPhotos[address] = bytes;
            }
            _image.SetPicture(bytes, "");
            // a linked photo is none of the card's files: this takes away the boxes of the picture shown before
            ShowPhotoBoxes(session, address);
            _canvas.IsVisible = false;
            _image.IsVisible = true;
            _wholeCard.IsEnabled = false;
            _up.IsEnabled = false;
            ShowEditButtons();
            Dispatcher.UIThread.Post(_image.Fit, DispatcherPriority.Loaded);
            Status = _opened + "   |   " + address + ": " + (bytes.Length / 1024).ToString(CultureInfo.InvariantCulture) + " KB"
                + (_image.Bitmap == null ? ". " + _image.EmptyText : ", "
                + _image.Bitmap.PixelSize.Width.ToString(CultureInfo.InvariantCulture) + " x "
                + _image.Bitmap.PixelSize.Height.ToString(CultureInfo.InvariantCulture) + " pixels.");
        }

        private async Task ShowPictureAndReportAsync(SheetSession session, string file)
        {
            try
            {
                if (_showLinked.Contains(file))
                    await ShowLinkedPictureAsync(session, file);
                else
                    await ShowPictureAsync(session, file);
            }
            catch (Exception ex)
            {
                Status = "The picture could not be shown: " + ex.Message;
            }
        }

        // Fetches one of the card's pictures if it is not here yet and shows it in the picture view.
        private async Task ShowPictureAsync(SheetSession session, string file)
        {
            if (SheetAttachments.IsPdf(file))
            {
                Status = file + " is a PDF page; this page shows pictures only so far.";
                return;
            }
            string? path = session.Editor.Files.PathOf(file);
            if (path == null)
            {
                Status = "The card does not say where " + file + " is.";
                return;
            }
            path = path.Replace('\\', '/');
            Status = "Fetching " + file + " ...";
            Stopwatch watch = Stopwatch.StartNew();
            long size = await FetchToFileAsync(path, session);
            long fetched = watch.ElapsedMilliseconds;

            watch.Restart();
            _image.SetPicture(File.ReadAllBytes(path), "");
            long decoded = watch.ElapsedMilliseconds;
            string boxes = ShowPhotoBoxes(session, file);

            _canvas.IsVisible = false;
            _image.IsVisible = true;
            _wholeCard.IsEnabled = false;
            _up.IsEnabled = false;
            ShowEditButtons();
            Dispatcher.UIThread.Post(_image.Fit, DispatcherPriority.Loaded);
            if (_zoomWhenShown is Rect zoom)
            {
                // the page is fitted once it has its size, then zoomed to the box that was picked
                _zoomWhenShown = null;
                Dispatcher.UIThread.Post(() => _image.ZoomTo(zoom.X, zoom.Y, zoom.Width, zoom.Height), DispatcherPriority.Background);
            }
            Status = _opened + "   |   " + file + ": " + (size / 1024).ToString(CultureInfo.InvariantCulture) + " KB, fetched in " + Ms(fetched)
                + ", decoded in " + Ms(decoded) + (_image.Bitmap == null ? ". " + _image.EmptyText : ", "
                + _image.Bitmap.PixelSize.Width.ToString(CultureInfo.InvariantCulture) + " x "
                + _image.Bitmap.PixelSize.Height.ToString(CultureInfo.InvariantCulture) + " pixels." + boxes);
        }

        // Finds the board type of the card (the column and row grid its chips stand in), which places
        // the chip boxes on its photos. The same steps as the desktop window's RefreshPcb.
        private void LoadBoardType(SheetSession session)
        {
            _foundCorners.Clear();
            _template = null;
            _templateProblem = "";
            _fingerPins = null;
            Netlist n = session.Editor.Root;
            try
            {
                _template = BoardTemplate.Find(_root + "/catalog", PhotoBoard.TemplateId(n));
                // the connector the board type's gold fingers belong to names each finger's pin
                string? conn = _template?.EdgeFingers?.Connector;
                _fingerPins = conn == null ? null : ConnectorCatalog.Load(_root + "/catalog", n.Sheet.Bus ?? MachineBus.Unknown).Get(conn);
            }
            catch (Exception ex) when (ex is NetlistException || ex is IOException)
            {
                _templateProblem = ex.Message;
            }
            if (_template != null || _templateProblem.Length == 0)
            {
                string why = PhotoBoard.Problem(n, _template);
                if (why.Length > 0)
                    _templateProblem = why;
            }
        }

        // Puts the chip boxes on the picture just shown when it is one of the card's board photos: every
        // chip and switch block read from the drawing, at its place in the board's grid. An original
        // page gets none. Returns what to add to the status line.
        private string ShowPhotoBoxes(SheetSession session, string file)
        {
            _photoBoxes = new List<PcbBox>();
            _image.Boxes = null;
            _image.Finds = null;
            _image.Outline = null;
            _image.HotRef = null;
            ToolTip.SetTip(_image, null);
            _chips.IsEnabled = false;
            _corners.IsEnabled = false;
            _cornersFrom = "";
            _photoFingers = new List<EdgeFinger>();
            _image.Fingers = null;
            _image.HotPin = -1;
            _image.GridLines = null;
            _image.GridRowLines = null;
            _image.GridLabels = null;
            _fingers.IsEnabled = false;
            _grid.IsEnabled = false;
            _rowsFrom = "";
            _shownPhoto = null;
            _shownPhotoIndex = -1;
            _shownCorners = null;
            _shownScale = null;
            Netlist n = session.Editor.Root;
            // which of the card's original pages this is, if any; the box check draws its boxes on it
            _shownSource = 0;
            for (int i = 0; n.Sources != null && i < n.Sources.Count && _shownSource == 0; i++)
            {
                if (string.Equals(n.Sources[i].File, file, StringComparison.Ordinal))
                    _shownSource = i + 1;
            }
            if (_pageCheckPanel != null && _shownSource > 0)
                _image.Finds = _pageCheck.Marks(_shownSource);
            ShowMarksOrNot();
            BoardPhoto? photo = null;
            for (int i = 0; n.Photos != null && i < n.Photos.Count && photo == null; i++)
            {
                if (string.Equals(n.Photos[i].File, file, StringComparison.Ordinal))
                {
                    photo = n.Photos[i];
                    _shownPhotoIndex = i;
                }
            }
            _shownPhoto = photo;
            // the chips stored on a photo of the component side are marked on it, each with its
            // position and its confirmed type (the desktop window marks them the same way)
            if (photo != null && photo.Side == BoardSide.Component && photo.Chips != null)
            {
                _image.Finds = _photoCheck.StoredMarks(photo.Chips, "");
                _chips.IsEnabled = _image.Finds.Count > 0;
            }
            if (photo == null || _image.Bitmap == null)
                return "";
            if (_template == null || _template.ColumnsFor(n.Pcb?.Generation) == null)
                return " No chip boxes: " + _templateProblem;

            GridPoint[] corners = PhotoBoard.Corners(photo, _image.Bitmap, _template, _foundCorners, out string from);
            // the photo's own two scales place the grid only from saved corners: found corners or
            // the whole picture are not the board's measured outline (as in the desktop window)
            PhotoScale? scale = from == PhotoBoard.Saved ? photo.Scale : null;
            _shownCorners = corners;
            _shownScale = scale;
            _photoBoxes = PcbOverlay.Build(n, _template, corners, photo.Side == BoardSide.Solder, scale);
            _image.Boxes = _photoBoxes;
            _image.Outline = corners;
            _image.ShowOutline = _corners.IsChecked == true;
            _cornersFrom = from;
            _corners.IsEnabled = true;
            ShowMarksOrNot();
            _image.PickedRef = session.Selected.StartsWith("part:", StringComparison.Ordinal) ? session.PartRefOf(session.Selected) : "";
            // the Chips switch draws two kinds of box: the chips read from the drawing, and the
            // chips stored on the photo itself (a card with no drawing read yet has only those)
            _chips.IsEnabled = _photoBoxes.Count > 0 || (_image.Finds != null && _image.Finds.Count > 0);

            // the gold fingers, when the board type has their layout (as the desktop window's Side does)
            if (_template.EdgeFingers != null)
                _photoFingers = EdgeFingerMap.Build(_template.EdgeFingers, n.Pcb?.Fingers, _template.Size, corners, photo.Side,
                    PhotoBoard.PinNames(session, n), _fingerPins?.PinMap, scale);
            _image.Fingers = _photoFingers;
            _image.ShowFingers = _fingers.IsChecked == true;
            _image.PickedNet = session.Selected.StartsWith("net:", StringComparison.Ordinal) ? session.Selected : "";
            _fingers.IsEnabled = _photoFingers.Count > 0;

            // the grid. Its rows are the card's own, or (marked with a question mark) rows suggested
            // from the drawing's codes and the chips marked on this photo when it is a component side,
            // else an even split. The rule is the desktop window's (Controls/PhotoBoard.cs).
            bool front = photo.Side == BoardSide.Component;
            List<GridRow> rows = PhotoBoard.Rows(n, _template, front ? photo : null, front ? corners : null, front ? scale : null, out _rowsFrom);
            // a row line that is being dragged: the rows are the person's own, where they are now
            if (_photoEdit.RowsDragged)
                rows = _photoEdit.Rows;
            PhotoBoard.BuildGrid(_image, _template, n, corners, !front, scale, rows, _rowsFrom.Length == 0 || _photoEdit.RowsDragged ? "" : "?");
            _image.ShowGrid = _grid.IsChecked == true;
            _grid.IsEnabled = true;
            return " " + _photoBoxes.Count.ToString(CultureInfo.InvariantCulture) + " chip boxes, board outline " + from
                + (from == PhotoBoard.Saved ? "" : " (may be off)") + ": point at a chip for its name, click to pick it.";
        }

        // A drag on the picture in edit mode: on a board photo it may move a corner of the outline,
        // a row line, the gold fingers or a chip box (Controls/PhotoEdit.cs); an original page takes none.
        // Fix and Add chip of the chip check take a drag while armed; any other drag goes to the
        // board edits (corners, row lines, fingers, chip boxes), as in the desktop window.
        private bool OnPhotoEditStart(GridPoint p, bool shift)
            => _pageCheck.StartDrag(p) || _photoCheck.StartDrag(p) || (_shownPhoto != null && _photoEdit.Start(_shownPhoto.Side, p, shift));

        private void OnPhotoEditMove(GridPoint p)
        {
            if (_pageCheck.DragMode.Length > 0)
                _pageCheck.MoveDrag(p);
            else if (_photoCheck.Dragging)
                _photoCheck.MoveDrag(p);
            else
                _photoEdit.Move(p);
        }

        private void OnPhotoEditEnd()
        {
            if (_pageCheck.DragMode.Length > 0)
                _pageCheck.EndDrag();
            else if (_photoCheck.Dragging)
                _photoCheck.EndDrag();
            else
                _photoEdit.End();
        }

        /// <summary>
        /// The check of the chips stored on the photo in view.
        /// </summary>
        internal PhotoChipCheck PhotoChecks => _photoCheck;

        /// <summary>
        /// The chip check's panel, or null while it is closed.
        /// </summary>
        internal PhotoCheckPanel? PhotoCheckPanel => _photoCheckPanel;

        // The Check chips button: the check's panel under the photo, opened or closed.
        private void OnCheckChips(object? sender, RoutedEventArgs e)
        {
            bool on = _checkChips.IsChecked == true;
            if (on == (_photoCheckPanel != null))
                return;
            if (!on)
            {
                EndAsking();
                return;
            }
            if (_session == null || _shownPhoto == null || _shownPhoto.Side != BoardSide.Component)
            {
                _checkChips.IsChecked = false;
                return;
            }
            PhotoCheckPanel panel = new(_photoCheck);
            panel.Closed += EndAsking;
            Ask("Check the chips on the photo", panel);
            _photoCheckPanel = panel;
            ShowMarksOrNot();
            _photoCheck.Pick(-1);
        }

        // A, R, U, N and F in the chip check, as in the desktop program; not while a text is typed.
        private void OnCheckKeys(object? sender, Avalonia.Input.KeyEventArgs e)
        {
            if (e.Source is TextBox || e.KeyModifiers != Avalonia.Input.KeyModifiers.None)
                return;
            if (_pageCheckPanel != null)
            {
                e.Handled = OnPageCheckKey(e.Key);
                return;
            }
            if (_photoCheckPanel == null)
                return;
            switch (e.Key)
            {
                case Avalonia.Input.Key.N:
                    _photoCheck.Next();
                    _photoCheck.Zoom();
                    break;
                case Avalonia.Input.Key.A when _photoCheck.Picked >= 0:
                    _photoCheck.SetState(ReviewState.Accepted);
                    break;
                case Avalonia.Input.Key.R when _photoCheck.Picked >= 0:
                    _photoCheck.SetState(ReviewState.Rejected);
                    break;
                case Avalonia.Input.Key.U when _photoCheck.Picked >= 0:
                    _photoCheck.SetState(ReviewState.NotChecked);
                    break;
                case Avalonia.Input.Key.F when _photoCheck.Picked >= 0:
                    _photoCheck.ArmFix();
                    break;
                default:
                    return;
            }
            e.Handled = true;
        }

        // A key in the box check, as in the desktop program. Returns whether the key was one of its own.
        private bool OnPageCheckKey(Avalonia.Input.Key key)
        {
            switch (key)
            {
                case Avalonia.Input.Key.A:
                    _pageCheck.Accept();
                    return true;
                case Avalonia.Input.Key.R:
                    _pageCheck.SetPicked(ReviewState.Rejected);
                    return true;
                case Avalonia.Input.Key.U:
                    _pageCheck.SetPicked(ReviewState.NotChecked);
                    return true;
                case Avalonia.Input.Key.F:
                    _pageCheck.ArmFix();
                    return true;
                case Avalonia.Input.Key.C:
                    _pageCheck.ArmAdd(ReviewBoxes.KindChip);
                    return true;
                case Avalonia.Input.Key.G:
                    _pageCheck.ArmAdd(ReviewBoxes.KindGate);
                    return true;
                case Avalonia.Input.Key.P:
                    _pageCheck.ArmAdd(ReviewBoxes.KindPin);
                    return true;
                case Avalonia.Input.Key.K:
                    _pageCheck.ArmAdd(ReviewBoxes.KindCode);
                    return true;
                case Avalonia.Input.Key.N:
                    _pageCheckPanel!.Next();
                    return true;
                case Avalonia.Input.Key.Escape:
                    if (!_pageCheck.FixArmed)
                        return false;
                    _pageCheck.EndFix();
                    Status = "Fix ended.";
                    return true;
                default:
                    return false;
            }
        }

        /// <summary>
        /// The check of the boxes stored on the card's original pages.
        /// </summary>
        internal PageBoxCheck PageChecks => _pageCheck;

        /// <summary>
        /// The box check's panel, or null while it is closed.
        /// </summary>
        internal PageCheckPanel? PageCheckPanel => _pageCheckPanel;

        // The Check boxes button: the check's panel under the original page, opened or closed.
        private void OnCheckBoxes(object? sender, RoutedEventArgs e)
        {
            bool on = _checkBoxes.IsChecked == true;
            if (on == (_pageCheckPanel != null))
                return;
            if (!on)
            {
                EndAsking();
                return;
            }
            if (_session == null || _shownSource == 0)
            {
                _checkBoxes.IsChecked = false;
                return;
            }
            PageCheckPanel panel = new(_pageCheck, this);
            panel.Closed += EndAsking;
            Ask("Check the boxes on the original pages", panel);
            _pageCheckPanel = panel;
            panel.Fill();
            ShowPageBoxes();
        }

        // Draws the stored boxes of the original page in view while the check is open.
        private void ShowPageBoxes()
        {
            if (_pageCheckPanel == null || _shownSource == 0 || !_image.IsVisible)
                return;
            _image.Finds = _pageCheck.Marks(_shownSource);
            ShowMarksOrNot();
            _image.InvalidateVisual();
        }

        /// <inheritdoc/>
        SheetSession? IPageBoxCheckHost.Session => _session;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.CheckOpen => _pageCheckPanel != null && _shownSource > 0;

        /// <inheritdoc/>
        int IPageBoxCheckHost.ShownSource => _shownSource;

        /// <inheritdoc/>
        double IPageBoxCheckHost.ScreenPerPixel => _image.ScreenPerPixel;

        /// <inheritdoc/>
        string IPageBoxCheckHost.KindFilter => _pageCheckPanel?.KindFilter ?? PageBoxCheck.KindAll;

        /// <inheritdoc/>
        string IPageBoxCheckHost.StateFilter => _pageCheckPanel?.StateFilter ?? PageBoxCheck.FilterAll;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.HideAccepted => _pageCheckPanel?.HideAccepted == true;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.LeastCertain => _pageCheckPanel?.LeastCertain == true;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.SortedByColumn => false;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.CommentText => _pageCheckPanel?.Comment.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.TextText => _pageCheckPanel?.Text.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.CodeText => _pageCheckPanel?.Code.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.TypeText => _pageCheckPanel?.Type.Text;

        /// <inheritdoc/>
        List<int> IPageBoxCheckHost.ListedBoxes() => _pageCheckPanel == null ? new List<int>() : new List<int>(_pageCheckPanel.Rows);

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckPicked(int index, ReviewBox b)
        {
            _pageCheckPanel?.ShowPicked(index, b);
            double x = b.X, y = b.Y, w = b.Width, h = b.Height;
            if (b.Source != _shownSource && _session != null)
            {
                // a box on another page: that page is shown, and zoomed to the box once it is in view
                string? file = b.Source >= 1 && b.Source <= (_session.Editor.Root.Sources?.Count ?? 0) ? _session.Editor.Root.Sources![b.Source - 1].File : null;
                for (int i = 0; file != null && i < _showFiles.Count; i++)
                {
                    if (_showFiles[i] == file)
                    {
                        _zoomWhenShown = new Rect(x, y, w, h);
                        _shows.SelectedIndex = i;
                        return;
                    }
                }
            }
            _image.ZoomTo(x, y, w, h);
            ShowPageBoxes();
        }

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckAdding(string kind) => _pageCheckPanel?.Adding(kind);

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckSay(string text) => Status = text;

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckSayMore(string text) => Status += text;

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckChanged() => ShowEditButtons();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckList() => _pageCheckPanel?.Fill();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckRedraw() => ShowPageBoxes();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckFixShown(bool on) => _pageCheckPanel?.ShowFix(on);

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckWarning(string text) => _pageCheckPanel?.ShowWarning(text);

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckFocusText() => _pageCheckPanel?.FocusText();

        /// <inheritdoc/>
        SheetSession? IPhotoChipCheckHost.Session => _session;

        /// <inheritdoc/>
        int IPhotoChipCheckHost.CheckPhotoIndex => _shownPhoto != null && _shownPhoto.Side == BoardSide.Component ? _shownPhotoIndex : -1;

        /// <inheritdoc/>
        BoardPhoto? IPhotoChipCheckHost.CheckPhoto => _shownPhoto != null && _shownPhoto.Side == BoardSide.Component ? _shownPhoto : null;

        /// <inheritdoc/>
        bool IPhotoChipCheckHost.CheckOpen => _photoCheckPanel != null;

        /// <inheritdoc/>
        BoardTemplate? IPhotoChipCheckHost.Template => _template;

        /// <inheritdoc/>
        GridPoint[]? IPhotoChipCheckHost.Corners => _shownCorners;

        /// <inheritdoc/>
        PhotoScale? IPhotoChipCheckHost.Scale => _shownScale;

        /// <inheritdoc/>
        double IPhotoChipCheckHost.ScreenPerPixel => _image.ScreenPerPixel;

        /// <inheritdoc/>
        string IPhotoChipCheckHost.TypeText => _photoCheckPanel?.Type.Text ?? "";

        /// <inheritdoc/>
        string IPhotoChipCheckHost.CodeText => _photoCheckPanel?.Code.Text ?? "";

        /// <inheritdoc/>
        string IPhotoChipCheckHost.CommentText => _photoCheckPanel?.Comment.Text ?? "";

        /// <inheritdoc/>
        IReadOnlyList<FindMark>? IPhotoChipCheckHost.Marks => _image.Finds;

        /// <inheritdoc/>
        string? IPhotoChipCheckHost.CellsUnder(double x, double y, double w, double h)
        {
            if (_template == null || _session == null || _shownCorners == null)
                return null;
            return PhotoEdit.CellsUnder(_template, _session.Editor.Root.Pcb, _shownCorners, _shownScale, x, y, w, h);
        }

        /// <inheritdoc/>
        void IPhotoChipCheckHost.ShowMarks(List<FindMark> marks)
        {
            _image.Finds = marks;
            ShowMarksOrNot();
            _image.InvalidateVisual();
        }

        /// <inheritdoc/>
        void IPhotoChipCheckHost.ZoomTo(double x, double y, double w, double h) => _image.ZoomTo(x, y, w, h);

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckSay(string text) => Status = text;

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckChanged() => ShowEditButtons();

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckBar()
        {
            if (_photoCheckPanel == null || _session == null || _shownPhoto == null || _shownPhotoIndex < 0)
                return;
            PhotoCheckRow? row = _photoCheckPanel.Fill(_session.Editor.Root, _shownPhotoIndex, _session.Editor.Catalog);
            // the picked chip in Details, as a picked chip on the drawing is
            if (row != null && _photoCheck.Picked >= 0)
            {
                PhotoChip c = _session.Editor.Root.Photos![_shownPhotoIndex].Chips![_photoCheck.Picked];
                Details.ShowText(PhotoChipCheck.DetailsTitle(_photoCheck.Picked, c), PhotoChipCheck.DetailsBody(c, row));
            }
        }

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckRedraw() => RefreshPhoto(false);

        /// <inheritdoc/>
        SheetSession? IPhotoEditHost.Session => _session;

        /// <inheritdoc/>
        BoardTemplate? IPhotoEditHost.Template => _template;

        /// <inheritdoc/>
        bool IPhotoEditHost.OutlineShown => _corners.IsChecked == true;

        // the page shows one photo at a time, and the rows are measured on the component side
        // (the chips found on that photo get their codes from them): row lines are dragged there
        /// <inheritdoc/>
        bool IPhotoEditHost.GridShown => _grid.IsChecked == true && _shownPhoto != null && _shownPhoto.Side == BoardSide.Component;

        /// <inheritdoc/>
        bool IPhotoEditHost.FingersShown => _fingers.IsChecked == true;

        /// <inheritdoc/>
        bool IPhotoEditHost.BoxesShown => _chips.IsChecked == true;

        /// <inheritdoc/>
        ConnectorInfo? IPhotoEditHost.FingerPins => _fingerPins;

        /// <inheritdoc/>
        string IPhotoEditHost.RowsShownFrom => _rowsFrom;

        /// <inheritdoc/>
        ImageView IPhotoEditHost.ViewOf(BoardSide side) => _image;

        /// <inheritdoc/>
        GridPoint[]? IPhotoEditHost.CornersOf(BoardSide side) => _shownPhoto != null && _shownPhoto.Side == side ? _shownCorners : null;

        /// <inheritdoc/>
        PhotoScale? IPhotoEditHost.ScaleOf(BoardSide side) => _shownPhoto != null && _shownPhoto.Side == side ? _shownScale : null;

        /// <inheritdoc/>
        int IPhotoEditHost.PhotoIndexOf(BoardSide side) => _shownPhoto != null && _shownPhoto.Side == side ? _shownPhotoIndex : -1;

        /// <inheritdoc/>
        List<PcbBox> IPhotoEditHost.BoxesOf(BoardSide side) => _photoBoxes;

        /// <inheritdoc/>
        List<EdgeFinger> IPhotoEditHost.FingersOf(BoardSide side) => _photoFingers;

        /// <inheritdoc/>
        List<GridRow> IPhotoEditHost.RowsShown()
        {
            if (_session == null || _shownPhoto == null)
                return new List<GridRow>();
            bool front = _shownPhoto.Side == BoardSide.Component;
            return PhotoBoard.Rows(_session.Editor.Root, _template, front ? _shownPhoto : null, front ? _shownCorners : null, front ? _shownScale : null, out _rowsFrom);
        }

        /// <inheritdoc/>
        void IPhotoEditHost.PhotoRefresh(bool buttons) => RefreshPhoto(buttons);

        /// <inheritdoc/>
        void IPhotoEditHost.PhotoSay(string text) => Status = text;

        // Draws what is over the board photo in view again from the card (after an edit drag, Undo or Redo).
        private void RefreshPhoto(bool buttons)
        {
            if (_session != null && _shownPhoto != null && _image.IsVisible)
            {
                ShowPhotoBoxes(_session, _shownPhoto.File);
                _image.InvalidateVisual();
            }
            if (buttons)
                ShowEditButtons();
        }

        /// <summary>
        /// The picture view, with what is drawn over a board photo.
        /// </summary>
        internal ImageView Picture => _image;

        /// <summary>
        /// The edit drags on the board photo in view.
        /// </summary>
        internal PhotoEdit PhotoEdits => _photoEdit;

        // The Chips button: every chip box drawn, or only the one under the pointer and the one picked.
        private void OnChipsToggled(object? sender, RoutedEventArgs e)
        {
            ShowMarksOrNot();
            _image.InvalidateVisual();
        }

        // Whether the picture view draws its boxes and marks: with the Chips switch on, and always
        // while a check is open on the picture in view, as the desktop window does (the picture
        // view draws the marks of a check only with this on; without it the stored chips and
        // boxes were in the list and not on the picture).
        private void ShowMarksOrNot()
        {
            _image.ShowBoxes = _chips.IsChecked == true || (_photoCheckPanel != null && _shownPhoto != null)
                || (_pageCheckPanel != null && _shownSource > 0);
        }

        // The Corners button: the board's outline drawn on the photo, with where it came from.
        private void OnCornersToggled(object? sender, RoutedEventArgs e)
        {
            _image.ShowOutline = _corners.IsChecked == true;
            _image.InvalidateVisual();
            if (_corners.IsChecked == true && _cornersFrom.Length > 0)
                Status = _cornersFrom == PhotoBoard.Saved ? "Board outline on this photo: the corners saved with the card."
                    : _cornersFrom == PhotoBoard.Found ? "Board outline on this photo: found in the picture by the program, not saved with the card."
                    : "No board outline is saved for this photo and none was found in it: the whole picture is used.";
        }

        // The Fingers button: the gold fingers of the card edge drawn with their pins.
        private void OnFingersToggled(object? sender, RoutedEventArgs e)
        {
            _image.ShowFingers = _fingers.IsChecked == true;
            if (_fingers.IsChecked != true)
                _image.HotPin = -1;
            _image.InvalidateVisual();
            if (_fingers.IsChecked == true)
                Status = _photoFingers.Count.ToString(CultureInfo.InvariantCulture) + " gold fingers: point at one for its pin and signal, click to pick the signal.";
        }

        // The Grid button: the board's columns and rows drawn on the photo.
        private void OnGridToggled(object? sender, RoutedEventArgs e)
        {
            _image.ShowGrid = _grid.IsChecked == true;
            _image.InvalidateVisual();
            // Accept rows is there only while the grid is shown
            ShowEditButtons();
            if (_grid.IsChecked == true)
                Status = _rowsFrom.Length == 0 ? "Board grid: the rows saved with the card."
                    : "Board grid: this card has no rows saved. The rows marked with a question mark are " + _rowsFrom + ".";
        }

        // The pointer moved over the picture: the chip box under it is drawn and named.
        private void OnPhotoMoved(GridPoint p)
        {
            // a finger wins over a chip box when the fingers are shown (as in the desktop window)
            EdgeFinger? f = _fingers.IsChecked == true ? EdgeFingerMap.At(_photoFingers, p) : null;
            int hotPin = f?.Pin ?? -1;
            if (_image.HotPin != hotPin)
            {
                _image.HotPin = hotPin;
                if (f != null)
                {
                    _image.HotRef = null;
                    ToolTip.SetTip(_image, f.Label);
                    Status = f.Label;
                }
                _image.InvalidateVisual();
            }
            if (f != null)
                return;
            PcbBox? b = PcbOverlay.At(_photoBoxes, p);
            if (_image.HotRef == b?.Ref)
                return;
            _image.HotRef = b?.Ref;
            ToolTip.SetTip(_image, b?.Label);
            if (b != null)
                Status = b.Label;
            _image.InvalidateVisual();
        }

        // A click on the picture: the chip there is picked as a click on the drawing picks it (Details,
        // Back and Forward); a switch block shows in Details. The photo stays in view.
        private void OnPhotoClicked(GridPoint p)
        {
            // a finger with a signal of the card on it: that signal is picked and traced; the photo stays
            EdgeFinger? f = _fingers.IsChecked == true && _session != null ? EdgeFingerMap.At(_photoFingers, p) : null;
            if (f != null)
            {
                if (f.NetOwner != null)
                {
                    _session!.PickAndTrace(f.NetOwner);
                    _image.PickedNet = f.NetOwner;
                    _image.InvalidateVisual();
                }
                Status = f.Label;
                return;
            }
            // in the box check a click picks the smallest stored box under it
            if (_pageCheckPanel != null && _shownSource > 0)
            {
                _pageCheck.ClickAt(p.X, p.Y);
                return;
            }
            // in the chip check a click picks the stored chip under it
            if (_photoCheckPanel != null && _photoCheck.PickAt(p))
                return;
            PcbBox? b = PcbOverlay.At(_photoBoxes, p);
            if (b == null || _session == null)
                return;
            if (b.Owner.StartsWith(SideRows.SwitchOwner, StringComparison.Ordinal))
                ShowDetails(_session, b.Owner);
            else
                _session.PickChip(b.Owner);
            _image.PickedRef = b.Ref;
            _image.InvalidateVisual();
            Status = b.Label;
        }

        // Shows the drawing control and hides the picture view.
        private void ShowDrawing()
        {
            _image.IsVisible = false;
            _canvas.IsVisible = true;
            _shownSource = 0;
            _chips.IsEnabled = false;
            _corners.IsEnabled = false;
            _fingers.IsEnabled = false;
            _grid.IsEnabled = false;
            _wholeCard.IsEnabled = true;
            _up.IsEnabled = _session != null && _session.Editor.LevelPath.Count > 0 && !_session.WholeCard;
            // after the drawing control is visible again: the edit buttons belong to the drawing
            ShowEditButtons();
        }

        // The Fit button: the whole drawing, or the whole picture, in view.
        private void OnZoomIn(object? sender, RoutedEventArgs e) => ZoomBy(1.25);

        private void OnZoomOut(object? sender, RoutedEventArgs e) => ZoomBy(1 / 1.25);

        // Zooms what is in view about its middle, by the desktop program's step (its Zoom in and Zoom out).
        private void ZoomBy(double factor)
        {
            if (_image.IsVisible)
                _image.ZoomCentre(factor);
            else
                _canvas.ZoomAt(new Avalonia.Point(_canvas.Bounds.Width / 2, _canvas.Bounds.Height / 2), factor);
        }

        // Open file: the browser's own file picker, then the card is opened from the text read.
        private async void OnOpenFile(object? sender, RoutedEventArgs e)
        {
            TopLevel? top = TopLevel.GetTopLevel(this);
            if (top == null)
                return;
            try
            {
                IReadOnlyList<IStorageFile> files = await top.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
                {
                    Title = "Open a card file",
                    AllowMultiple = false,
                });
                if (files.Count == 0)
                    return;
                string text;
                await using (Stream stream = await files[0].OpenReadAsync())
                using (StreamReader reader = new(stream))
                    text = await reader.ReadToEndAsync();
                await OpenLocalCardAsync(files[0].Name, text);
            }
            catch (Exception ex) when (ex is IOException || ex is UnauthorizedAccessException)
            {
                Status = "The file could not be read: " + ex.Message;
            }
        }

        /// <summary>
        /// Opens a card from the text of a file on the reader's computer.
        /// </summary>
        /// <remarks>
        /// <para>
        /// A file named as one of the site's cards (what Download card hands over) takes that
        /// card's place for the rest of the visit, so its original pages and photos are fetched
        /// from the site as before. Any other file is opened without pictures: the page has no
        /// way to read the folder beside it. A file that is not a card leaves everything as it was.
        /// </para>
        /// </remarks>
        /// <param name="name">
        /// The file's name, without a folder.
        /// </param>
        /// <param name="text">
        /// The file's whole text.
        /// </param>
        /// <returns>
        /// A task that ends when the card is shown or refused.
        /// </returns>
        internal async Task OpenLocalCardAsync(string name, string text)
        {
            name = Path.GetFileName(name);
            string? relative = null;
            for (int i = 0; i < _allCards.Count && relative == null; i++)
            {
                if (string.Equals(Path.GetFileName(_allCards[i].File), name, StringComparison.OrdinalIgnoreCase))
                    relative = _allCards[i].File;
            }
            bool known = relative != null;
            relative ??= "local/" + name;
            string path = _root + "/sheets/" + relative;
            // what was there is put back when the file turns out not to be a card
            byte[]? before = File.Exists(path) ? File.ReadAllBytes(path) : null;
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            File.WriteAllText(path, text);
            try
            {
                await OpenCardAsync(relative);
                Status = name + " opened from this computer. " + (known
                    ? "It takes the place of the site's card of that name for this visit; its original pages and photos come from the site."
                    : "It is not one of the site's cards, so its original pages and photos are not here.");
            }
            catch (Exception ex) when (ex is NetlistException || ex is SheetEditException || ex is IOException || ex is ArgumentException || ex is System.Text.Json.JsonException)
            {
                if (before != null)
                    File.WriteAllBytes(path, before);
                else
                    File.Delete(path);
                Status = name + " could not be opened as a card: " + ex.Message;
            }
        }

        private void OnFit(object? sender, RoutedEventArgs e)
        {
            if (_image.IsVisible)
                _image.Fit();
            else
                _canvas.FitToWindow();
        }

        // What the drawing control's tool says (a pick, a refusal) goes to the status line.
        private void OnToolMessage(string message)
        {
            Status = message;
        }

        // Makes sure the file at a path under _root is in the in-memory files, fetching it from the
        // same place under data/ on the web server when it is not. Returns the file's size in bytes.
        //
        // card: the card the file belongs to, when it is one of a card's pictures. The page does not carry every
        // board photo (the ND-500 photos are left out of it: they would take it past the size a site may have).
        // A photo that is not on the page's own site and that the card places in the ND PCB catalogue
        // (photos[].catalogueFile) is fetched from the catalogue's web site instead. When that fails too, the
        // error names both places: nothing is shown in the photo's place.
        private async Task<long> FetchToFileAsync(string path, SheetSession? card = null)
        {
            if (File.Exists(path))
                return new FileInfo(path).Length;
            if (!path.StartsWith(_root + "/", StringComparison.Ordinal))
                throw new InvalidOperationException("The file " + path + " is outside the data this page can fetch.");
            byte[] bytes;
            try
            {
                bytes = await FetchAsync(path.Substring(_root.Length + 1));
            }
            catch (Exception ex) when (NotOnThisSite(ex) && CatalogueAddressOf(card, path) != null)
            {
                string address = CatalogueAddressOf(card, path)!;
                try
                {
                    bytes = await _data.FetchWebAsync(address);
                }
                catch (Exception web) when (web is HttpRequestException || web is IOException)
                {
                    throw new IOException("The photo " + Path.GetFileName(path) + " is not on this page, and it could not be fetched from the ND PCB catalogue's site ("
                        + address + "): " + web.Message, web);
                }
            }
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            File.WriteAllBytes(path, bytes);
            return bytes.Length;
        }

        // A fetch that failed because the file is not there (a web server's 404, a missing file in a test's folder),
        // not because the network or the server failed.
        private static bool NotOnThisSite(Exception ex)
            => ex is FileNotFoundException || ex is DirectoryNotFoundException
                || (ex is HttpRequestException http && http.StatusCode == System.Net.HttpStatusCode.NotFound);

        // The web address of a card's photo in the ND PCB catalogue, when the file at this path is a photo of the
        // card and the card says where it is in the catalogue; else null.
        private static string? CatalogueAddressOf(SheetSession? card, string path)
        {
            Netlist? n = card?.Editor.Root;
            for (int i = 0; n?.Photos != null && i < n.Photos.Count; i++)
            {
                if (n.Photos[i].CatalogueFile == null)
                    continue;
                string? at = card!.Editor.Files.PathOf(n.Photos[i].File);
                if (at != null && string.Equals(at.Replace('\\', '/'), path, StringComparison.Ordinal))
                    return PcbCatalogue.WebAddress(n.Photos[i].CatalogueFile!);
            }
            return null;
        }

        // Fetches one file of the page's data (data/ on the web server).
        private Task<byte[]> FetchAsync(string relative) => _data.FetchAsync(relative);

        // A time for the status line.
        private static string Ms(long ms) => ms.ToString(CultureInfo.InvariantCulture) + " ms";
    }
}

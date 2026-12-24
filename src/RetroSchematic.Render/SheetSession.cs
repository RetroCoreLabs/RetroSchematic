//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// What the trace tool makes of one drawing step.
    /// </summary>
    public enum TraceRole
    {
        /// <summary>
        /// Nothing is traced: draw as usual.
        /// </summary>
        None,

        /// <summary>
        /// Part of the traced signal (a wire, label, name or pin): drawn thick in the trace colour.
        /// </summary>
        Signal,

        /// <summary>
        /// The outline or label of a chip or gate the signal joins: drawn in the trace colour.
        /// </summary>
        Joined,

        /// <summary>
        /// Everything else: drawn faint.
        /// </summary>
        Dimmed,
    }

    /// <summary>
    /// One open sheet and what the user is looking at: the symbol style, what is shown, the drawing
    /// laid out for it, and the picked part, gate, signal or pin. Changes to the sheet go through
    /// <see cref="Editor"/>; the drawing is laid out again after each one. The desktop window only
    /// shows this object; every action is a method here or on the editor, so the command-line
    /// tool, the MCP tool and tests can do the same things.
    /// </summary>
    public sealed partial class SheetSession
    {
        private readonly LayoutOptions _options = new();
        private readonly Dictionary<string, SignalValue> _values = new(StringComparer.Ordinal);
        private readonly HashSet<string> _tracePins = new(StringComparer.Ordinal);
        private readonly HashSet<string> _traceOwners = new(StringComparer.Ordinal);

        // on the whole-card plane, a traced card signal: the owners of its signal inside each block
        // (net:BLOCK/KEY), lit with the wires between the frames
        private readonly HashSet<string> _traceNets = new(StringComparer.Ordinal);

        /// <summary>
        /// Called after the drawing was laid out again (new style, new options, or an edit).
        /// </summary>
        /// <param name="session">
        /// The session whose drawing changed.
        /// </param>
        public delegate void DrawingChangedHandler(SheetSession session);

        /// <summary>
        /// Called after the picked item changed; <paramref name="owner"/> is empty for none.
        /// </summary>
        /// <param name="session">
        /// The session whose pick changed.
        /// </param>
        /// <param name="owner">
        /// The new pick, or empty for none.
        /// </param>
        public delegate void SelectionChangedHandler(SheetSession session, string owner);

        /// <summary>
        /// The drawing was laid out again.
        /// </summary>
        public event DrawingChangedHandler? DrawingChanged;

        /// <summary>
        /// The picked item changed.
        /// </summary>
        public event SelectionChangedHandler? SelectionChanged;

        /// <summary>
        /// The traced signal changed (see <see cref="Trace"/>).
        /// </summary>
        public event DrawingChangedHandler? TraceChanged;

        /// <summary>
        /// Called when the simulator gave the signals new values (<see cref="SetValues"/>,
        /// <see cref="ClearValues"/>): only the colours changed, so only a repaint is needed.
        /// </summary>
        public event DrawingChangedHandler? ValuesChanged;

        /// <summary>
        /// Opens a sheet file, read-only. <paramref name="catalogFolder"/> is the catalogue's folder
        /// (the one holding <c>chips/</c>), used to show what a picked chip is, to list a gateless
        /// chip's pins and to place chips; null leaves that out.
        /// </summary>
        /// <param name="sheetPath">
        /// The sheet file.
        /// </param>
        /// <param name="style">
        /// The symbol set to start with.
        /// </param>
        /// <param name="catalogFolder">
        /// The catalogue folder (the one holding chips), or null.
        /// </param>
        public SheetSession(string sheetPath, SymbolStyle style, string? catalogFolder)
            : this(NetlistReader.ReadFile(sheetPath), sheetPath, style, catalogFolder)
        {
            // the source pages and photos: inside the zip for a .rsx, linked for a .rsc
            Editor.Files = SheetAttachments.Load(sheetPath);
            // a later save is refused if another program saved the file in the meantime
            Editor.OpenedFile = sheetPath;
        }

        /// <summary>
        /// Shows a sheet already in memory (a new design has no file yet), read-only.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="sheetPath">
        /// The file it came from or will be saved to, or null for a new design not saved yet.
        /// </param>
        /// <param name="style">
        /// The symbol set to start with.
        /// </param>
        /// <param name="catalogFolder">
        /// The catalogue folder (the one holding chips), or null.
        /// </param>
        public SheetSession(Netlist netlist, string? sheetPath, SymbolStyle style, string? catalogFolder)
        {
            SheetPath = sheetPath;
            Style = style;
            _options.Catalog = catalogFolder == null ? null : new ChipCatalog(catalogFolder);
            Editor = new SheetEditor(netlist, _options.Catalog);
            Editor.Changed += OnEdited;
            // the sheet's own display values win over the defaults (here: only the symbol
            // style given; the window passes its full defaults with SetDefaults)
            _defaults.Symbols = style;
            Display = DisplaySettings.Resolve(_defaults, Editor.Root.Display);
            Style = Display.Symbols;
            _options.NameStyle = Display.NameStyle;
            _options.ShowPinNumbers = Display.PinNumbers;
            _options.ShowBoardPositions = Display.BoardPositions;
            _options.ShowPortArrows = Display.PortArrows;
            _options.ShowBuses = Display.Buses;
            PlanPages();
            Drawing = SheetLayout.Build(netlist, Style, _options);
        }

        /// <summary>
        /// The sheet file, or null for a new design not saved yet.
        /// </summary>
        public string? SheetPath { get; private set; }

        /// <summary>
        /// The sheet's contents as they are now.
        /// </summary>
        public Netlist Netlist => Editor.Netlist;

        /// <summary>
        /// Every change to the sheet goes through this. It starts read-only.
        /// </summary>
        public SheetEditor Editor { get; }

        /// <summary>
        /// The symbol set in use.
        /// </summary>
        public SymbolStyle Style { get; private set; }

        /// <summary>
        /// True when pin numbers are drawn.
        /// </summary>
        public bool ShowPinNumbers => _options.ShowPinNumbers;

        /// <summary>
        /// True when the board position is written on each part label.
        /// </summary>
        public bool ShowBoardPositions => _options.ShowBoardPositions;

        /// <summary>
        /// True when block port pins carry direction arrows.
        /// </summary>
        public bool ShowPortArrows => _options.ShowPortArrows;

        /// <summary>
        /// True when the sheet's buses are drawn (see <see cref="LayoutOptions.ShowBuses"/>).
        /// </summary>
        public bool ShowBuses => _options.ShowBuses;

        /// <summary>
        /// How signal names are written on the sheet and in every text about it.
        /// </summary>
        public SignalNameStyle NameStyle => _options.NameStyle;

        /// <summary>
        /// Changes how signal names are written and draws the sheet again. Display only.
        /// </summary>
        /// <param name="style">
        /// The style.
        /// </param>
        public void SetNameStyle(SignalNameStyle style)
        {
            if (style == _options.NameStyle)
                return;
            _options.NameStyle = style;
            Relayout();
        }

        /// <summary>
        /// A signal's name on one line of text, in the chosen style.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        public string NameOf(Net net) => SignalNames.Line(net, _options.NameStyle);

        /// <summary>
        /// The traced signal's name in the chosen style, or empty when nothing is traced.
        /// </summary>
        public string TracedName
        {
            get
            {
                Net? n = Traced.Length == 0 ? null : Editor.FindNetByKey(Traced);
                return n == null ? Traced : NameOf(n);
            }
        }

        /// <summary>
        /// The laid-out drawing for <see cref="Style"/>.
        /// </summary>
        public SchematicDrawing Drawing { get; private set; }

        /// <summary>
        /// The picked item ("part:11D", "gate:11D/1", "net:BD0", "pin:11D.3"), or empty.
        /// </summary>
        public string Selected { get; private set; } = "";

        /// <summary>
        /// The signal the trace tool shows, or empty for none.
        /// </summary>
        public string Traced { get; private set; } = "";

        /// <summary>
        /// Changes the symbol set and lays the sheet out again. The picked item stays picked.
        /// </summary>
        /// <param name="style">
        /// The symbol set to use.
        /// </param>
        public void SetStyle(SymbolStyle style)
        {
            if (style == Style)
                return;
            Style = style;
            Relayout();
        }

        /// <summary>
        /// Shows or hides the pin numbers.
        /// </summary>
        /// <param name="show">
        /// True to show them.
        /// </param>
        public void SetShowPinNumbers(bool show)
        {
            if (show == _options.ShowPinNumbers)
                return;
            _options.ShowPinNumbers = show;
            Relayout();
        }

        /// <summary>
        /// Shows or hides the board positions on the part labels.
        /// </summary>
        /// <param name="show">
        /// True to show them.
        /// </param>
        public void SetShowBoardPositions(bool show)
        {
            if (show == _options.ShowBoardPositions)
                return;
            _options.ShowBoardPositions = show;
            Relayout();
        }

        /// <summary>
        /// Shows or hides the sheet's buses; hidden, every member is drawn on its own. Display
        /// only: the sheet and its file keep their buses.
        /// </summary>
        /// <param name="show">
        /// True to draw the buses.
        /// </param>
        public void SetShowBuses(bool show)
        {
            if (show == _options.ShowBuses)
                return;
            _options.ShowBuses = show;
            Relayout();
        }

        /// <summary>
        /// Shows or hides the direction arrows on block port pins.
        /// </summary>
        /// <param name="show">
        /// True to show them.
        /// </param>
        public void SetShowPortArrows(bool show)
        {
            if (show == _options.ShowPortArrows)
                return;
            _options.ShowPortArrows = show;
            Relayout();
        }

        /// <summary>
        /// True when the ports that carry only supply lines are drawn on instance boxes and on
        /// the whole-card plane (see <see cref="LayoutOptions.ShowSupplyPorts"/>).
        /// </summary>
        public bool ShowSupplyPorts => _options.ShowSupplyPorts;

        /// <summary>
        /// Shows or hides the supply ports in the drawing (see
        /// <see cref="LayoutOptions.ShowSupplyPorts"/>). The sheet is not changed.
        /// </summary>
        /// <param name="show">
        /// True to draw them.
        /// </param>
        public void SetShowSupplyPorts(bool show)
        {
            if (show == _options.ShowSupplyPorts)
                return;
            _options.ShowSupplyPorts = show;
            Relayout();
        }

        /// <summary>
        /// Saves the sheet (see <see cref="SheetEditor.Save"/>) and remembers the file for the next save.
        /// </summary>
        /// <param name="path">
        /// The file to write.
        /// </param>
        public void SaveAs(string path)
        {
            Editor.Save(path);
            SheetPath = path;
        }

        /// <summary>
        /// Traces the signal under a point: a wire, a net-label diamond, a signal name or a pin.
        /// Anything else (empty paper, a chip) clears the trace.
        /// </summary>
        /// <param name="x">
        /// Point X in drawing units.
        /// </param>
        /// <param name="y">
        /// Point Y in drawing units.
        /// </param>
        public void TraceAt(double x, double y)
        {
            string hit = Drawing.HitTest(x, y);
            // a click on an off-page marker follows the signal to its next page
            if (hit.StartsWith(SheetLayout.OffPageOwner, StringComparison.Ordinal))
                Select(hit);
            else
                TraceOwner(hit);
        }

        /// <summary>
        /// Shows one whole signal: its wires, labels and pins lit, the chips and gates it joins
        /// outlined, everything else dimmed. Empty (or an unknown name) clears the trace.
        /// </summary>
        /// <param name="net">
        /// The signal's name, or empty.
        /// </param>
        public void Trace(string net)
        {
            _tracePins.Clear();
            _traceOwners.Clear();
            _traceNets.Clear();
            _place = -1;
            // on the whole-card plane a card signal (the owner of the wires between the frames)
            // is traced in every block it reaches through a port
            CardSignal? card = CardSignalOf(net);
            if (card != null)
            {
                Traced = net;
                for (int e = 0; e < card.Ends.Count; e++)
                {
                    CardPortEnd end = card.Ends[e];
                    string prefix = end.Block + "/";
                    SheetEditor inside = LevelOfName(prefix + SheetLayout.NetKey(end.Inner), out _, out _);
                    _tracePins.Add(end.Key);
                    _traceNets.Add("net:" + prefix + SheetLayout.NetKey(end.Inner));
                    TracePins(inside.Netlist, end.Inner, prefix);
                }
                TraceChanged?.Invoke(this);
                return;
            }
            // on the whole-card plane the key carries its block (LO_SCSI/BD~00_0); every pin and
            // owner traced then carries the same block, as the plane's steps do
            SheetEditor ed = LevelOfName(net, out string local, out string prefixOf);
            Netlist level = ed.Netlist;
            Net? n = local.Length == 0 ? null : ed.FindNetByKey(local);
            Traced = n == null ? "" : prefixOf + SheetLayout.NetKey(n);
            if (n != null)
            {
                string prefix = prefixOf;
                TracePins(level, n, prefix);
                BusLine? onBus = ed.BusOf(n);
                if (onBus != null)
                    _traceOwners.Add("bus:" + prefix + onBus.Name);
                // the instance ports it goes through to the blocks below
                for (int i = 0; level.Instances != null && i < level.Instances.Count; i++)
                {
                    BlockInstance inst = level.Instances[i];
                    for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
                    {
                        List<SignalRef> nets = inst.Connections[c].Nets;
                        for (int k = 0; k < nets.Count; k++)
                        {
                            if (NetlistReader.FindNet(level.Nets, nets[k]) != n)
                                continue;
                            _tracePins.Add(prefix + SheetLayout.PortEnd(inst.Name, inst.Connections[c].Port));
                            _traceOwners.Add("inst:" + prefix + inst.Name);
                            _traceOwners.Add("port:" + prefix + inst.Name + ":" + inst.Connections[c].Port);
                        }
                    }
                }
            }
            TraceChanged?.Invoke(this);
        }

        // the pins of a traced signal on one level, with the parts and gates they belong to, each
        // name with the prefix in front (a block and a slash on the whole-card plane)
        private void TracePins(Netlist level, Net n, string prefix)
        {
            for (int i = 0; i < n.Pins.Count; i++)
            {
                string at = n.Pins[i].At;
                _tracePins.Add(prefix + at);
                string part = n.Pins[i].PartRef;
                _traceOwners.Add("part:" + prefix + part);
                int pin = n.Pins[i].Pin;
                for (int g = 0; g < level.Gates.Count; g++)
                {
                    Gate gate = level.Gates[g];
                    if (gate.Part == part && (gate.Output == pin || gate.Inputs.Contains(pin)))
                        _traceOwners.Add("gate:" + prefix + gate.Id);
                }
            }
        }

        /// <summary>
        /// What the trace makes of a drawing step.
        /// </summary>
        /// <param name="item">
        /// A drawing step.
        /// </param>
        /// <returns>
        /// <see cref="TraceRole.None"/> when nothing is traced.
        /// </returns>
        public TraceRole TraceOf(DrawItem item)
        {
            if (Traced.Length == 0)
                return TraceRole.None;
            if (item.Owner == "net:" + Traced || _traceNets.Contains(item.Owner))
                return TraceRole.Signal;
            if (item.Owner.StartsWith("pin:", StringComparison.Ordinal) && _tracePins.Contains(item.Owner.Substring(4)))
                return TraceRole.Signal;
            if (item.Owner.StartsWith("port:", StringComparison.Ordinal) && _traceOwners.Contains(item.Owner))
                return TraceRole.Signal;
            // the bus line the signal runs along: shown, so the way to the other entries is seen
            if (item.Owner.StartsWith("bus:", StringComparison.Ordinal) && _traceOwners.Contains(item.Owner))
                return TraceRole.Joined;
            if ((item.Role == DrawRole.Symbol || item.Role == DrawRole.PartOutline || item.Role == DrawRole.PartLabel) && _traceOwners.Contains(item.Owner))
                return TraceRole.Joined;
            return TraceRole.Dimmed;
        }

        /// <summary>
        /// Every level the traced signal reaches through block ports (U2/BD3), the level shown
        /// first; empty when nothing is traced.
        /// </summary>
        /// <returns>
        /// The names.
        /// </returns>
        public List<string> TracedLevels()
        {
            SheetEditor ed = LevelOfName(Traced, out string local, out _);
            Net? n = local.Length == 0 ? null : ed.FindNetByKey(local);
            return n == null ? new List<string>() : Hierarchy.Reach(ed.Root, ed.LevelPath, n);
        }

        /// <summary>
        /// The pins of the traced signal, in the file's order, for the side panel.
        /// </summary>
        /// <returns>
        /// The pins (11D.3), or an empty list.
        /// </returns>
        public List<string> TracedPins()
        {
            List<string> list = new();
            // a card signal on the whole-card plane: its pins in every block it reaches
            CardSignal? card = CardSignalOf(Traced);
            for (int e = 0; card != null && e < card.Ends.Count; e++)
            {
                List<PinReference> pins = card.Ends[e].Inner.Pins;
                for (int i = 0; i < pins.Count; i++)
                    list.Add(card.Ends[e].Block + "/" + pins[i].At);
            }
            if (card != null)
                return list;
            // on the whole-card plane the pins carry the block, as the plane's pin points do
            SheetEditor ed = LevelOfName(Traced, out string local, out string prefix);
            Net? n = local.Length == 0 ? null : ed.FindNetByKey(local);
            if (n != null)
            {
                for (int i = 0; i < n.Pins.Count; i++)
                    list.Add(prefix + n.Pins[i].At);
            }
            return list;
        }

        /// <summary>
        /// Fixes a signal's wire, as it is drawn now, into the sheet's layout section (see
        /// <see cref="SheetEditor.SetWirePath"/>).
        /// </summary>
        /// <param name="net">
        /// The signal's key on the drawing (<see cref="SheetLayout.NetKey"/>: BD15_0), or a name
        /// that only one signal has.
        /// </param>
        public void FixWire(string net)
        {
            Net? n = null;
            for (int i = 0; i < Netlist.Nets.Count && n == null; i++)
            {
                if (SheetLayout.NetKey(Netlist.Nets[i]) == net)
                    n = Netlist.Nets[i];
            }
            n ??= Editor.FindNet(net) ?? throw new SheetEditException($"There is no signal {net}.");
            if (!Drawing.WireBranches.TryGetValue(SheetLayout.NetKey(n), out List<List<DrawPoint>>? branches))
                throw new SheetEditException($"Signal {net} has no wire on the drawing (it is shown with labels).");
            List<List<Point>> mm = new();
            for (int b = 0; b < branches.Count; b++)
            {
                List<Point> pts = new();
                for (int i = 0; i < branches[b].Count; i++)
                    pts.Add(new Point { X = SheetLayout.XToMm(Drawing, branches[b][i].X), Y = SheetLayout.ToMm(branches[b][i].Y) });
                mm.Add(pts);
            }
            Editor.SetWirePath(n.Name, mm, n.Active == ActiveLevel.None ? null : n.Active);
        }

        /// <summary>
        /// Slides one straight piece of a signal's laid wire sideways (see
        /// <see cref="WireStretch.MovePiece"/>) and keeps the result as the signal's fixed path, in
        /// one undo step. A routed wire becomes fixed this way. A result the layout would not keep
        /// (it runs through a chip, a label or along another wire) is taken back: nothing changes.
        /// </summary>
        /// <param name="net">
        /// The signal's key, as in <see cref="SchematicDrawing.WireBranches"/>.
        /// </param>
        /// <param name="branch">
        /// The branch of the laid wire.
        /// </param>
        /// <param name="piece">
        /// The piece in that branch.
        /// </param>
        /// <param name="step">
        /// How far across the piece, in whole mm: down or right is more than 0.
        /// </param>
        /// <exception cref="SheetEditException">
        /// No such signal or wire, or the layout refuses the new path (the message says why).
        /// </exception>
        public void MoveWirePiece(string net, int branch, int piece, double step)
        {
            Net? n = null;
            for (int i = 0; i < Netlist.Nets.Count && n == null; i++)
            {
                if (SheetLayout.NetKey(Netlist.Nets[i]) == net)
                    n = Netlist.Nets[i];
            }
            if (n == null)
                throw new SheetEditException($"There is no signal {net}.");
            if (!Drawing.WireBranches.TryGetValue(net, out List<List<DrawPoint>>? branches))
                throw new SheetEditException($"Signal {net} has no wire on the drawing (it is shown with labels).");
            List<List<Point>> mm = new();
            for (int b = 0; b < branches.Count; b++)
            {
                List<Point> pts = new();
                for (int i = 0; i < branches[b].Count; i++)
                    pts.Add(new Point { X = SheetLayout.XToMm(Drawing, branches[b][i].X), Y = SheetLayout.ToMm(branches[b][i].Y) });
                mm.Add(pts);
            }
            try
            {
                WireStretch.MovePiece(mm, branch, piece, step);
            }
            catch (ArgumentException e)
            {
                throw new SheetEditException(e.Message);
            }
            Editor.SetWirePath(n.Name, mm, n.Active == ActiveLevel.None ? null : n.Active);
            // the drawing is laid out again on the change: a path it did not keep is taken back
            if (!Drawing.KeptWires.Contains(net))
            {
                string why = "";
                for (int i = 0; i < Drawing.RerouteReasons.Count; i++)
                {
                    if (Drawing.RerouteReasons[i].StartsWith(net + ": ", StringComparison.Ordinal))
                        why = Drawing.RerouteReasons[i].Substring(net.Length + 2);
                }
                Editor.TakeBack();
                throw new SheetEditException("That wire cannot go there" + (why.Length > 0 ? ": " + why : "") + ". Nothing was changed.");
            }
        }

        /// <summary>
        /// Where a pin is drawn: the middle of its pin line, for centring the view on it.
        /// </summary>
        /// <param name="at">
        /// The pin (11D.3).
        /// </param>
        /// <param name="x">
        /// The pin's X in drawing units, 0 when it is not drawn.
        /// </param>
        /// <param name="y">
        /// The pin's Y in drawing units, 0 when it is not drawn.
        /// </param>
        /// <returns>
        /// False when the pin is not drawn on this sheet (a backplane pin, or no such pin).
        /// </returns>
        public bool PinPoint(string at, out double x, out double y)
        {
            string owner = "pin:" + at;
            for (int i = 0; i < Drawing.Items.Count; i++)
            {
                if (Drawing.Items[i].Owner == owner)
                {
                    SchematicDrawing.Bounds(Drawing.Items[i], out double l, out double t, out double r, out double b);
                    x = (l + r) / 2;
                    y = (t + b) / 2;
                    return true;
                }
            }
            x = 0;
            y = 0;
            return false;
        }

        /// <summary>
        /// Gives a signal a simulated value; the window then draws its wires, labels and names in
        /// that value's colour. <see cref="SignalValue.NotSimulated"/> takes the value away.
        /// </summary>
        /// <param name="net">
        /// The signal's name.
        /// </param>
        /// <param name="value">
        /// Its value.
        /// </param>
        public void SetValue(string net, SignalValue value)
        {
            // kept by the signal's key, so two signals of the same name keep their own values
            Net? n = Editor.FindNetByKey(net);
            string key = n == null ? net : SheetLayout.NetKey(n);
            if (value == SignalValue.NotSimulated)
                _values.Remove(key);
            else
                _values[key] = value;
            DrawingChanged?.Invoke(this);
        }

        /// <summary>
        /// Gives many signals their simulated values at once and redraws once (the simulator's
        /// step). Signals not in the lists keep what they had.
        /// </summary>
        /// <param name="nets">
        /// The signals' keys (NAME, NAME_1, NAME_0).
        /// </param>
        /// <param name="values">
        /// Their values, in the same order.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The two lists are not the same length.
        /// </exception>
        public void SetValues(IReadOnlyList<string> nets, IReadOnlyList<SignalValue> values)
        {
            if (nets.Count != values.Count)
                throw new ArgumentException("One value per signal is needed.", nameof(values));
            for (int i = 0; i < nets.Count; i++)
            {
                if (values[i] == SignalValue.NotSimulated)
                    _values.Remove(nets[i]);
                else
                    _values[nets[i]] = values[i];
            }
            ValuesChanged?.Invoke(this);
        }

        /// <summary>
        /// Takes every simulated value away; the drawing goes back to its own colours.
        /// </summary>
        public void ClearValues()
        {
            if (_values.Count == 0)
                return;
            _values.Clear();
            ValuesChanged?.Invoke(this);
        }

        /// <summary>
        /// The simulated value of a signal, <see cref="SignalValue.NotSimulated"/> when it has none.
        /// </summary>
        /// <param name="net">
        /// The signal's name.
        /// </param>
        /// <returns>
        /// Its value.
        /// </returns>
        public SignalValue ValueOf(string net)
        {
            Net? n = Editor.FindNetByKey(net);
            return _values.TryGetValue(n == null ? net : SheetLayout.NetKey(n), out SignalValue v) ? v : SignalValue.NotSimulated;
        }

        /// <summary>
        /// The value an item shows: its signal's value for a wire, a net label or a signal name,
        /// and <see cref="SignalValue.NotSimulated"/> for everything else (chips, gates, pins).
        /// </summary>
        /// <param name="item">
        /// A drawing step.
        /// </param>
        /// <returns>
        /// The value to colour it by.
        /// </returns>
        public SignalValue ValueOf(DrawItem item)
        {
            if (_values.Count == 0 || !item.Owner.StartsWith("net:", StringComparison.Ordinal))
                return SignalValue.NotSimulated;
            if (item.Role != DrawRole.Wire && item.Role != DrawRole.NetLabel && item.Role != DrawRole.SignalName && item.Role != DrawRole.PinLine)
                return SignalValue.NotSimulated;
            return ValueOf(item.Owner.Substring(4));
        }

        /// <summary>
        /// Picks whatever lies under a point of the drawing (nothing picks nothing).
        /// </summary>
        /// <param name="x">
        /// Point X in drawing units.
        /// </param>
        /// <param name="y">
        /// Point Y in drawing units.
        /// </param>
        public void PickAt(double x, double y) => Select(Drawing.HitTest(x, y));

        /// <summary>
        /// Picks an item by owner name ("part:11D"); empty clears the pick.
        /// </summary>
        /// <param name="owner">
        /// The item to pick, such as part:11D, or empty for none.
        /// </param>
        public void Select(string owner)
        {
            // an off-page marker is a way to another page: go there and pick the signal
            if (owner.StartsWith(SheetLayout.OffPageOwner, StringComparison.Ordinal))
            {
                if (FollowOffPage(owner.Substring(SheetLayout.OffPageOwner.Length)))
                    return;
                owner = "net:" + owner.Substring(SheetLayout.OffPageOwner.Length);
            }
            // a frame's corner switch on the whole-card plane shows or hides that block
            if (owner.StartsWith(CardPlane.SwitchOwner, StringComparison.Ordinal))
            {
                string block = owner.Substring(CardPlane.SwitchOwner.Length);
                SetBlockShown(block, HiddenBlocks.Contains(block));
                return;
            }
            if (owner == Selected)
                return;
            Selected = owner;
            SelectionChanged?.Invoke(this, owner);
        }

        /// <summary>
        /// True if an item belongs to the picked thing. Picking a signal lights its names, its
        /// wires and the dots of its pins; picking a gate lights the gate; picking a part lights the
        /// part and its gates.
        /// </summary>
        /// <param name="item">
        /// A drawing step.
        /// </param>
        /// <returns>
        /// True if the step belongs to the picked item.
        /// </returns>
        public bool IsLit(DrawItem item)
        {
            // everything in the group picked with Ctrl-click or a dragged box
            if (IsPicked(item))
                return true;
            if (Selected.Length == 0 || item.Owner.Length == 0)
                return false;
            if (item.Owner == Selected)
                return true;
            // a gate belongs to its part: "gate:11D/1" is lit when "part:11D" is picked
            if (Selected.StartsWith("part:", StringComparison.Ordinal) && item.Owner.StartsWith("gate:", StringComparison.Ordinal))
                return OwnerStartsWithPart(item.Owner, 5, Selected.Substring(5), '/');
            // a picked bus lights its members' wires and names; on the whole-card plane both
            // names carry their block, so a step from another block never matches
            if (Selected.StartsWith("bus:", StringComparison.Ordinal) && item.Owner.StartsWith("net:", StringComparison.Ordinal))
            {
                SheetEditor ed = LevelOf(item.Owner, out string local, out string prefix);
                Net? member = ed.FindNetByKey(local.Substring(4));
                BusLine? bus = member == null ? null : ed.BusOf(member);
                return bus != null && Selected == "bus:" + prefix + bus.Name;
            }
            // a pin belongs to the picked signal when the signal joins it
            if (Selected.StartsWith("net:", StringComparison.Ordinal) && item.Owner.StartsWith("pin:", StringComparison.Ordinal))
            {
                SheetEditor ed = LevelOf(item.Owner, out string local, out string prefix);
                Net? net = ed.NetOf(local.Substring(4));
                return net != null && Selected == "net:" + prefix + SheetLayout.NetKey(net);
            }
            return false;
        }

        /// <summary>
        /// Every part, signal and pin whose name contains the text (case does not matter): parts
        /// by reference or type, signals by name, pins written as 11D.3. Parts first, then signals,
        /// then pins, each in sheet order.
        /// </summary>
        /// <param name="text">
        /// What to look for.
        /// </param>
        /// <returns>
        /// The owner names found ("part:11D", "net:BD0", "pin:11D.3").
        /// </returns>
        public List<string> Search(string text)
        {
            List<string> found = new();
            string t = text.Trim();
            if (t.Length == 0)
                return found;
            // the whole-card plane shows every block: search them all, each result with its block
            if (WholeCard)
                return SearchPlane(t);
            Netlist n = Netlist;
            for (int i = 0; i < n.Parts.Count; i++)
            {
                if (Has(n.Parts[i].Ref, t) || Has(n.Parts[i].Type, t))
                    found.Add("part:" + n.Parts[i].Ref);
            }
            // a signal typed in any name style: /NAME, ~NAME, NAME_0, NAME_1 or plain NAME
            ActiveLevel? level = SignalNames.Parse(t, out string bare);
            for (int i = 0; i < n.Nets.Count; i++)
            {
                if (Has(n.Nets[i].Name, bare) && (level == null || n.Nets[i].Active == level))
                    found.Add("net:" + SheetLayout.NetKey(n.Nets[i]));
            }
            // only text with a dot looks for pins, else "1" would list every pin 1
            if (t.IndexOf('.') >= 0)
            {
                for (int i = 0; i < n.Nets.Count; i++)
                {
                    List<PinReference> pins = n.Nets[i].Pins;
                    for (int j = 0; j < pins.Count; j++)
                    {
                        if (Has(pins[j].At, t))
                            found.Add("pin:" + pins[j].At);
                    }
                }
            }
            return found;
        }

        /// <summary>
        /// Plain-text description of the picked item, for the side panel: what it is, how sure
        /// the reading is, and where it connects. Empty when nothing is picked.
        /// </summary>
        /// <returns>
        /// The description, one fact per line.
        /// </returns>
        public string Describe()
        {
            // on the whole-card plane a pick carries its block: look it up in that block
            SheetEditor ed = LevelOf(Selected, out string sel, out _);
            if (sel.StartsWith("part:", StringComparison.Ordinal))
                return DescribePart(ed, sel.Substring(5));
            if (sel.StartsWith("gate:", StringComparison.Ordinal))
                return DescribeGate(ed, sel.Substring(5));
            if (sel.StartsWith("net:", StringComparison.Ordinal))
                return DescribeNet(Selected.Substring(4));
            if (sel.StartsWith("pin:", StringComparison.Ordinal))
                return DescribePin(ed, sel.Substring(4));
            if (sel.StartsWith("bus:", StringComparison.Ordinal))
                return DescribeBus(ed, sel.Substring(4));
            if (sel.StartsWith("inst:", StringComparison.Ordinal))
                return DescribeInstance(ed, sel.Substring(5));
            if (sel.StartsWith("conn:", StringComparison.Ordinal))
                return DescribeConnector(ed, ConnectorBox.ConnectorOf(sel.Substring(5)));
            if (sel.StartsWith("port:", StringComparison.Ordinal))
            {
                int colon = sel.IndexOf(':', 5);
                return colon < 0 ? "" : DescribeInstance(ed, sel.Substring(5, colon - 5));
            }
            return "";
        }

        /// <summary>
        /// The facts of a part on the level shown, for the Details panel.
        /// </summary>
        /// <param name="reference">
        /// The board position.
        /// </param>
        /// <returns>
        /// The facts, or null.
        /// </returns>
        public PartInfo? PartInfoOf(string reference)
        {
            // on the whole-card plane the reference carries its block (LO_SCSI/14D)
            SheetEditor ed = LevelOfName(reference, out string local, out _);
            return PartInfo.Of(ed, local, NameStyle);
        }

        /// <summary>
        /// Everything known about a signal on the level shown: what the file says, what the bus
        /// catalogue says (never over the sheet's own description) and what follows from the
        /// chip catalogue.
        /// </summary>
        /// <param name="key">
        /// The signal's key, such as IOXE_0.
        /// </param>
        /// <returns>
        /// The facts, or null when there is no such signal.
        /// </returns>
        public SignalInfo? SignalInfoOf(string key)
        {
            // on the whole-card plane the key carries its block (LO_SCSI/BD~00_0)
            SheetEditor ed = LevelOfName(key, out string local, out string prefix);
            Net? n = ed.FindNetByKey(local);
            if (n == null)
                return null;
            SignalInfo info = SignalInfo.Of(ed, n, NameStyle, BusSignals);
            // the drawn pages it is on (a card with pages); the plane has no pages
            if (prefix.Length == 0)
                info.Pages.AddRange(PagesOfSignal(key));
            return info;
        }

        /// <summary>
        /// The hover text for an item of the drawing: for anything of a signal (wire, label, pin)
        /// its name, the first line of its description, its drive and driving pin; for a chip pin
        /// whose chip file says what the pin does, a line with that text too; else null.
        /// </summary>
        /// <param name="owner">
        /// The owner of the item under the pointer.
        /// </param>
        /// <returns>
        /// The text, or null.
        /// </returns>
        public string? TooltipAt(string owner)
        {
            string key = owner.Length == 0 ? "" : SignalAt(owner);
            string? signal = key.Length == 0 ? null : SignalInfoOf(key)?.Tooltip();
            string pin = owner.Length == 0 ? "" : PinTextAt(owner);
            if (pin.Length == 0)
                return signal;
            return signal == null ? pin : signal + "\n" + pin;
        }

        /// <summary>
        /// For a chip pin, the pin and what it does from the chip file: <c>13C.1 1G: strobe ...</c>;
        /// empty for anything else and for a pin whose file says nothing.
        /// </summary>
        /// <param name="owner">
        /// The owner of the item under the pointer.
        /// </param>
        /// <returns>
        /// The line, or empty.
        /// </returns>
        public string PinTextAt(string owner)
        {
            SheetEditor ed = LevelOf(owner, out string local, out _);
            if (!local.StartsWith("pin:", StringComparison.Ordinal))
                return "";
            string at = local.Substring(4);
            int dot = at.LastIndexOf('.');
            if (at.IndexOf(':') >= 0 || dot <= 0
                || !int.TryParse(at.AsSpan(dot + 1), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out int number))
                return "";
            Part? part = ed.FindPart(at.Substring(0, dot));
            ChipInfo? chip = part == null ? null : ed.Catalog?.Get(part.Type);
            for (int i = 0; chip != null && i < chip.Pins.Count; i++)
            {
                ChipPin p = chip.Pins[i];
                if (p.Number == number && p.Text.Length > 0)
                    return at + " " + SignalNames.PinLine(p, NameStyle) + ": " + p.Text;
            }
            return "";
        }

        /// <summary>
        /// Sets a signal's description, its source and its notes (edit mode; undoable).
        /// </summary>
        /// <param name="key">
        /// The signal's key.
        /// </param>
        /// <param name="description">
        /// What it does, or empty.
        /// </param>
        /// <param name="source">
        /// Where that comes from, or null.
        /// </param>
        /// <param name="note">
        /// Notes, or empty.
        /// </param>
        /// <param name="functionTags">
        /// The function tags as typed in the window, split by commas (interrupt, status); empty
        /// removes them, null leaves them as they are.
        /// </param>
        public void SetSignalInfo(string key, string? description, DescriptionSource? source, string? note, string? functionTags = null)
            => Editor.SetNetInfo(key, description, source, note, functionTags == null ? null : SplitTags(functionTags));

        /// <summary>
        /// Splits function tags typed as one line ("interrupt, status") into the tags, trimmed,
        /// with empty ones and repeats left out.
        /// </summary>
        /// <param name="text">
        /// The typed line.
        /// </param>
        /// <returns>
        /// The tags in the order typed; empty when there are none.
        /// </returns>
        public static List<string> SplitTags(string text)
        {
            List<string> tags = new();
            string[] parts = text.Split(',');
            for (int i = 0; i < parts.Length; i++)
            {
                string t = parts[i].Trim();
                if (t.Length > 0 && !tags.Contains(t))
                    tags.Add(t);
            }
            return tags;
        }

        /// <summary>
        /// A signal's function tags as one line for the window's field ("interrupt, status").
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// The tags joined by commas; empty when it has none.
        /// </returns>
        public static string TagsLine(Net net) => net.Function == null ? "" : string.Join(", ", net.Function);

        /// <summary>
        /// The members of a bus, each as its name in the chosen style (/BD15 or BD15_0), for the
        /// "Bus members" panel. A name is for reading; to change a member use its key from
        /// <see cref="BusMemberKeys"/>, which lists the same members in the same order.
        /// </summary>
        /// <param name="name">
        /// The bus.
        /// </param>
        /// <returns>
        /// The member names, or an empty list for no such bus.
        /// </returns>
        public List<string> BusMembers(string name)
        {
            List<string> list = new();
            SheetEditor ed = LevelOfName(name, out string local, out _);
            BusLine? bus = ed.FindBus(local);
            for (int i = 0; bus != null && i < bus.Members.Count; i++)
            {
                Net? n = SheetLayout.FindMember(ed.Netlist, bus.Members[i]);
                list.Add(n == null ? bus.Members[i].Net + " (not on the sheet)" : NameOf(n));
            }
            return list;
        }

        /// <summary>
        /// The members of a bus as their keys (BD15_0), in the order of <see cref="BusMembers"/>:
        /// what <see cref="SheetEditor.RemoveBusMember"/> takes. A member whose signal is not on
        /// the sheet is given by the name the bus holds for it.
        /// </summary>
        /// <param name="name">
        /// The bus.
        /// </param>
        /// <returns>
        /// The member keys, or an empty list for no such bus.
        /// </returns>
        public List<string> BusMemberKeys(string name)
        {
            List<string> list = new();
            SheetEditor ed = LevelOfName(name, out string local, out _);
            BusLine? bus = ed.FindBus(local);
            for (int i = 0; bus != null && i < bus.Members.Count; i++)
            {
                Net? n = SheetLayout.FindMember(ed.Netlist, bus.Members[i]);
                list.Add(n == null ? bus.Members[i].Net : SheetLayout.NetKey(n));
            }
            return list;
        }

        /// <summary>
        /// Every signal's key (BD15_0) whose name contains the filter (case does not matter), in
        /// sheet order, for the New bus dialog.
        /// </summary>
        /// <param name="filter">
        /// The text to look for; empty lists every signal.
        /// </param>
        /// <returns>
        /// The keys.
        /// </returns>
        public List<string> SignalKeys(string filter)
        {
            List<string> list = new();
            string f = filter.Trim();
            for (int i = 0; i < Netlist.Nets.Count; i++)
            {
                string key = SheetLayout.NetKey(Netlist.Nets[i]);
                if (f.Length == 0 || Has(key, f))
                    list.Add(key);
            }
            return list;
        }

        private static bool Has(string value, string text) => value.Contains(text, StringComparison.OrdinalIgnoreCase);

        private static bool OwnerStartsWithPart(string owner, int start, string part, char separator)
            => owner.Length > start + part.Length && owner[start + part.Length] == separator
                && string.CompareOrdinal(owner, start, part, 0, part.Length) == 0;

        private void Relayout()
        {
            ResetPlaneLevels();
            if (WholeCard)
            {
                Drawing = CardPlane.Build(Editor.Root, Style, _options, HiddenBlocks, _planeCache);
                DrawingChanged?.Invoke(this);
                return;
            }
            PlanPages();
            Drawing = SheetLayout.Build(Netlist, Style, _options);
            DrawingChanged?.Invoke(this);
        }

        private void OnEdited(SheetEditor editor)
        {
            Relayout();
            if (Traced.Length > 0)
                Trace(Traced);
            // a pick that no longer exists (a deleted part) is dropped
            if (Selected.Length > 0 && Describe().Length == 0)
                Select("");
        }

        private string DescribePart(SheetEditor ed, string reference)
        {
            StringBuilder sb = new();
            Part? p = ed.FindPart(reference);
            if (p == null)
                return "";
            sb.Append("Part ").Append(p.Ref).Append(": ").Append(p.Type).Append('\n');
            if (!string.IsNullOrEmpty(p.Function))
                sb.Append(p.Function).Append('\n');
            sb.Append("Reading: ").Append(ConfidenceText(p.Confidence)).Append('\n');
            if (!string.IsNullOrEmpty(p.Note))
                sb.Append("Note: ").Append(p.Note).Append('\n');
            AppendSource(sb);
            ChipInfo? chip = _options.Catalog?.Get(p.Type);
            if (_options.Catalog != null)
            {
                if (chip == null)
                    sb.Append("Catalogue: no chip file for ").Append(p.Type).Append('\n');
                else
                {
                    sb.Append("Catalogue: ").Append(chip.Title).Append('\n');
                    for (int i = 0; i < chip.Formulas.Count; i++)
                        sb.Append("  ").Append(chip.Formulas[i]).Append('\n');
                }
            }

            // the pins and their signals: every pin of the chip file, else the pins on a signal
            sb.Append("Pins:\n");
            if (chip != null)
            {
                for (int i = 0; i < chip.Pins.Count; i++)
                    AppendPinLine(ed, sb, p.Ref, chip.Pins[i].Number, SignalNames.PinLine(chip.Pins[i], _options.NameStyle));
            }
            else
            {
                // every pin of the part that is on a signal, in number order
                List<int> pins = SheetLayout.PinsOnSignals(ed.Netlist, p.Ref);
                for (int i = 0; i < pins.Count; i++)
                    AppendPinLine(ed, sb, p.Ref, pins[i], "");
            }
            return sb.ToString();
        }

        private void AppendPinLine(SheetEditor ed, StringBuilder sb, string reference, int pin, string name)
        {
            string at = reference + "." + pin.ToString(CultureInfo.InvariantCulture);
            Net? net = ed.NetOf(at);
            sb.Append("  ").Append(pin.ToString(CultureInfo.InvariantCulture).PadLeft(2));
            if (name.Length > 0)
                sb.Append(' ').Append(name.PadRight(5));
            sb.Append("  ").Append(net == null ? "-" : NameOf(net));
            if (net != null)
            {
                PinReference? r = FindPin(net, at);
                if (r != null && r.Confidence != Confidence.Read)
                    sb.Append("  (").Append(ConfidenceText(r.Confidence)).Append(')');
            }
            sb.Append('\n');
        }

        private void AppendSource(StringBuilder sb)
        {
            SourceReference s = Netlist.Sheet.Source;
            sb.Append("Source: sheet ").Append(Netlist.Sheet.Id).Append(", ").Append(s.Document);
            if (s.PdfPage.HasValue)
                sb.Append(", page ").Append(s.PdfPage.Value.ToString(CultureInfo.InvariantCulture));
            sb.Append('\n');
        }

        private static string DescribeGate(SheetEditor ed, string id)
        {
            StringBuilder sb = new();
            for (int i = 0; i < ed.Netlist.Gates.Count; i++)
            {
                Gate g = ed.Netlist.Gates[i];
                if (g.Id != id)
                    continue;
                sb.Append("Gate ").Append(g.Id).Append(": ").Append(g.Kind.ToString().ToUpperInvariant()).Append('\n');
                sb.Append("Inputs: pins ");
                for (int j = 0; j < g.Inputs.Count; j++)
                    sb.Append(j == 0 ? "" : ", ").Append(g.Inputs[j].ToString(CultureInfo.InvariantCulture));
                sb.Append("\nOutput: pin ").Append(g.Output.ToString(CultureInfo.InvariantCulture)).Append('\n');
                sb.Append("Reading: ").Append(ConfidenceText(g.Confidence)).Append('\n');
                if (!string.IsNullOrEmpty(g.Note))
                    sb.Append("Note: ").Append(g.Note).Append('\n');
            }
            return sb.ToString();
        }

        private string DescribeNet(string name)
        {
            SignalInfo? info = SignalInfoOf(name);
            return info == null ? "" : info.Details();
        }

        private static string DescribeInstance(SheetEditor ed, string name)
        {
            BlockInstance? inst = Hierarchy.FindInstance(ed.Netlist.Instances, name);
            BlockDefinition? b = inst == null ? null : Hierarchy.FindBlock(ed.Root, inst.Block);
            if (inst == null || b == null)
                return "";
            StringBuilder sb = new();
            sb.Append("Instance ").Append(inst.Name).Append(" of block ").Append(b.Name).Append('\n');
            sb.Append(b.Parts.Count).Append(" parts and ").Append(b.Instances?.Count ?? 0).Append(" instances inside. Double-click to open it.\n");
            sb.Append("Ports:\n");
            for (int i = 0; i < b.Ports.Count; i++)
            {
                BlockPort p = b.Ports[i];
                sb.Append("  ").Append(p.Name).Append("  ").Append(p.Direction.ToString().ToLowerInvariant());
                if (p.Signals.Count > 1)
                    sb.Append(", ").Append(p.Signals.Count).Append(" signals");
                sb.Append('\n');
            }
            return sb.ToString();
        }

        private string DescribePin(SheetEditor ed, string at)
        {
            int dot = at.LastIndexOf('.');
            if (dot <= 0)
                return "";
            string reference = at.Substring(0, dot);
            Part? part = ed.FindPart(reference);
            if (part == null && !ConnectorPins.IsConnector(reference))
                return "";
            StringBuilder sb = new();
            sb.Append("Pin ").Append(at);
            if (part == null && ConnectorPins.TryParsePin(at.AsSpan(dot + 1), out int cpin))
            {
                // a connector pin: which connector, and what the bus catalogue says of the pin
                sb.Append(": ").Append(ConnectorPins.Name(reference, Bus)).Append(", pin ").Append(ConnectorPins.Show(reference, cpin, Bus)).Append('\n');
                BusSignal? bs = ConnectorPins.Kind(reference) == 'P' ? BusSignals.ByPin(ConnectorPins.Letter(reference), cpin) : null;
                if (bs != null)
                {
                    sb.Append("Backplane name: ").Append(SignalNames.Bus(bs, NameStyle));
                    if (bs.Direction != null)
                        sb.Append(" (").Append(bs.Direction).Append(')');
                    sb.Append('\n');
                    if (bs.Description != null)
                        sb.Append("Bus catalogue: ").Append(bs.Description).Append(" [").Append(ConfidenceText(bs.DescriptionConfidence)).Append("; ").Append(bs.DescriptionDocument).Append(']').Append('\n');
                }
                sb.Length--;
            }
            ChipInfo? chip = part == null ? null : _options.Catalog?.Get(part.Type);
            if (chip != null && int.TryParse(at.AsSpan(dot + 1), NumberStyles.None, CultureInfo.InvariantCulture, out int number))
            {
                for (int i = 0; i < chip.Pins.Count; i++)
                {
                    if (chip.Pins[i].Number == number)
                        sb.Append(": ").Append(SignalNames.PinLine(chip.Pins[i], _options.NameStyle)).Append(" (").Append(chip.Pins[i].Role).Append(')');
                }
            }
            sb.Append('\n');
            Net? net = ed.NetOf(at);
            if (net == null)
                sb.Append("Signal: none\n");
            else
            {
                sb.Append("Signal: ").Append(NameOf(net)).Append('\n');
                PinReference? r = FindPin(net, at);
                if (r != null)
                {
                    sb.Append("Reading: ").Append(ConfidenceText(r.Confidence)).Append('\n');
                    if (!string.IsNullOrEmpty(r.Note))
                        sb.Append("Note: ").Append(r.Note).Append('\n');
                }
                // and everything about the signal the pin is on
                sb.Append('\n').Append(SignalInfo.Of(ed, net, NameStyle, BusSignals).Details());
            }
            return sb.ToString();
        }

        private string DescribeBus(SheetEditor ed, string name)
        {
            BusLine? bus = ed.FindBus(name);
            if (bus == null)
                return "";
            StringBuilder sb = new();
            sb.Append("Bus ").Append(bus.Name).Append(" (drawing only: it does not change what is connected)\n");
            sb.Append("Signals:\n");
            // BusMembers finds the block again from the pick as it is on the plane
            List<string> members = BusMembers(Selected.Substring(4));
            for (int i = 0; i < members.Count; i++)
                sb.Append("  ").Append(members[i]).Append('\n');
            for (int i = 0; i < Drawing.BusProblems.Count; i++)
            {
                if (Drawing.BusProblems[i].StartsWith(bus.Name + ":", StringComparison.Ordinal))
                    sb.Append(Drawing.BusProblems[i]).Append('\n');
            }
            return sb.ToString();
        }

        private static PinReference? FindPin(Net net, string at)
        {
            for (int i = 0; i < net.Pins.Count; i++)
            {
                if (net.Pins[i].At == at)
                    return net.Pins[i];
            }
            return null;
        }

        private static string ConfidenceText(Confidence c) => c switch
        {
            Confidence.Read => "READ off the drawing",
            Confidence.Inferred => "INFERRED, not read",
            Confidence.Open => "OPEN, not known",
            _ => throw new ArgumentOutOfRangeException(nameof(c), c, "a confidence value this program does not know"),
        };
    }
}

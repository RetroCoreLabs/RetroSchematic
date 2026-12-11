//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The named commands of the controls that are not in MainWindow.axaml (UI style guide section 13): the tool
    /// windows' buttons, the dialogs' buttons, and the buttons and menu items the window builds in code.
    /// </summary>
    /// <remarks>
    /// All are registered here once, so the MCP server's command list always shows them. A tool window or dialog
    /// puts its buttons on them while it is open (Bind) and takes them off when it closes (Unbind); run while the
    /// window is shut, a command answers which command opens it. A list built in code (the recent files, the pin
    /// numbers to settle, the card's pages) attaches one control per item with the item as the command's value.
    /// </remarks>
    public partial class MainWindow
    {
        private const string BusPanelWhere = "the Bus panel (ui.simulate.bus-panel opens it)";
        private const string PlotWhere = "the Signal plot (ui.sim.plot opens it)";
        private const string LibraryWhere = "the Card library (ui.file.card-library opens it)";
        private const string BusUseWhere = "the Bus use window (ui.file.bus-use-all-cards opens it)";
        private const string BoardWhere = "the Board window (ui.file.board-info opens it)";
        private const string NewBusWhere = "the New bus dialog (ui.edit.new-bus opens it)";
        private const string MakeBlockWhere = "the Make block dialog (ui.edit.make-block-from-the-picked opens it)";
        private const string AddPassiveWhere = "the Add passive part dialog (ui.edit.add-passive-part opens it)";

        // the names of the commands whose controls are built again with their panel or menu
        private static readonly string[] s_layoutCommands = { "ui.layout.show", "ui.layout.new", "ui.layout.copy", "ui.layout.rename", "ui.layout.delete" };
        private static readonly string[] s_detailsCommands = { "ui.details.board-info", "ui.details.trace", "ui.details.pin", "ui.details.fold" };

        private void AddToolCommands()
        {
            AddElsewhere("ui.bus-panel.write", "Bus panel > Write: IOX write cycle with the address and value", BusPanelWhere);
            AddElsewhere("ui.bus-panel.read", "Bus panel > Read: IOX read cycle with the address", BusPanelWhere);
            AddElsewhere("ui.bus-panel.set-address", "Bus panel > Set address: drive the address lines", BusPanelWhere);
            AddElsewhere("ui.bus-panel.set-data", "Bus panel > Set data: drive BD with the value", BusPanelWhere);
            AddElsewhere("ui.bus-panel.let-data-go", "Bus panel > Let data go: stop driving BD", BusPanelWhere);
            AddElsewhere("ui.bus-panel.read-data", "Bus panel > Read data: read BD as a number", BusPanelWhere);
            AddElsewhere("ui.bus-panel.strobe", "Bus panel > Strobe: pulse the bus signal for the time given", BusPanelWhere);

            AddElsewhere("ui.signal-plot.run", "Signal plot > Run", PlotWhere);
            AddElsewhere("ui.signal-plot.pause", "Signal plot > Pause", PlotWhere);
            AddElsewhere("ui.signal-plot.step", "Signal plot > Step", PlotWhere);
            AddElsewhere("ui.signal-plot.zoom-in", "Signal plot > Zoom in", PlotWhere);
            AddElsewhere("ui.signal-plot.zoom-out", "Signal plot > Zoom out", PlotWhere);
            AddElsewhere("ui.signal-plot.fit", "Signal plot > Fit", PlotWhere);

            AddElsewhere("ui.card-library.open", "Card library > Open: opens the card picked in the list", LibraryWhere);
            AddElsewhere("ui.card-library.read-again", "Card library > Read the library again", LibraryWhere);

            AddElsewhere("ui.bus-use.save-report", "Bus use > Save report as Markdown...", BusUseWhere);
            AddElsewhere("ui.bus-use.read-again", "Bus use > Read the cards again", BusUseWhere);

            AddElsewhere("ui.board.save", "Board > Save board facts", BoardWhere);
            AddElsewhere("ui.board.add-connector", "Board > Add a connector", BoardWhere);
            AddElsewhere("ui.board.import-page", "Board > Import page...", BoardWhere);
            AddElsewhere("ui.board.import-component-side", "Board > Import component side...", BoardWhere);
            AddElsewhere("ui.board.import-solder-side", "Board > Import solder side...", BoardWhere);
            AddValue("ui.board.replace-page", "Board > an original page > Replace...", "page number, 1 first", BoardWhere);
            AddValue("ui.board.remove-page", "Board > an original page > Remove", "page number, 1 first", BoardWhere);
            AddValue("ui.board.replace-photo", "Board > a photo > Replace...", "photo number, 1 first", BoardWhere);
            AddValue("ui.board.remove-photo", "Board > a photo > Remove", "photo number, 1 first", BoardWhere);
            AddValue("ui.board.save-connector", "Board > a connector > Save connector", "connector name, or new", BoardWhere);
            AddValue("ui.board.remove-connector", "Board > a connector > Remove", "connector name", BoardWhere);

            AddElsewhere("ui.new-bus.tick", "New bus > Tick: ticks the lines the pattern names", NewBusWhere);
            AddElsewhere("ui.new-bus.ok", "New bus > OK, then click the path", NewBusWhere);
            AddElsewhere("ui.new-bus.cancel", "New bus > Cancel", NewBusWhere);
            AddElsewhere("ui.make-block.ok", "Make block > Make block", MakeBlockWhere);
            AddElsewhere("ui.make-block.cancel", "Make block > Cancel", MakeBlockWhere);
            AddElsewhere("ui.add-passive.ok", "Add passive part > Add", AddPassiveWhere);
            AddElsewhere("ui.add-passive.cancel", "Add passive part > Cancel", AddPassiveWhere);

            // lists the window builds in code
            AddValue("ui.view.theme", "View > Theme > one theme (applies and saves at once)", "theme id");
            AddValue("ui.file.recent", "File > Recent > one sheet", "number in the list, 1 first");
            AddValue("ui.layout.show", "View > Layout > one layout of the sheet", "layout name");
            Add("ui.layout.new", "View > Layout > New empty layout...");
            Add("ui.layout.copy", "View > Layout > Copy this layout...");
            Add("ui.layout.rename", "View > Layout > Rename this layout...");
            Add("ui.layout.delete", "View > Layout > Delete this layout");
            AddValue("ui.page.show-drawn", "Card overview > one page: shows that drawn page", "page id, as the overview lists it");
            AddValue("ui.review.take-pin", "Check chip boxes > a pin number to settle: puts it in the Text field", "pin number");
            AddValue("ui.review.take-type", "Check chip boxes > a type the type network guesses: puts it in the Type field", "chip type");
            AddValue("ui.block.level", "Level path over the drawing > one level: goes up to it", "level name, as the path shows it");
            Add("ui.details.save-switch", "Details > a switch > Save switch");
            Add("ui.details.save-signal", "Details > a signal > Save signal");
            Add("ui.details.save-part", "Details > a part > Save part");
            Add("ui.details.save-pin", "Details > a pin > Save pin");
            Add("ui.details.board-info", "Details > Board > Board info...");
            AddValue("ui.details.trace", "Details > a signal (a pin row, a link, a driver): traces it, as a click on its wire does", "signal key, as the Details rows carry it");
            AddValue("ui.details.pin", "Details > a pin row: centres the drawing on the pin", "pin, for example 13C.7");
            AddValue("ui.details.fold", "Details > a section heading: folds or unfolds the section", "section title");
            AddValue("ui.card.tick-block", "Card view > a block's tick box: shows or hides the block", "block name");

            // the right-click menu on the drawing exists only while it is open: these run with the value itself
            AddValue("ui.block.open", "Right-click on an instance > Open", "instance name", handler: v =>
            {
                OpenInstance(v);
                return null;
            });
            AddValue("ui.block.dissolve", "Right-click on an instance > Dissolve into this level", "instance name", handler: v =>
            {
                if (_session == null || _session.Editor.ReadOnly)
                    return "ui.block.dissolve needs edit mode.";
                DissolveInstance(v);
                return null;
            });
            AddValue("ui.block.port-edge", "Right-click on a port pin > Put port on an edge", "instance, port and edge (left, right, top or bottom), for example: U2 A left", handler: RunPortEdge);
            AddValue("ui.block.port-earlier", "Right-click on a port pin > Move port one place earlier", "instance and port, for example: U2 A", handler: v => RunPortAlong(v, -1));
            // the board rows: what a drag on a row line of the photo grid does (MainWindow.BoardRows.cs)
            AddValue("ui.board.row-line", "PCB front > Grid, edit mode: drag a row line (0 = top of the first row, then the line under each row) to a place in mm from the board's top edge; saves the card's rows", "line and mm, for example: 1 41.5", handler: RunRowLine);
            AddValue("ui.block.port-later", "Right-click on a port pin > Move port one place later", "instance and port, for example: U2 A", handler: v => RunPortAlong(v, 1));
        }

        // a command with no control yet: the panel or menu that builds its control binds it
        private void Add(string name, string description) => _commands.Add(name, new UiCommand(name, description));

        // takes the commands off the controls of a panel or menu that is built again
        private void DetachAll(params string[] names)
        {
            for (int i = 0; i < names.Length; i++)
                _commands[names[i]].DetachAll();
        }

        private string? RunPortEdge(string value)
        {
            string[] w = value.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            if (w.Length != 3)
                return "ui.block.port-edge needs instance, port and edge, for example: U2 A left.";
            string[] edges = { "left", "right", "top", "bottom" };
            int side = Array.IndexOf(edges, w[2].ToLowerInvariant());
            if (side < 0)
                return "The edge is left, right, top or bottom, not " + w[2] + ".";
            return PortChange(w[0], w[1], (block, port) => _session!.Editor.SetPortPosition(block, port, (PortSide)side, null));
        }

        private string? RunRowLine(string value)
        {
            string[] w = value.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            if (w.Length != 2 || !int.TryParse(w[0], System.Globalization.NumberStyles.Integer, System.Globalization.CultureInfo.InvariantCulture, out int line)
                || !double.TryParse(w[1], System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out double mm))
                return "Give the line and the mm, for example: 1 41.5.";
            if (_session == null || _session.Editor.ReadOnly)
                return "Setting the board rows needs edit mode.";
            if (_pcbTemplate == null)
                return "This card has no board type, so it has no grid.";
            try
            {
                SetRowLine(line, mm);
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
            return null;
        }

        private string? RunPortAlong(string value, int step)
        {
            string[] w = value.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            if (w.Length != 2)
                return "Give the instance and the port, for example: U2 A.";
            return PortChange(w[0], w[1], (block, port) => _session!.Editor.MovePortAlong(block, port, step));
        }

        private string? PortChange(string instance, string port, Action<string, string> change)
        {
            if (_session == null || _session.Editor.ReadOnly)
                return "Moving a port needs edit mode.";
            BlockInstance? inst = Hierarchy.FindInstance(_session.Netlist.Instances, instance);
            if (inst == null)
                return "There is no instance " + instance + " on this level.";
            PortCommand(() => change(inst.Block, port));
            return null;
        }
    }
}

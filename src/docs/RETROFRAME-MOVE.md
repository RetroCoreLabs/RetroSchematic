# Moving RetroSchematic onto RetroFrame

**Next:** Ronny decides the open questions at the bottom; then the gaps marked "RetroFrame" go to
the RetroFrame owner and the gaps marked "guide" to the UI style guide, before the window moves.

Ronny decided on 2026-12-05 that RetroSchematic moves onto RetroFrame (the shared window parts) and
follows the UI style guide (repository repo-standards, `standards/UI-STYLE-GUIDE.md`). He also said
RetroSchematic is not like the other Retro apps, and the guide and RetroFrame may need more for it.
This file compares what the app has today with what RetroFrame gives. It was written from the code on
2026-12-06 (RetroSchematic `38a928e`, RetroFrame `5011dcc`).

## What RetroSchematic has that the other apps do not

The other apps (RetroTerm, RetroAdmin, RetroCommander) show a list on the left and one page per
item. RetroSchematic is a drawing editor for one open document (a card):

- **A long tool row** under the menu: about 40 buttons (back and forward, file, undo, edit mode,
  the tools Select, Place, Wire, Bus and Trace, blocks, zoom, show and hide, simulation, the view
  switch, the photo marks, the chip type box, the mode text). `MainWindow.axaml` lines 142-206.
- **Tools that pick what a click on the drawing does** (Select, Place chip, Wire, Bus, Trace,
  Draw box, Wire assist). They work like the tool buttons of a drawing program: only one is on.
- **Panels on both sides of the work area:** the parts, signals and search results on the left,
  and the Details column on the right (`DetailsPanel`, and Chip info while chip boxes are checked).
  Both can be dragged wider or narrower.
- **Several views of the same card** in the work area: Drawing, Whole card, Original page, PCB
  front, PCB back, and Card overview, each with its own zoom (F4 to F8).
- **Two levels of tabs:** a tab per drawn page of the card, and inside the drawing the block
  levels (Top > U2).
- **Bars that come and go above the drawing**, depending on the view and what is picked: the
  page picker, the photo picker, the reading bar (Analyse page, Wire assist, Draw box, Check chip
  boxes), and the bars for a find, a symbol box and a pin.
- **A panel inside the work area:** Check chip boxes, at the right of the drawing, with a drag
  edge, a sortable grid and buttons.
- **A window that can be taken out and put back:** Chip info ("Own window").
- **Colours that mean something on the drawing:** paper and ink, the picked and traced signal,
  the simulation's values (0, 1, X, Z, conflict), the pin groups (input blue, output green,
  power red, other grey) in the chip picture and in the pin grid.
- **Tool windows:** board info, bus panel, bus use of all cards, card library, signal plot.
- **Its own theme code:** `Themes/ThemeManager.cs` (669 lines), `Styles/FluentTheme.axaml` (one
  of the five copies the guide wants gone), `Styles/Icons.axaml`, `Styles/SideList.axaml`,
  `Styles/Details.axaml`.
- **A settings window** (`SettingsWindow.axaml`) and an About window.
- **An MCP server inside the app** (port 5720 unless set otherwise), with tools that act on the open card.

## What RetroFrame gives, and whether it fits

| RetroFrame part | Fits RetroSchematic? |
|---|---|
| `AppFrame`: title row, side panel with three states, work area, bottom row, error strip | Yes for the frame. The title row holds what is open (the card) and the menu. No place for the tool row; no right-hand panel. |
| `PageTabs` | Yes for the drawn pages of a card, and for Settings as a tab. |
| `SideMenu`, `SideNavItem` | No: the left panel is a search box and three long lists (parts, signals, finds), not a menu of things to open. It can go into `AppFrame.SidePanel` as the app's own content. |
| `SettingsTab` with Appearance, Storage and About | Yes. Today's settings window becomes sections in it. |
| `Dialogs` | Yes, for every message, question and "Save changes?" (also `AskTextAsync` for names). |
| `PopOutButton` | Yes, for Chip info's own window. |
| `WindowPlacement`, `AppFolders`, `HomeFolderCheck`, `StorageSettings` | Yes. |
| Themes and `ThemePickerButton` | Yes, but the drawing colours have no place in a RetroFrame theme yet. |

## Gaps

Each gap says where it belongs: in **RetroFrame** (a part or a theme role is missing), in the
**guide** (no rule says how it should look), or in **RetroSchematic** (work in the app only).

1. **Tool row** (RetroFrame and guide). The guide has a title row, a key row and a bottom row, but
   no tool row for a drawing program. `AppFrame` needs a slot for one, under the title row, and the
   guide needs its rules: icon buttons 16 in a 24 square, groups split by a line, one tool on at a
   time, what is dropped first when the window is narrow.
2. **Right-hand panel** (RetroFrame and guide). `AppFrame` has one side panel, on the left. The
   Details column needs a second one on the right, with a drag edge and, if the guide wants it, the
   same three states.
3. **Views of one document** (guide). The guide has page tabs for pages of different things. It
   says nothing on several views of the same thing (Drawing, Original, PCB photos), or on a tab row
   inside a page (block levels).
4. **Bars that come and go above the work** (guide, maybe RetroFrame). No rule for a bar that only
   shows in one view or while something is picked.
5. **Drawing colours in the theme** (RetroFrame). A theme has no roles for paper, ink, picked,
   traced, the simulation values or the pin groups. Today they come from RetroSchematic's own
   ThemeManager. Some are also fixed in code (`ChipView` pin colours, the pin grid's cell colours in
   `MainWindow.axaml`), which the guide does not allow. RetroFrame needs a way for an app to add
   roles of its own to every theme, user themes included.
6. **Docked panel inside the work area** (guide). Check chip boxes sits beside the drawing with a
   drag edge. Section 5 speaks of tool windows docking; this panel is a part of the page, not a tool
   window.
7. **Tool windows** (RetroSchematic, and Dock.Avalonia if they are to dock). The five tool windows
   must open once, have an owner and remember their place.
8. **Avalonia 12** (RetroSchematic). RetroFrame uses Avalonia 12.1.3; RetroSchematic uses 11.3.6
   (with the DataGrid). All of it must move together.
9. **The build on GitHub** (RetroSchematic). RetroFrame is not on nuget.org. The workflows must pack
   it into a folder first, as RetroCommander's `build.yml` does.
10. **ui.\* commands** (RetroSchematic). Every menu item and button becomes a named command that the
    MCP server can call too.

11. **Page tabs that the app rebuilds but the user cannot close** (RetroFrame). The card's drawn
    pages are tabs; they change when another card opens, so they cannot be "pinned" (a pinned tab
    can never be closed, not even by the app). Today they are ordinary tabs and the window refuses
    every close the user asks for, so their close button does nothing. RetroFrame needs either a
    tab with no close button that the app may still remove, or a way to hide the close button.
12. **Where the training files live** (guide). The page-reader training uses a private Python
    with its own packages (about 5.4 GB) in the hidden local application folder. Guide section 17
    keeps that folder for logs only. The guide must say where a large, rebuildable tool folder
    like this goes.

## Open questions for Ronny

Asked with the question box on 2026-12-06. Ronny's answers:

- **Tool row:** RetroFrame gets a tool-row slot under the title row, and the guide gets rules for it.
- **Right panel:** RetroFrame gets a second side panel on the right, with a drag edge and the same
  three states as the left one; Details goes there.
- **Views:** the card's pages are tabs in the shared tab strip; the views (Drawing, Original, PCB
  front and back, Whole card, overview) stay a row of switch buttons. The guide gets a rule for
  views of one thing.
- **Colours:** RetroFrame lets an app add named colours to every theme, user themes included; the
  drawing colours become such roles.

**Before any window moves** (Ronny, 2026-12-06): the ui-style-guide session draws samples of these
designs, with choices, and Ronny votes on them. Gaps 4 (bars that come and go) and 6 (the panel
inside the work area) go into those samples too.

**Votes on the samples** (Ronny, 2026-12-06; the samples are on the ui-style-guide session's page,
six topics with three choices each):

- He leans to 1A (tool row), 2A (right panel), 3A (views and block level), 4A (bars that come and
  go) and 5A (the panel in the work area).
- Tool row: "tool rows needs to have groups, and tools buttons should be grouped into the groups.
  much like modern windows office apps." The buttons sit in named groups, as in the ribbon of a
  modern Office app.
- Drawing colours: 6B, not 6A ("too much"), with a way for the user to make one theme of their own
  for each category (dark, light, maybe more; not decided).

The ui-style-guide session puts these into the guide and RetroFrame. The window moves after that,
on the RetroFrame package version it names.

## Still to do in the window

Next: the last click-only controls.

- **Named commands, what is done:** every menu item and button of the main window
  (`MainWindow.Commands.cs`); the buttons of the Board, Bus panel, Bus use, Card library and
  Signal plot windows and of the New bus, Make block and Add passive part dialogs; and the
  lists the window builds in code: themes, recent files, layouts, the card overview's pages,
  the pin numbers to settle, the level path, the Details save buttons and the right-click menu
  on the drawing (`MainWindow.ToolCommands.cs`). A command of another window is listed always
  and runs only while that window is open; a command for one item of a list takes the item as
  its value (`ui.block.open U2`, `ui.review.take-pin 5`). The dialogs now also answer Enter
  (main button) and Esc (Cancel).
- **Still click-only:** the Details panel's own rows (signal and pin links, the fold headers,
  "Edit board info"), and the card overview's block tick boxes (they act on ticking, not on a
  click).

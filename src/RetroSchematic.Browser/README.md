# RetroSchematic in a web browser

The viewer as a web page: the same Avalonia drawing control and picture view as
[the desktop program](../RetroSchematic.Desktop/README.md), compiled to run inside a browser.
The page is only static files, so it can be served from GitHub Pages or from any folder on a web
server. It is read-only.

The controls are not copied: the project links the desktop program's own source files (the
drawing control, the picture view, the Details panel, the list rows, the style and icon files),
so a change there is a change here. The frame round them (left panel, tab strip, right panel,
bottom row, theme button) is RetroFrame's, as in the desktop program.

## What it shows

| Do this | To get |
|---|---|
| Pick a card in the picker in the title row | the card's drawing, laid out by the same code as the desktop program |
| Click a page tab | that drawn page of the card |
| Pick an entry in the picker at the right end of the tabs | the drawing, one of the card's original pages, or a photo of the board |
| Left click on the drawing | pick a part, gate, signal or pin; its facts show in **Details** on the right |
| **Parts** / **Signals** lists | pick by name: the same as a click on the drawing (a signal is traced), and the view moves to show it |
| Search box | lists matching parts, signals and pins (write a pin as 11D.3) under **Found** |
| A pin row or a signal row in **Details** | centre the drawing on that pin, or pick that signal |
| The arrows at the top of **Details** | Back and Forward through the picks, traces and page changes |
| Mouse wheel | zoom round the pointer |
| Right or middle button drag | move the drawing or the picture |
| **Fit** | the whole drawing or picture in view |
| The theme button in the bottom row | another theme |

Not in the page: everything that changes a card (it is read-only), the whole-card view, the
simulation, the Board window, the chip boxes on the photos, and the review and reading tools.

The status line at the bottom gives the size of what was fetched and the time each step took.

A card can be named in the page's address, so every card has a link of its own:

```text
index.html?card=nd-100/3022-n-100-n-500-interface.rsc          the card's drawing
index.html?card=nd-100/3022-n-100-n-500-interface.rsc&show=2   entry 2 of its Show picker
```

## Build it

The build needs the .NET `wasm-tools` workload (`dotnet workload install wasm-tools`). The project
is not in `RetroSchematic.slnx`, because the build workflow does not install that workload.

```powershell
# from the src folder
dotnet publish RetroSchematic.Browser -c Release -nodeReuse:false
```

The page is then in `RetroSchematic.Browser/bin/Release/net10.0-browser/publish/wwwroot`. Serve
that folder with any static web server and open `index.html`; opening the file straight from
the disk does not work, because a browser does not load program files that way.

## Where the data comes from

The model and layout code read files with the ordinary file calls. In a browser those calls work
on files held in memory, so the page fetches what it needs from the web server first and keeps
the same folder layout as `src/`. The publish step puts the data beside the page:

| File | What it is | When it is fetched |
|---|---|---|
| `data/files.txt` | every file under `data/sheets`, one per line; a web server gives no folder listing, so this is how the page knows which cards there are | at the start |
| `data/catalog.zip` | every catalogue JSON file (chips, signals, connectors, boards, passives, candidates) in one file | at the start |
| `data/sheets/...` | the cards and their pictures, as they are in `src/sheets` | a card's file when it is opened, a picture when it is first shown |

## What is left out

- **The page reader.** ONNX Runtime has no browser build in its .NET package.
- **The MCP server.** A web page cannot listen on a port.
- **PDF pages.** The PDF library cannot be linked together with Avalonia's drawing engine
  ([BUGS.md](../docs/BUGS.md), B57). Every page of every card in `src/sheets` is a PNG or JPG
  picture.
- **Stripping unused code out of the download.** It reports two real problems in libraries the
  page uses ([BUGS.md](../docs/BUGS.md), B56), so every library is published whole: 42.2 MB as
  files, 15.9 MB with gzip (measured 2026-12-24).

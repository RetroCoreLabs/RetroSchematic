// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs - https://github.com/RetroCoreLabs
//
// Loads .NET into the page and starts the program (Program.Main). Two values are handed to it:
// the address of the folder this page is in, so the program can fetch its data files from data/
// wherever the page is served from (a folder of GitHub Pages, or a local test server), and the
// part of the address after the question mark, which can name a card to open:
//   index.html?card=nd-100/3022-n-100-n-500-interface.rsc          the card's drawing
//   index.html?card=nd-100/3022-n-100-n-500-interface.rsc&show=2   entry 2 of its Show picker

import { dotnet } from './_framework/dotnet.js'

const runtime = await dotnet.create();
const config = runtime.getConfig();
const base = new URL('.', document.baseURI).href;

// .NET is loaded; Avalonia draws into the same element next, so the waiting text goes now
document.getElementById('loading')?.remove();

await runtime.runMain(config.mainAssemblyName, [base, window.location.search]);

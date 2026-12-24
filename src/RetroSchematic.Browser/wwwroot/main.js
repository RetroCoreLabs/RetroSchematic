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

// A changed card leaves the page as a download: the program hands over a file name and the text
// (BrowserFiles.Download), and the browser saves it where the reader's downloads go. A page cannot
// write to the reader's disk or to the web server in any other way.
globalThis.retroSchematicDownload = (name, text) => {
    const url = URL.createObjectURL(new Blob([text], { type: 'application/json' }));
    const link = document.createElement('a');
    link.href = url;
    link.download = name;
    document.body.appendChild(link);
    link.click();
    link.remove();
    // the browser has taken the file by the time this runs; the copy held for the link can go
    setTimeout(() => URL.revokeObjectURL(url), 10000);
    // kept so a test can see what was handed over last
    globalThis.retroSchematicLastDownload = { name: name, length: text.length };
};

// The same for a file that is not text (the drawing as a PNG picture): the program hands the bytes
// over as base64 text (BrowserFiles.DownloadBytes), and they are turned back into bytes here.
globalThis.retroSchematicDownloadBytes = (name, base64) => {
    const text = atob(base64);
    const bytes = new Uint8Array(text.length);
    for (let i = 0; i < text.length; i++)
        bytes[i] = text.charCodeAt(i);
    const url = URL.createObjectURL(new Blob([bytes], { type: 'application/octet-stream' }));
    const link = document.createElement('a');
    link.href = url;
    link.download = name;
    document.body.appendChild(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(url), 10000);
    // kept so a test can see what was handed over last
    globalThis.retroSchematicLastDownload = { name: name, length: bytes.length };
};

const runtime = await dotnet.create();
const config = runtime.getConfig();
const base = new URL('.', document.baseURI).href;

// .NET is loaded; Avalonia draws into the same element next, so the waiting text goes now
document.getElementById('loading')?.remove();

await runtime.runMain(config.mainAssemblyName, [base, window.location.search]);

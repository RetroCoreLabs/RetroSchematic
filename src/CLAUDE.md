# Rules for code in this repository

These apply to every C# file under `src/`, new or changed, by anyone (people and AI agents).

## XML documentation comments - the `csharp-xml-comments` standard

Every public and protected member has a `///` comment, and the build enforces it
(`GenerateDocumentationFile` and `TreatWarningsAsErrors` in `Directory.Build.props`). Never
silence a doc warning with `<NoWarn>` or `#pragma`; write or fix the comment.

- `<summary>` on every documented member, 1-2 sentences.
- Every tag opens and closes on its own line, even a one-line summary:
  ```csharp
  /// <summary>
  /// Returns the current value.
  /// </summary>
  ```
- Longer text goes in `<remarks>`, split with `<para>`.
- `<param>` for every parameter, `<returns>` for every value, `<exception cref="...">` for
  exceptions a caller should know about.
- Name a parameter in text with `<paramref name="..."/>`, a type or member with
  `<see cref="..."/>`, a value or name in code with `<c>...</c>`.
- Lists are plain text bullets, one per `///` line starting with ` - `. Never `<list>`,
  `<item>` or `<description>`.
- No entity escapes (`&gt;`, `&lt;`, `&amp;`): write `->` directly, and rewrite text so it needs
  no `<` or `&` (say "less than", "AND").
- No markdown in comments. Present tense, plain words, say what it does.
- Ordinary `//` comments are welcome and are kept: never delete a comment because of style, only
  when it is wrong.

## C# coding standard (taken from the RetroCore standard, without its emulator-only parts)

- **No LINQ.** Write `for` loops.
- **No `foreach`.** Use index-based `for` loops (a `foreach` over a `Dictionary` may be kept
  where indexing is not possible, with a short comment).
- **No `dynamic`.** No closures in code that runs many times per frame or per item.
- **Explicit types**; `var` only when the type is plain from `new` on the right.
- **Events use named delegates**, not bare `Action`/`Func` and not `EventHandler`/`EventArgs`.
- **Member order** in a class: fields (static, then instance; `readonly` first), constants,
  delegates, events, constructors, properties, indexers, public methods, protected, internal,
  private methods, nested types.
- **Names:** PascalCase for types, methods, properties, public fields and constants; camelCase
  for parameters and locals; interfaces start with `I`. Private fields: keep the style the
  file already uses (do not rename working code for this alone).
- **Using order:** `System.*` first, then the others alphabetically, `using static` last.
- **Formatting:** 4 spaces, braces on their own lines, block-scoped namespaces. Run
  `dotnet format` when whitespace is off.
- **Nullable reference types stay on.** Use `!` only where the value is known not to be null.
- **No `async void`** except UI event handlers; async methods end in `Async`.
- **Errors:** throw for broken rules (`ArgumentException`, `InvalidOperationException`);
  catch only to log or report, never swallow silently.
- **Speed where it matters:** `Span<T>`, `ArrayPool<T>`, `stackalloc`, `readonly struct`,
  and avoid allocations in drawing, layout and routing loops.
- **One main public type per file**, file named after it; `partial` classes to split big ones.
- **Tests:** NUnit with its own asserts. No FluentAssertions, no standalone test programs, no
  sleep-then-assert.
- **Builds and tests:** run `dotnet` from `src/` with `-nodeReuse:false`.

Standards apply to new and changed code. A cleanup pass over old code is a separate,
agreed job, done without changing behaviour, with all tests passing before and after.

## UI - the house UI style guide is the law

Every window, panel, dialog, button, colour, text size and key in RetroSchematic follows the
RetroCore Labs UI style guide (repository `repo-standards`, file `standards/UI-STYLE-GUIDE.md`)
and the `retro-ui` skill. Read both before any UI change. When the guide and the code disagree,
the guide wins - fix the code, or ask Ronny for a written exception in the guide.

The parts that matter most here:
- Section 9: theme colours only, never a colour typed into code; drawing colours come from the
  RetroFrame app colour sets (Light / Dark / High contrast, plus the user's own set).
- Section 10: text sizes 11, 13, 15, 20, 24 only; the shared UI and monospace fonts, never a
  font list typed into a window.
- Section 13: every UI action is a named `ui.*` command the MCP server can call.
- Section 18 (editor apps): grouped tool row, right panel, view buttons, one thin bar under the
  tabs, the split panel; checking items one by one uses ONE panel layout (Accept / Reject /
  Not checked / Next, keys A R U N); the picked item on a photo is a thick selection-colour frame
  over a paper-coloured edge, drawn on top; checked = solid success-colour line, not checked =
  dashed warning-colour line.
- Shared parts come from RetroFrame. Do not build a local copy of something RetroFrame has; if it
  is missing, ask the UI style guide session to add it there.

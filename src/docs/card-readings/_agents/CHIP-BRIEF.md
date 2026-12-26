# Brief: make one chip file from its datasheet

You make ONE chip file for the RetroSchematic chip catalogue. The repository is at
the repository root (Windows; use the Bash tool with the repository root paths, or Read
with Windows paths). You may READ anything there. You may WRITE only one file:

    src/docs/card-readings/_agents/chips\<id>.json

where <id> is the chip type you were given. Do not write, build, test, commit, stash or delete
anything in the repository. Do not make git worktrees or copies of the repository. Do not create
files anywhere else. Do not start or kill any process. Stay out of every RetroCore folder.

## How

1. Read src/docs/FORMAT.md, the part about chip files (catalogFormat nd-chip), and two or three
   existing files in src/catalog/chips that are close to your chip (same family, same kind of
   function). Your file must have the same fields, written the same way: id, family, title,
   package, sources (document, url, pages, familyUsed), pins (pin, name, role, inverted,
   active, text ...), functions/gates where the others have them, state, electrical, timing,
   timingLimits, unknown, notes, behaviour. Copy the STYLE of a close chip; never copy its
   facts without reading them in your chip's own datasheet.
2. Find the maker's datasheet for exactly this type (TI TTL Data Book 1976 on bitsavers.org is
   where most 74 parts were read; National Semiconductor, Signetics, AMD, Intel, Motorola data
   books on bitsavers.org for the others). Read the pinout, the function table and the
   switching characteristics IN THE DATASHEET. Cite the document, the URL and the page for
   every table you use.
3. RULE: nothing is guessed. A fact you could not read in a datasheet is not written as a fact:
   it goes into the file's "unknown" list in plain words, or the field is left out. If you
   cannot find a datasheet for this exact type, do not write a chip file at all: report that.
   Model knowledge about a pinout is a guess until you have read it on a datasheet page.
4. Timing entries name pins exactly as the pins list names them; an active-low pin name has
   the same form the close chip files use (look at how they write the bar: "inverted": true and
   the name without a slash in pins, and "/NAME" in timing from/to).
5. If another catalogue file already describes a part with the same pins (for example your
   type is the "A" revision of a type in the catalogue), say so in your report with the
   datasheet page that proves the pins are the same, and still write the full file for your id.
6. Plain words everywhere. English. No working notes in the file (no "checked", no dates of your
   own work, no mention of AI).

## Report back (your final message)

- the file you wrote (full path), or that you wrote none and why
- the datasheet: document, URL, pages
- every point you could not settle (also listed in the file's "unknown")
- anything in an existing catalogue file that you saw to be wrong (do not change it)

## Added rules (read src/catalog/chips/FORMAT.md, it is the format document for chip files)

- A REVISION LETTER IS NOT A FILE OF ITS OWN. FORMAT.md, section "Revisions": the A in 74LS74A
  is a set in the `revisions` list of the part's file (74LS74.json), holding only what differs,
  and the top-level figures are the part with no letter (or the note FORMAT.md prescribes when
  the datasheet lists only the lettered part). Read that section and an existing file with a
  revisions list (74LS74.json) before writing. The file you write is named after the part
  WITHOUT the letter, and it is the WHOLE file. If that file already exists in
  src/catalog/chips, your output is a full new version of it (same name, in the scratch
  folder) with everything it had kept and only the revisions set added.
- bitsavers.org answers 403 to the fetch tool. You may download a data book with curl into a
  folder of your own under ...\scratchpad\agents\tmp-<id>\ , render pages to pictures with
  Python (PyMuPDF, `import fitz`) and read the pictures. DELETE that folder before you report.
  Read facts on page pictures, never from a PDF's text layer.
- In the report give the PDF page numbers so the pages can be looked up again.

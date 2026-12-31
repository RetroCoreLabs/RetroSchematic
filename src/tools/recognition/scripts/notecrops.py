#!/usr/bin/env python3
"""Cuts chip type notes out of page pictures the way the page reader cuts them, for training.

    python -I notecrops.py <type-note-boxes.json> <outdir>

Run from src/. Reads the labels (data/labels-nd500/type-note-boxes.json: picture, the box of the
note's writing in the picture's pixels, the text inside that box, keptOut) and writes, into
<outdir>, one picture per note and texts.json for `lettertune.py --texts`.

Each note is cut with 60 px of paper left and right and 40 px over and under, and made 1.6 times
larger with straight-line filtering: what PageWork.TypeFromFootNote does before it reads a note
(PageAnalyser.cs, NoteScale). The box in texts.json is the note's box in the enlarged cut.
"""
import json
import os
import site
import sys

sys.path.append(site.getusersitepackages())
import cv2  # noqa: E402

SCALE = 1.6


def main():
    labels, out = sys.argv[1], sys.argv[2]
    os.makedirs(out, exist_ok=True)
    notes = [n for n in json.load(open(labels, encoding="utf-8"))["notes"] if not n.get("notLearned")]
    texts, pages = [], {}
    for k, n in enumerate(notes):
        p = n["picture"]
        if p not in pages:
            if len(pages) > 6:
                pages.clear()
            pages[p] = cv2.imread(p, 0)
        g = pages[p]
        x, y, w, h = n["box"]
        x0, y0 = max(0, x - 60), max(0, y - 40)
        c = g[y0:y + h + 40, x0:x + w + 60]
        c = cv2.resize(c, (int(round(c.shape[1] * SCALE)), int(round(c.shape[0] * SCALE))), interpolation=cv2.INTER_LINEAR)
        f = os.path.join(out, "n%04d.png" % k).replace("\\", "/")
        cv2.imwrite(f, c)
        texts.append({"picture": f, "box": [int((x - x0) * SCALE), int((y - y0) * SCALE), int(w * SCALE), int(h * SCALE)],
                      "text": n["text"], "keptOut": bool(n.get("keptOut"))})
    json.dump(texts, open(os.path.join(out, "texts.json"), "w", encoding="utf-8"))
    print("notes", len(texts), "kept out", sum(t["keptOut"] for t in texts))


if __name__ == "__main__":
    main()

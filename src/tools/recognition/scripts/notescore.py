#!/usr/bin/env python3
"""Measures a note network on the chip type notes kept out of its training.

    python -I notescore.py <network.onnx> <texts.json>

Run from src/. <texts.json> is what notecrops.py wrote. Every note marked keptOut whose text is a
plain 74-series type (an optional count "4x", an optional 74, an optional family, a chip number the
catalogue has) is read the way the page reader reads it (TypeNotes.Read in
RetroSchematic.Recognition): windows every 2 px along the middle line of the enlarged note, every
chip number of the catalogue laid over the whole width with and without 74, family and count, each
character scored by the mean over the middle half of its stretch, the small x of a count at a fixed
cost. Prints how many chip numbers come out right with no limits, and how many readings are given
and how many of those are wrong with the page reader's limits (PageAnalyser.NoteFloor, NoteMargin).
"""
import json
import os
import re
import site
import sys

sys.path.append(site.getusersitepackages())
import cv2  # noqa: E402
import numpy as np  # noqa: E402
import onnxruntime as ort  # noqa: E402

CLASSES = list("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ") + ["sub0", "sub1", "x"]
INDEX = {c: i for i, c in enumerate(CLASSES)}
FAMILIES = ("", "F", "S", "LS", "AS", "ALS", "H")
TIMES_SIGN = -0.7      # TypeNotes.TimesSign
MIDDLE_SHARE = 0.5     # TypeNotes.MiddleShare
FLOOR, MARGIN = -0.6, 0.15   # PageAnalyser.NoteFloor, NoteMargin


def lay(lp, w, h, text):
    """Mean log probability per character of a text laid over the whole writing."""
    n = len(text)
    cuts = w // 2 + 1
    mn, mx = max(1, int(0.25 * h / 2)), max(2, int(1.1 * h / 2))
    last = lp.shape[0]
    sums = np.vstack([np.zeros((1, lp.shape[1])), np.cumsum(lp, 0)])
    neg = -1e9
    dp = np.full(cuts, neg)
    dp[0] = 0
    idx = np.arange(cuts)
    for ch in text:
        nd = np.full(cuts, neg)
        for d in range(mn, mx + 1):
            if d >= cuts:
                break
            b = idx[d:]
            a = b - d
            q = int(round(d * (1 - MIDDLE_SHARE) / 2))
            lo = np.minimum(last - 1, a + q)
            hi = np.minimum(last - 1, np.maximum(lo, b - q))
            v = dp[a] + (TIMES_SIGN if ch == "x" else (sums[hi + 1, INDEX[ch]] - sums[lo, INDEX[ch]]) / (hi - lo + 1))
            nd[d:] = np.maximum(nd[d:], v)
        dp = nd
    return dp[cuts - 1] / n if dp[cuts - 1] > neg / 2 else -99.0


def main():
    model, texts = sys.argv[1], sys.argv[2]
    net = ort.InferenceSession(model, providers=["CPUExecutionProvider"])
    numbers = sorted({m.group(1) for m in (re.match(r"^74[A-Z]{0,3}(\d{2,3})$", f[:-5]) for f in os.listdir("catalog/chips")) if m})
    plain = re.compile(r"^(\dx)?(74)?(F|S|LS|AS|ALS|H)?(\d{2,3})$")
    rows = []
    for t in json.load(open(texts, encoding="utf-8")):
        m = plain.match(t["text"])
        if not t.get("keptOut") or not m or m.group(4) not in numbers:
            continue
        g = cv2.imread(t["picture"], 0)
        x, y, w, h = t["box"]
        cy = y + h // 2
        p = cv2.copyMakeBorder(g, 24, 24, 24, 24, cv2.BORDER_CONSTANT, value=255)
        crops = np.stack([(255 - cv2.resize(p[cy:cy + 48, cx:cx + 48], (32, 32), interpolation=cv2.INTER_AREA)).astype(np.float32) / 255
                          for cx in range(x, x + w + 1, 2)])[:, None]
        lo = net.run(None, {"x": crops})[0]
        e = np.exp(lo - lo.max(1, keepdims=True))
        lp = np.log(e / e.sum(1, keepdims=True) + 1e-6)
        count = m.group(1) or ""
        per = {nm: max(lay(lp, w, h, c + s74 + f + nm) for f in FAMILIES for s74 in ("", "74") for c in {"", count}) for nm in numbers}
        order = sorted(per.items(), key=lambda kv: -kv[1])
        rows.append((order[0][0] == m.group(4), order[0][1], order[0][1] - order[1][1], t["text"], order[0][0]))
    given = [r for r in rows if r[1] > FLOOR and r[2] >= MARGIN]
    print("notes kept out:", len(rows))
    print("chip number right with no limits:", sum(r[0] for r in rows))
    print("with the page reader's limits: given", len(given), "of them wrong", len(given) - sum(r[0] for r in given))
    print("wrong with no limits:", " ".join("%s->%s(%.2f,%.2f)" % (r[3], r[4], r[1], r[2]) for r in rows if not r[0]))


if __name__ == "__main__":
    main()

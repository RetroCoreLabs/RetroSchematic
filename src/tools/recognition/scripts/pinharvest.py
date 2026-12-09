"""Pin-number training pictures from pages whose answer key knows every chip's box and every pin
it uses, but not where each pin number is written (docs/PLAN.md, "Full reading of a new scan",
step 2; owner's ruling 2026-12-09: harvest, check a sample before training).

For each page: ink pieces of pin-digit size (10 to 26 pixels high, measured on card 1002) with the
long lines taken out, joined into numbers left to right, each digit read by the letter network
(digits only). A number is kept when it stands near the box of one part or gate (within MARGIN
pixels of its edge), the number is a pin of that part in the key's nets, and no other kept number
near that part says the same pin. Every kept number is a GUESS until the sample check; the output
says how many were kept and how many were dropped for which reason.

usage: python -I pinharvest.py <letters.onnx> <outdir> <key.json> <page.png> [<key.json> <page.png> ...]
writes <outdir>/<key name>.json (the kept boxes) and <outdir>/sample-<key name>.png (every kept
box enlarged with its number, for checking by eye)."""
import site, sys
sys.path.append(site.getusersitepackages())
import os, json
import numpy as np, cv2, onnxruntime as ort

MARGIN = 50
MINH, MAXH = 10, 26          # pin digits on card 1002 page 1 are mostly 12 to 22 high
BAR = 60                     # long-line bar length, classic.py L
CLASSES = list("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ") + ["sub0", "sub1"]
WIN, SZ = 48, 32


def pieces_of(g):
    _, ink = cv2.threshold(g, 0, 255, cv2.THRESH_BINARY_INV + cv2.THRESH_OTSU)
    hl = cv2.morphologyEx(ink, cv2.MORPH_OPEN, cv2.getStructuringElement(cv2.MORPH_RECT, (BAR, 1)))
    vl = cv2.morphologyEx(ink, cv2.MORPH_OPEN, cv2.getStructuringElement(cv2.MORPH_RECT, (1, BAR)))
    txt = cv2.bitwise_and(ink, cv2.bitwise_not(cv2.dilate(hl | vl, np.ones((3, 3), np.uint8))))
    # faint pen strokes come apart into bits of a few pixels after thresholding (card 1002: a "5"
    # in four bits); CLOSE=k joins gaps up to k pixels (env, default 0 = off)
    k = int(os.environ.get("CLOSE", "0"))
    if k > 0:
        txt = cv2.morphologyEx(txt, cv2.MORPH_CLOSE, np.ones((k, k), np.uint8))
    n, lab, st, _ = cv2.connectedComponentsWithStats(txt, 8)
    out = []
    for i in range(1, n):
        x, y, w, h, a = st[i]
        if MINH <= h <= MAXH and 2 <= w <= 40 and a >= 15:
            out += split_wide(lab[y:y + h, x:x + w] == i, int(x), int(y))
    return out


def split_wide(m, x, y):
    """A piece wider than SPLITW times its height (env, default 0 = never) is two digits touching:
    cut it at the column with least ink in its middle half. Pin digits are about half as wide
    as high, so two touching ones are about as wide as high."""
    h, w = m.shape
    f = float(os.environ.get("SPLITW", "0"))
    if f <= 0 or w < f * h:
        return [(x, y, w, h)]
    col = m.sum(0)
    lo, hi = w // 4, w - w // 4
    c = lo + int(np.argmin(col[lo:hi]))
    out = []
    for a, b in ((0, c), (c, w)):
        part = m[:, a:b]
        rows = np.nonzero(part.any(1))[0]; cols = np.nonzero(part.any(0))[0]
        if len(rows) and len(cols):
            out.append((x + a + int(cols[0]), y + int(rows[0]), int(cols[-1] - cols[0] + 1), int(rows[-1] - rows[0] + 1)))
    return out


def read_digits(sess, g, pcs):
    pad = cv2.copyMakeBorder(g, WIN, WIN, WIN, WIN, cv2.BORDER_CONSTANT, value=255)
    X = np.zeros((len(pcs), 1, SZ, SZ), np.float32)
    for k, (x, y, w, h) in enumerate(pcs):
        cx, cy = int(x + w / 2) + WIN, int(y + h / 2) + WIN
        c = pad[cy - WIN // 2:cy + WIN // 2, cx - WIN // 2:cx + WIN // 2]
        X[k, 0] = (255 - cv2.resize(c, (SZ, SZ), interpolation=cv2.INTER_AREA)).astype(np.float32) / 255
    if not len(X):
        return []
    logit = sess.run(None, {sess.get_inputs()[0].name: X})[0]
    # a pin-digit network (pindigits.py) has 11 outputs, the 11th "not a digit"; the letter
    # network has 39, of which the first 10 are the digits
    nd = 11 if logit.shape[1] == 11 else 10
    logit = logit[:, :nd]
    # a piece the network is not sure of is read "?" (MINP, default 0 = always a digit), so a
    # letter or a bit of a symbol does not pass as a digit
    e = np.exp(logit - logit.max(1, keepdims=True)); pr = e / e.sum(1, keepdims=True)
    minp = float(os.environ.get("MINP", "0"))
    return [str(int(i)) if i < 10 and pr[k, i] >= minp else "?" for k, i in enumerate(logit.argmax(1))]


def numbers(pcs, txt):
    """Join digits standing side by side (same row, gap under half a digit) into numbers."""
    order = sorted(range(len(pcs)), key=lambda k: pcs[k][0])
    used, out = set(), []
    for a in order:
        if a in used:
            continue
        ch = [a]; used.add(a)
        while True:
            xa, ya, wa, ha = pcs[ch[-1]]
            nxt = None
            for b in order:
                if b in used:
                    continue
                xb, yb, wb, hb = pcs[b]
                gap = xb - (xa + wa)
                ov = min(ya + ha, yb + hb) - max(ya, yb)
                if -2 <= gap <= 0.5 * max(ha, hb) and ov >= 0.6 * min(ha, hb):
                    if nxt is None or gap < nxt[0]:
                        nxt = (gap, b)
            if nxt is None or len(ch) == 2:
                break
            ch.append(nxt[1]); used.add(nxt[1])
        x0 = min(pcs[k][0] for k in ch); y0 = min(pcs[k][1] for k in ch)
        x1 = max(pcs[k][0] + pcs[k][2] for k in ch); y1 = max(pcs[k][1] + pcs[k][3] for k in ch)
        out.append({"text": "".join(txt[k] for k in ch), "box": [x0, y0, x1 - x0, y1 - y0]})
    return out


def near(box, b):
    cx, cy = box[0] + box[2] / 2, box[1] + box[3] / 2
    return b[0] - MARGIN <= cx <= b[0] + b[2] + MARGIN and b[1] - MARGIN <= cy <= b[1] + b[3] + MARGIN


def harvest(sess, keyf, png, od):
    K = json.load(open(keyf, encoding="utf-8"))
    g = cv2.imread(png, 0)
    if g is None:
        raise RuntimeError("cannot read " + png)
    pins = {}                                   # part ref -> its pin numbers used in the nets
    for net in K["nets"]:
        for p in net["pins"]:
            at = p if isinstance(p, str) else p["at"]
            if "." in at:
                r, n = at.rsplit(".", 1)
                pins.setdefault(r, set()).add(n)
    owners = [(p["ref"], p["box"]) for p in K["parts"] if p.get("box")]
    owners += [(q["part"], q["box"]) for q in K["gates"] if q.get("box")]
    pcs = pieces_of(g)
    nums = numbers(pcs, read_digits(sess, g, pcs))
    why = {"no part near": 0, "near two parts": 0, "not a pin of that part": 0, "pin said twice": 0}
    cand = {}
    for nm in nums:
        refs = {r for r, b in owners if near(nm["box"], b)}
        if not refs:
            why["no part near"] += 1; continue
        if len(refs) > 1:
            why["near two parts"] += 1; continue
        r = refs.pop()
        if nm["text"].lstrip("0") != nm["text"] or nm["text"] not in pins.get(r, ()):
            why["not a pin of that part"] += 1; continue
        cand.setdefault((r, nm["text"]), []).append(nm)
    kept = []
    # BOXREADER=<pinbox.onnx>: also read the number from its whole box, keep it only when both
    # readers say the same (for training pictures, being right matters more than being many)
    bs = None
    if os.environ.get("BOXREADER"):
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        from pinbox import crop as box_crop
        bs = ort.InferenceSession(os.environ["BOXREADER"], providers=["CPUExecutionProvider"])
        why["box reader disagrees"] = 0
    for (r, t), lst in sorted(cand.items()):
        if len(lst) > 1:
            why["pin said twice"] += len(lst); continue
        if bs is not None:
            x, y, w, h = lst[0]["box"]
            ta, ua = bs.run(None, {"x": box_crop(g, {"x": x, "y": y, "width": w, "height": h})[None]})
            if str(int(ta.argmax()) * 10 + int(ua.argmax())) != t:
                why["box reader disagrees"] += 1; continue
        kept.append({"part": r, "text": t, "box": lst[0]["box"]})
    name = os.path.splitext(os.path.basename(keyf))[0]
    json.dump({"key": os.path.basename(keyf), "page": os.path.basename(png), "kept": kept, "dropped": why,
               "numbers": len(nums)}, open(os.path.join(od, name + ".json"), "w", encoding="utf-8"), indent=1)
    # sample sheet: each kept box, 3 x enlarged with a margin, its number written under it
    tiles = []
    for k in kept:
        x, y, w, h = k["box"]
        c = g[max(0, y - 6):y + h + 6, max(0, x - 6):x + w + 6]
        c = cv2.resize(c, None, fx=3, fy=3, interpolation=cv2.INTER_NEAREST)
        t = np.full((150, 130), 255, np.uint8)
        t[:min(110, c.shape[0]), :min(130, c.shape[1])] = c[:110, :130]
        cv2.putText(t, k["text"], (5, 142), cv2.FONT_HERSHEY_SIMPLEX, 1.0, 0, 2)
        tiles.append(t)
    rows = [np.hstack(tiles[i:i + 12] + [np.full((150, 130), 255, np.uint8)] * (12 - len(tiles[i:i + 12])))
            for i in range(0, len(tiles), 12)]
    if rows:
        cv2.imwrite(os.path.join(od, "sample-" + name + ".png"), np.vstack(rows))
    print(name, "numbers", len(nums), "kept", len(kept), "dropped", why)


def main():
    onnx, od = sys.argv[1], sys.argv[2]
    os.makedirs(od, exist_ok=True)
    sess = ort.InferenceSession(onnx, providers=["CPUExecutionProvider"])
    a = sys.argv[3:]
    for keyf, png in zip(a[0::2], a[1::2]):
        harvest(sess, keyf, png, od)


if __name__ == "__main__":
    main()

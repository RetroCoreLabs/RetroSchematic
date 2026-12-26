"""Train and measure the chip type network: the drawn shape of a chip or gate box gives its type.

The program runs the network in RetroSchematic.Recognition/TypeNet.cs (models/types-A.onnx,
class names in models/types-A.txt). The script that trained types-A on 2026-12-10 was never
put in the repository; this one is written new on 2026-12-26 from what TypeNet.cs and
models/README.md say about it, so a network it trains is a NEW network, not a copy of types-A.

Labels: every chip and gate box of the card files (src/sheets) that is checked (state accepted,
fixed or added) and has a type. A class is a drawn shape: the 74 family letters are taken out
(74S04 and 74LS04 are both 7404), as TypeNet.Shape does.

Crop, as in TypeNet.Best: the box plus 15 % of its longer side on each side (cut at the page
edges), padded square with paper to the right and below, shrunk by area averaging to 48 x 48,
rounded to whole grey values, paper = 1.0. The shrink is resize_area below, the same sum as
ImageOps.ResizeArea in the program (each source pixel weighted by the part of it inside the
target pixel, rounded half to even). `typenet.py shrink` holds it against resize_area_slow, a
line-for-line port of the C# loops, on boxes of the cards and prints how many pictures differ.

Kept out of training, for measuring only: cards 1026, 1041, 1042, 1056, 1057, 1050 and 3207.

Usage (from src, with the packages of tools/recognition/README.md):
  typenet.py train <out.onnx> [passes]   trains, prints the result on the cards kept out,
                                         writes <out.onnx> and the class names <out.txt>
  typenet.py eval <model.onnx>           the same measurement for an existing network
                                         (its class names are read from the .txt beside it)
  typenet.py shrink [boxes]              holds the fast shrink against the port of the C# loops
                                         on that many boxes (default 300)
"""
import collections, glob, json, os, random, sys
import fitz
import numpy as np
import torch, torch.nn as nn, torch.nn.functional as F

SIZE = 48
HELD = {"1026", "1041", "1042", "1056", "1057", "1050", "3207"}
SRC = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
FAMILIES = ("ALS", "LS", "AS", "S", "H", "L", "F")


def shape(t):
    """The type without 74 family letters (TypeNet.Shape)."""
    if not t.startswith("74"):
        return t
    for f in FAMILIES:
        e = 2 + len(f)
        if len(t) > e and t[2:e] == f and t[e].isdigit():
            return "74" + t[e:]
    return t


def page(path, cache={}):
    """A page picture as a grey array, 255 = paper."""
    if path not in cache:
        if len(cache) > 6:
            cache.clear()
        pm = fitz.Pixmap(path)
        if pm.n != 1 or pm.alpha:
            pm = fitz.Pixmap(fitz.csGRAY, pm)
        cache[path] = np.frombuffer(pm.samples, dtype=np.uint8).reshape(pm.height, pm.stride)[:, :pm.width].copy()
    return cache[path]


def area_spans(s, d):
    """For each target pixel: its first source pixel, and the weight of that pixel and of the
    ones after it (the part of each that lies inside the target pixel), as ImageOps.ResizeArea
    walks them. Returns (first [d], weights [d, k])."""
    f = s / d
    lo = np.arange(d, dtype=np.float64) * f
    hi = lo + f
    first = np.floor(lo).astype(np.int64)
    k = int(np.ceil(f)) + 1
    j = first[:, None] + np.arange(k)[None, :]
    w = np.minimum(hi[:, None], j + 1) - np.maximum(lo[:, None], j)
    w[(w <= 0) | (j >= s)] = 0.0
    return first, w


def resize_area(src, d):
    """A square grey picture shrunk to d x d as ImageOps.ResizeArea does it; whole grey values.
    The sums are added up in the order of the C# loops (source pixels left to right, then rows
    top to bottom), so a value that lands on an exact half rounds the same way."""
    s = src.shape[0]
    first, w = area_spans(s, d)
    px = src.astype(np.float64)
    cols = np.zeros((s, d), dtype=np.float64)   # each source row summed into the target columns
    for k in range(w.shape[1]):
        cols += px[:, np.minimum(first + k, s - 1)] * w[None, :, k]
    out = np.zeros((d, d), dtype=np.float64)
    for k in range(w.shape[1]):
        out += cols[np.minimum(first + k, s - 1), :] * w[:, k, None]
    f = s / d
    return np.clip(np.rint(out * (1.0 / (f * f))), 0, 255).astype(np.uint8)  # rint: half to even


def resize_area_slow(src, d):
    """The loops of ImageOps.ResizeArea, line for line; only for the `shrink` check."""
    import math
    s = src.shape[0]
    f = s / d
    px = src.astype(np.float64).tolist()
    out = np.zeros((d, d), dtype=np.uint8)
    for dy in range(d):
        sy0 = dy * f
        sy1 = sy0 + f
        row = [0.0] * d
        sy = int(math.floor(sy0))
        while sy < sy1 and sy < s:
            wy = min(sy1, sy + 1) - max(sy0, sy)
            if wy > 0:
                line = px[sy]
                for dx in range(d):
                    sx0 = dx * f
                    sx1 = sx0 + f
                    acc = 0.0
                    sx = int(math.floor(sx0))
                    while sx < sx1 and sx < s:
                        wx = min(sx1, sx + 1) - max(sx0, sx)
                        if wx > 0:
                            acc += wx * line[sx]
                        sx += 1
                    row[dx] += acc * wy
            sy += 1
        norm = 1.0 / (f * f)
        for dx in range(d):
            v = round(row[dx] * norm)  # Python's round is half to even, as MidpointRounding.ToEven
            out[dy, dx] = 0 if v < 0 else 255 if v > 255 else v
    return out


def square(img, bx, by, bw, bh):
    """The box with its margin, padded square with paper (TypeNet.Best)."""
    m = int(0.15 * max(bw, bh))
    x0, y0 = max(0, bx - m), max(0, by - m)
    x1, y1 = min(img.shape[1], bx + bw + m), min(img.shape[0], by + bh + m)
    cw, ch = max(1, x1 - x0), max(1, y1 - y0)
    side = max(cw, ch)
    sq = np.full((side, side), 255, dtype=np.uint8)
    sq[:y1 - y0, :x1 - x0] = img[y0:y1, x0:x1]
    return sq


def crop(img, bx, by, bw, bh):
    return resize_area(square(img, bx, by, bw, bh), SIZE).astype(np.float32) / np.float32(255.0)


def load(raw=False):
    """Every checked, typed chip and gate box: (crop, shape, card, kept out). With raw, the
    square picture before the shrink stands in place of the crop."""
    rows = []
    for rsc in sorted(glob.glob(os.path.join(SRC, "sheets", "*", "*.rsc"))):
        card = os.path.basename(rsc).split("-")[0]
        try:
            j = json.load(open(rsc, encoding="utf-8"))
        except ValueError:
            continue
        sources = j.get("sources") or []
        for b in j.get("reviewBoxes") or []:
            if b.get("kind") not in ("chip", "gate") or not b.get("type"):
                continue
            if b.get("state") not in ("accepted", "fixed", "added"):
                continue
            s = int(b.get("source") or 0)
            if s < 1 or s > len(sources):
                continue
            png = os.path.join(os.path.dirname(rsc), sources[s - 1]["file"])
            if not os.path.isfile(png) or os.path.getsize(png) < 1000:
                continue  # a git LFS pointer, not a picture: run git lfs pull
            img = page(png)
            box = (int(b["x"]), int(b["y"]), int(b["width"]), int(b["height"]))
            rows.append((square(img, *box) if raw else crop(img, *box), shape(b["type"].upper()), card, card in HELD))
    return rows


class Net(nn.Module):
    def __init__(self, nc):
        super().__init__()
        self.c1 = nn.Conv2d(1, 32, 3, padding=1)
        self.c2 = nn.Conv2d(32, 64, 3, padding=1)
        self.c3 = nn.Conv2d(64, 128, 3, padding=1)
        self.f1 = nn.Linear(128 * 6 * 6, 256)
        self.f2 = nn.Linear(256, nc)

    def forward(self, x):
        x = F.max_pool2d(F.relu(self.c1(x)), 2)
        x = F.max_pool2d(F.relu(self.c2(x)), 2)
        x = F.max_pool2d(F.relu(self.c3(x)), 2)
        return self.f2(F.dropout(F.relu(self.f1(x.flatten(1))), 0.3, self.training))


def report(name, classes, logits, held):
    """Prints how a network does on the boxes kept out; logits is [n, classes]."""
    p = torch.softmax(torch.as_tensor(logits), 1)
    conf, best = p.max(1)
    known = right = sure = sure_right = 0
    for i, r in enumerate(held):
        if r[1] not in classes:
            continue
        known += 1
        ok = classes[int(best[i])] == r[1]
        right += ok
        if conf[i] >= 0.95:
            sure += 1
            sure_right += ok
    print("%s: %d boxes kept out, %d of a type the network knows; right %d; "
          "95 %% sure at %d, right %d of those" % (name, len(held), known, right, sure, sure_right))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == "shrink":
        n = int(sys.argv[2]) if len(sys.argv) > 2 else 300
        rows = load(raw=True)
        step = max(1, len(rows) // n)
        differ = worst = tried = 0
        for r in rows[::step][:n]:
            a, b = resize_area(r[0], SIZE), resize_area_slow(r[0], SIZE)
            d = int(np.abs(a.astype(int) - b.astype(int)).max())
            tried += 1
            differ += d > 0
            worst = max(worst, d)
        print("shrink: %d boxes, pictures that differ from the port of the C# loops: %d (largest difference %d grey values)" % (tried, differ, worst))
        return 1 if differ else 0
    if len(sys.argv) < 3 or sys.argv[1] not in ("train", "eval"):
        print(__doc__)
        return 2
    rows = load()
    held = [r for r in rows if r[3]]
    train = [r for r in rows if not r[3]]
    print("boxes: %d to train on, %d kept out" % (len(train), len(held)))
    if not held or not train:
        print("no boxes found: are the page pictures there (git lfs pull)?")
        return 1
    hx = torch.from_numpy(np.stack([r[0] for r in held]))[:, None]

    if sys.argv[1] == "eval":
        import onnxruntime
        path = sys.argv[2]
        classes = [l.strip() for l in open(os.path.splitext(path)[0] + ".txt", encoding="utf-8") if l.strip()]
        sess = onnxruntime.InferenceSession(path, providers=["CPUExecutionProvider"])
        logits = sess.run(None, {"x": hx.numpy().astype(np.float32)})[0]
        report(os.path.basename(path), classes, logits, held)
        return 0

    out = sys.argv[2]
    passes = int(sys.argv[3]) if len(sys.argv) > 3 else 25
    count = collections.Counter(r[1] for r in train)
    classes = sorted(c for c in count if count[c] >= 5)
    index = {c: i for i, c in enumerate(classes)}
    train = [r for r in train if r[1] in index]
    print("classes: %d (a type needs 5 boxes), boxes used: %d" % (len(classes), len(train)))
    dev = "cuda" if torch.cuda.is_available() else "cpu"
    x = torch.from_numpy(np.stack([r[0] for r in train]))[:, None].to(dev)
    y = torch.tensor([index[r[1]] for r in train]).to(dev)
    random.seed(1)
    torch.manual_seed(1)
    net = Net(len(classes)).to(dev)
    opt = torch.optim.Adam(net.parameters(), 1e-3)
    for ep in range(passes):
        net.train()
        perm = torch.randperm(len(x), device=dev)
        total = 0.0
        for i in range(0, len(x), 64):
            idx = perm[i:i + 64]
            xb = x[idx]
            dx, dy = random.randint(-3, 3), random.randint(-3, 3)  # the crop moved up to 3 pixels
            xb = torch.roll(xb, (dy, dx), (2, 3))
            loss = F.cross_entropy(net(xb), y[idx])
            opt.zero_grad()
            loss.backward()
            opt.step()
            total += float(loss) * len(idx)
        print("pass %d loss %.4f" % (ep + 1, total / len(x)))
    net.eval().cpu()
    with torch.no_grad():
        report("new network", classes, net(hx), held)
    torch.onnx.export(net, torch.zeros(1, 1, SIZE, SIZE), out, input_names=["x"], output_names=["y"],
                      dynamic_axes={"x": {0: "n"}, "y": {0: "n"}}, opset_version=17)
    # one file: this exporter puts the weights in a second file (<out>.data) beside the network;
    # the program's models are single files (git LFS takes models/*.onnx only), so the weights
    # are read back in and the network is saved again with them inside
    data = out + ".data"
    if os.path.isfile(data):
        import onnx
        onnx.save(onnx.load(out), out)
        os.remove(data)
    open(os.path.splitext(out)[0] + ".txt", "w", encoding="utf-8", newline="\n").write("\n".join(classes) + "\n")
    print("wrote", out)
    return 0


if __name__ == "__main__":
    sys.exit(main())

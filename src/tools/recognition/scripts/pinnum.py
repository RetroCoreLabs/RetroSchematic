"""Train the pin-number network: the number written beside a wire end on a chip or gate box.

Input: a folder written by `retroschematic read-wires <card> --ends <card>.tsv --crops <card>.bin`
for many cards: one line per wire end in the .tsv, one 64 x 48 grey crop per line in the .bin.

Labels (nobody has checked these, they come from what the chip allows):
  sure  - the pin the wire reader settled with a chance of 0.95 or more
  gate  - on a gate symbol whose other pins are settled and name one gate of the chip, the one
          pin of that gate that is left, when the end is on the side that pin is drawn on
The gate labels do not depend on how the number at that end was read, so they are the honest
test of the network on numbers the letter network could not read.

Result of the first run (2026-12-26, 119 cards, 13,980 sure labels, every eighth card kept
out): on the cards kept out the network gives the pin the wire reader settled at 1,461 of
1,662 ends (88 %). The wire reader had by then begun to settle the last pin of a gate itself,
so no gate label was left and nothing independent says how the network does on the numbers
the letter network cannot read. It is not in the program. With pin numbers checked by a
person (the pin boxes of cards 1002 and 3094) as labels, this script is the place to go on.

With --readings the labels are the pin numbers an agent read on the drawing (the pins.tsv
files of docs/card-readings/<card>/: source index from 0, x, y, part, pin). A line is matched
to the nearest wire end of the same part on the same page, at most MATCH pixels away; a line
with no such end is counted and left out. These labels do not come from the wire reader, so
they measure it: for the ends on the pages kept out, the script prints how many the wire
reader settled right, settled wrong and left open, next to the network's score.

With --heldout the pages kept out are the ones of tools/recognition/data/review-heldout.json
(the same pages every training keeps out), not every eighth card. Cards 1050 and 3207 hold the
test pages (2A50 page 64, SCSI sheets 6, 13 and 21): they are never trained on, whatever the
list says.

Usage: pinnum.py <folder> <out.onnx> [epochs] [--readings <docs/card-readings>]
                 [--heldout <review-heldout.json>] [--only-read]
  --only-read   train on the read labels alone (default: read labels, and the wire reader's
                own sure labels on the pages that have no reading)
"""
import csv, glob, json, os, random, sys
import numpy as np
import torch, torch.nn as nn, torch.nn.functional as F

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # python -I leaves the script's folder out
import onefile

W, H, NC = 64, 48, 40
SIDES = "LRTB"
MATCH = 12          # pixels: how far a pins.tsv point may lie from the wire end it labels
NEVER = {"1050", "3207"}  # the cards with the test pages: never trained on
# trains on the graphics card when this PyTorch can use one; DEVICE=cpu (or cuda) sets it by hand
DEV = os.environ.get("DEVICE") or ("cuda" if torch.cuda.is_available() else "cpu")


def read_labels(readings, card, rows):
    """{row index: pin} from the card's pins.tsv, and how many of its lines found no wire end."""
    path = os.path.join(readings, card, "pins.tsv")
    if not os.path.isfile(path):
        return None, 0
    ends = {}
    for i, r in enumerate(rows):
        ends.setdefault((int(r["source"]), r["part"]), []).append((int(r["x"]), int(r["y"]), i))
    label, taken, lost = {}, {}, 0
    for line in open(path, encoding="utf-8"):
        f = line.rstrip("\n").split("\t")
        if len(f) != 5 or not f[4].isdigit():
            continue
        src, x, y, part, pin = int(f[0]) + 1, int(f[1]), int(f[2]), f[3], int(f[4])
        best, bi = MATCH * MATCH + 1, -1
        for ex, ey, i in ends.get((src, part), []):
            d = (ex - x) * (ex - x) + (ey - y) * (ey - y)
            if d < best:
                best, bi = d, i
        # one wire end takes one label: the nearest line wins, the other is counted as lost
        if bi < 0 or (bi in taken and taken[bi] <= best):
            lost += 1
            continue
        if bi in taken:
            lost += 1
        taken[bi] = best
        label[bi] = pin
    return label, lost


def load(folder, readings=None, only_read=False):
    """The labelled wire ends: crops with side, pins, label kinds, cards, the page of each
    (card, source), and for a read label what the wire reader itself settled there (0 = open)."""
    xs, ys, kinds, cards, pages, settled = [], [], [], [], [], []
    lines = lost_all = 0
    for tsv in sorted(glob.glob(os.path.join(folder, "*.tsv"))):
        card = os.path.basename(tsv)[:-4]
        rows = list(csv.DictReader(open(tsv, encoding="utf-8"), delimiter="\t"))
        raw = np.fromfile(tsv[:-4] + ".bin", dtype=np.uint8)
        if raw.size != len(rows) * W * H:
            print("skip", card, raw.size, len(rows)); continue
        crops = raw.reshape(len(rows), H, W)
        boxes = {}
        for i, r in enumerate(rows):
            boxes.setdefault((r["source"], r["boxX"], r["boxY"], r["boxW"], r["boxH"]), []).append(i)
        label = {}
        for i, r in enumerate(rows):
            if r["pin"] != "0" and float(r["sure"]) >= 0.95 and r["loop"] == "0":
                label[i] = (int(r["pin"]), "sure")
        for key, idx in boxes.items():
            r0 = rows[idx[0]]
            if r0["kind"] != "gate" or "|" not in r0["gates"]:
                continue
            gates = []
            for g in r0["gates"].split("|")[0].split(";"):
                if ">" not in g: continue
                ins, out = g.split(">")
                gates.append(([int(v) for v in ins.split(",") if v], int(out)))
            done = [int(rows[i]["pin"]) for i in idx if rows[i]["pin"] != "0" and float(rows[i]["sure"]) >= 0.9]
            open_ = [i for i in idx if rows[i]["pin"] == "0"]
            if len(open_) != 1 or not done:
                continue
            fits = [g for g in gates if all(p in g[0] or p == g[1] for p in done)]
            if len(fits) != 1:
                continue
            ins, out = fits[0]
            left = [p for p in ins + [out] if p not in done]
            if len(left) != 1 or len(idx) != len(ins) + 1:
                continue
            side = rows[open_[0]]["side"]
            # the output leaves on the other side than the inputs come in
            in_sides = {rows[i]["side"] for i in idx if int(rows[i]["pin"] or 0) in ins}
            out_sides = {rows[i]["side"] for i in idx if int(rows[i]["pin"] or 0) == out}
            if left[0] == out and side in in_sides: continue
            if left[0] != out and side in out_sides: continue
            label[open_[0]] = (left[0], "gate")
        read, lost = read_labels(readings, card, rows) if readings else (None, 0)
        if read is not None:
            # a card with a reading: its read labels only, the wire reader's own are not used
            lines += len(read) + lost; lost_all += lost
            label = {i: (pin, "read") for i, pin in read.items()}
        elif only_read:
            label = {}
        for i, (pin, kind) in label.items():
            if 1 <= pin <= NC:
                xs.append((crops[i], SIDES.index(rows[i]["side"]))); ys.append(pin - 1); kinds.append(kind); cards.append(card)
                pages.append((card, int(rows[i]["source"])))
                ok = rows[i]["pin"] != "0" and rows[i]["loop"] == "0"
                settled.append(int(rows[i]["pin"]) if ok else 0)
    if readings:
        print("pins.tsv lines", lines, "matched to a wire end", lines - lost_all, "no wire end within", MATCH, "px:", lost_all)
    return xs, ys, kinds, cards, pages, settled


def held_pages(path):
    """The (card, source) pages review-heldout.json keeps out."""
    out = set()
    for p in json.load(open(path, encoding="utf-8-sig"))["pages"]:
        if p["heldOut"]:
            name, src = p["page"].rsplit("#", 1)
            out.add((os.path.basename(name).split("-")[0], int(src)))
    return out


class Net(nn.Module):
    def __init__(self):
        super().__init__()
        c = [5, 24, 48, 96, 128]
        self.convs = nn.ModuleList([nn.Conv2d(c[i], c[i + 1], 3, padding=1) for i in range(4)])
        self.bns = nn.ModuleList([nn.BatchNorm2d(c[i + 1]) for i in range(4)])
        self.fc1 = nn.Linear(128 * 3 * 4, 192)
        self.fc2 = nn.Linear(192, NC)

    def forward(self, x):
        for conv, bn in zip(self.convs, self.bns):
            x = F.max_pool2d(F.relu(bn(conv(x))), 2)
        x = F.dropout(F.relu(self.fc1(x.flatten(1))), 0.3, self.training)
        return self.fc2(x)


def tensor(items, train):
    n = len(items)
    x = np.zeros((n, 5, H, W), dtype=np.float32)
    for k, (crop, side) in enumerate(items):
        img = (255 - crop.astype(np.float32)) / 255.0
        if train:
            dx, dy = random.randint(-3, 3), random.randint(-3, 3)
            img = np.roll(np.roll(img, dx, axis=1), dy, axis=0)
            img = np.clip(img * random.uniform(0.8, 1.2), 0, 1)
        x[k, 0] = img
        x[k, 1 + side] = 1.0
    return torch.from_numpy(x)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    opts = sys.argv[1:]
    def opt(name):
        return opts[opts.index(name) + 1] if name in opts and opts.index(name) + 1 < len(opts) else None
    readings, heldout, only_read = opt("--readings"), opt("--heldout"), "--only-read" in opts
    args = [a for a in args if a not in (readings, heldout)]
    folder, out = args[0], args[1]
    epochs = int(args[2]) if len(args) > 2 else 20
    random.seed(1); torch.manual_seed(1)
    xs, ys, kinds, cards, pages, settled = load(folder, readings, only_read)
    names = sorted(set(cards))
    if heldout:
        hp = held_pages(heldout)
        is_held = [pages[i] in hp or cards[i] in NEVER for i in range(len(xs))]
    else:
        held = set(names[::8]) | NEVER  # every eighth card is kept out of training
        is_held = [cards[i] in held for i in range(len(xs))]
    tr = [i for i in range(len(xs)) if not is_held[i]]
    te = [i for i in range(len(xs)) if is_held[i]]
    KINDS = ("sure", "gate", "read")
    print("samples", len(xs), " ".join("%s %d" % (k, kinds.count(k)) for k in KINDS), "cards", len(names),
          "held-out cards", len({cards[i] for i in te}), "train", len(tr), "test", len(te), "device", DEV)
    # the wire reader itself on the read labels kept out: the number the network has to beat
    rd = [i for i in te if kinds[i] == "read"]
    if rd:
        right = sum(1 for i in rd if settled[i] == ys[i] + 1)
        none = sum(1 for i in rd if settled[i] == 0)
        print("wire reader on the %d read ends kept out: right %d, wrong %d, left open %d" % (len(rd), right, len(rd) - right - none, none))
    net = Net().to(DEV); opt_ = torch.optim.Adam(net.parameters(), 1e-3)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt_, epochs)
    for ep in range(epochs):
        net.train(); random.shuffle(tr); tot = 0
        for s in range(0, len(tr), 128):
            b = tr[s:s + 128]
            # a gate label counts three times: those are the numbers the letter network missed
            w = torch.tensor([3.0 if kinds[i] == "gate" else 1.0 for i in b], device=DEV)
            loss = (F.cross_entropy(net(tensor([xs[i] for i in b], True).to(DEV)), torch.tensor([ys[i] for i in b], device=DEV), reduction="none") * w).mean()
            opt_.zero_grad(); loss.backward(); opt_.step(); tot += loss.item() * len(b)
        sched.step()
        net.eval(); ok = {k: 0 for k in KINDS}; n = {k: 0 for k in KINDS}
        with torch.no_grad():
            for s in range(0, len(te), 512):
                b = te[s:s + 512]
                p = net(tensor([xs[i] for i in b], False).to(DEV)).argmax(1).tolist()
                for i, v in zip(b, p):
                    n[kinds[i]] += 1; ok[kinds[i]] += int(v == ys[i])
        print(f"epoch {ep + 1} loss {tot / max(1, len(tr)):.3f} held-out " + " ".join("%s %d/%d" % (k, ok[k], n[k]) for k in KINDS), flush=True)
    net.eval().cpu()
    torch.onnx.export(net, torch.zeros(1, 5, H, W), out, input_names=["x"], output_names=["logits"],
                      dynamic_axes={"x": {0: "n"}, "logits": {0: "n"}}, opset_version=17)
    onefile.one_file(out)   # the program's networks are single files; why is in onefile.py
    print("wrote", out)


if __name__ == "__main__":
    main()

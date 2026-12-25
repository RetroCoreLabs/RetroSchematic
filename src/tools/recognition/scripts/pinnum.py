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

Usage: pinnum.py <folder> <out.onnx> [epochs]
"""
import csv, glob, os, random, sys
import numpy as np
import torch, torch.nn as nn, torch.nn.functional as F

W, H, NC = 64, 48, 40
SIDES = "LRTB"


def load(folder):
    xs, ys, kinds, cards = [], [], [], []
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
        for i, (pin, kind) in label.items():
            if 1 <= pin <= NC:
                xs.append((crops[i], SIDES.index(rows[i]["side"]))); ys.append(pin - 1); kinds.append(kind); cards.append(card)
    return xs, ys, kinds, cards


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
    folder, out = sys.argv[1], sys.argv[2]
    epochs = int(sys.argv[3]) if len(sys.argv) > 3 else 20
    random.seed(1); torch.manual_seed(1)
    xs, ys, kinds, cards = load(folder)
    names = sorted(set(cards))
    held = set(names[::8])  # every eighth card is kept out of training
    tr = [i for i in range(len(xs)) if cards[i] not in held]
    te = [i for i in range(len(xs)) if cards[i] in held]
    print("samples", len(xs), "sure", kinds.count("sure"), "gate", kinds.count("gate"), "cards", len(names), "held out", len(held), "train", len(tr), "test", len(te))
    net = Net(); opt = torch.optim.Adam(net.parameters(), 1e-3)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, epochs)
    for ep in range(epochs):
        net.train(); random.shuffle(tr); tot = 0
        for s in range(0, len(tr), 128):
            b = tr[s:s + 128]
            # a gate label counts three times: those are the numbers the letter network missed
            w = torch.tensor([3.0 if kinds[i] == "gate" else 1.0 for i in b])
            loss = (F.cross_entropy(net(tensor([xs[i] for i in b], True)), torch.tensor([ys[i] for i in b]), reduction="none") * w).mean()
            opt.zero_grad(); loss.backward(); opt.step(); tot += loss.item() * len(b)
        sched.step()
        net.eval(); ok = {"sure": 0, "gate": 0}; n = {"sure": 0, "gate": 0}
        with torch.no_grad():
            for s in range(0, len(te), 512):
                b = te[s:s + 512]
                p = net(tensor([xs[i] for i in b], False)).argmax(1).tolist()
                for i, v in zip(b, p):
                    n[kinds[i]] += 1; ok[kinds[i]] += int(v == ys[i])
        print(f"epoch {ep + 1} loss {tot / max(1, len(tr)):.3f} held-out sure {ok['sure']}/{n['sure']} gate {ok['gate']}/{n['gate']}", flush=True)
    net.eval()
    torch.onnx.export(net, torch.zeros(1, 5, H, W), out, input_names=["x"], output_names=["logits"],
                      dynamic_axes={"x": {0: "n"}, "logits": {0: "n"}}, opset_version=17)
    print("wrote", out)


main()

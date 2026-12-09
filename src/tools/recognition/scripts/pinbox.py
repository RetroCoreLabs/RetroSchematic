"""Read a pin number from its whole box, without cutting the ink into pieces first.

The piece cutter fails on a third of the pin boxes of card 1002 (docs/PLAN.md: broken faint
strokes, digits joined to each other or to a wire). This network sees the box picture (with a
small margin) and gives two answers: the tens digit (none, 1, 2, 3, 4, ...) and the units digit.

Usage: python -I pinbox.py <sheet.rsc> <page.png> <out.onnx> [split_x]
Trains on boxes left of split_x (default: the middle), scores the boxes right of it.
"""
import site, sys
sys.path.append(site.getusersitepackages())
import json, os, random
import numpy as np, cv2, torch, torch.nn as nn

H, W, PAD = 32, 64, 6
TENS = 7  # class 0 = no tens digit, 1..6 = tens 1..6


def crop(g, b, dx=0, dy=0):
    x0 = int(b["x"]) - PAD + dx; y0 = int(b["y"]) - PAD + dy
    x1 = int(b["x"] + b["width"]) + PAD + dx; y1 = int(b["y"] + b["height"]) + PAD + dy
    c = g[max(0, y0):max(0, y1), max(0, x0):max(0, x1)]
    if c.size == 0:
        c = np.full((H, W), 255, np.uint8)
    h, w = c.shape
    s = min(H / h, W / w)
    r = cv2.resize(c, (max(1, int(w * s)), max(1, int(h * s))))
    out = np.full((H, W), 255, np.uint8)
    out[(H - r.shape[0]) // 2:(H - r.shape[0]) // 2 + r.shape[0], (W - r.shape[1]) // 2:(W - r.shape[1]) // 2 + r.shape[1]] = r
    return (255 - out).astype(np.float32)[None] / 255.0


def label(t):
    n = int(t)
    return (n // 10, n % 10)


class Net(nn.Module):
    def __init__(self):
        super().__init__()
        self.f = nn.Sequential(nn.Conv2d(1, 16, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Conv2d(16, 32, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Conv2d(32, 64, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Flatten(), nn.Linear(64 * 4 * 8, 128), nn.ReLU(), nn.Dropout(0.3))
        self.tens = nn.Linear(128, TENS); self.units = nn.Linear(128, 10)

    def forward(self, x):
        z = self.f(x)
        return self.tens(z), self.units(z)


def main():
    rsc, png, out = sys.argv[1:4]
    d = json.load(open(rsc, encoding="utf-8"))
    g = cv2.imread(png, 0)
    split = int(sys.argv[4]) if len(sys.argv) > 4 else g.shape[1] // 2
    boxes = [b for b in d["reviewBoxes"] if b["kind"] == "pin" and b.get("source") == 1 and b.get("state") != "rejected"
             and b.get("text", "").isdigit() and int(b["text"]) < 10 * TENS and (b.get("state") == "accepted" or not b.get("ask"))]
    tr = [b for b in boxes if b["x"] + b["width"] / 2 < split]
    te = [b for b in boxes if b["x"] + b["width"] / 2 >= split]
    # EXTRA="harvest.json;page.png;..." (pinharvest.py output): its kept numbers train too
    trs = [(g, b) for b in tr]
    ex = os.environ.get("EXTRA", "").split(";")
    for k in range(0, len(ex) - 1, 2):
        gx = cv2.imread(ex[k + 1], 0)
        for q in json.load(open(ex[k], encoding="utf-8"))["kept"]:
            x, y, w, h = q["box"]
            if int(q["text"]) < 10 * TENS:
                trs.append((gx, {"x": x, "y": y, "width": w, "height": h, "text": q["text"]}))
    random.seed(1); torch.manual_seed(1)
    net = Net(); opt = torch.optim.Adam(net.parameters(), 1e-3); lf = nn.CrossEntropyLoss()
    steps = int(os.environ.get("STEPS", "3000"))
    for step in range(steps):
        bs = random.choices(trs, k=32)
        X = np.stack([crop(gg, b, random.randint(-3, 3), random.randint(-3, 3)) for gg, b in bs])
        bs = [b for _, b in bs]
        t = torch.tensor([label(b["text"])[0] for b in bs]); u = torch.tensor([label(b["text"])[1] for b in bs])
        a, c = net(torch.from_numpy(X))
        loss = lf(a, t) + lf(c, u)
        opt.zero_grad(); loss.backward(); opt.step()
    net.eval()
    X = np.stack([crop(g, b) for b in te])
    a, c = net(torch.from_numpy(X))
    got = [str(int(i) * 10 + int(j)) for i, j in zip(a.argmax(1), c.argmax(1))]
    right = sum(1 for b, s in zip(te, got) if s == b["text"])
    torch.onnx.export(net, torch.from_numpy(X[:1]), out, input_names=["x"], output_names=["tens", "units"], dynamic_axes={"x": {0: "n"}})
    res = {"train boxes": len(trs), "test boxes": len(te), "right": right}
    # PIECES=<digit reader .onnx> (pindigits.py): read by pieces where the piece count matches
    # the digit count the whole-box reader saw, otherwise keep the whole-box answer
    if os.environ.get("PIECES"):
        import onnxruntime as ort
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        from pinharvest import pieces_of
        from pindigits import in_box, crops
        sp = ort.InferenceSession(os.environ["PIECES"], providers=["CPUExecutionProvider"])
        pcs = pieces_of(g); both = 0; used = 0
        for b, s in zip(te, got):
            pc = in_box(pcs, b)
            if pc and len(pc) == len(s):
                r = sp.run(None, {sp.get_inputs()[0].name: crops(g, pc)})[0][:, :10].argmax(1)
                s = "".join(str(int(i)) for i in r); used += 1
            both += s == b["text"]
        res["pieces used"] = used; res["combined right"] = both
    print(json.dumps(res))


if __name__ == "__main__":
    main()

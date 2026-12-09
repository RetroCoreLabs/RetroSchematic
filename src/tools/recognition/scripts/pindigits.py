"""A digit network for pin numbers, trained on the checked pin boxes of a card (docs/PLAN.md, "Full
reading of a new scan", step 2; owner 2026-12-09: Python like the other networks; first score on a
split of card 1002, later on an unseen card).

Labelled digits: in each checked pin box (state accepted, or text agreed by the two readers), the
ink pieces of pin-digit size with long lines taken out (as pinharvest.py); when their count equals
the number of digits, piece k gets digit k. Boxes whose centre is left of SPLIT x are training,
the rest are scored. Score = whole pin numbers read right on the scored boxes (every digit right
and the piece count right), next to the old letter network on the same boxes.

usage: python -I pindigits.py <card.rsc> <page.png> <letters.onnx> <out.onnx> [split x]
prints one JSON line with the counts; writes the new network as ONNX (input "x" [n,1,32,32],
output [n,10])."""
import site, sys
sys.path.append(site.getusersitepackages())
import json, random
import numpy as np, cv2, onnxruntime as ort, torch, torch.nn as nn
sys.path.insert(0, __import__("os").path.dirname(__file__))
from pinharvest import pieces_of, WIN, SZ

random.seed(1); torch.manual_seed(1); np.random.seed(1)


def crops(g, pcs):
    pad = cv2.copyMakeBorder(g, WIN, WIN, WIN, WIN, cv2.BORDER_CONSTANT, value=255)
    X = np.zeros((len(pcs), 1, SZ, SZ), np.float32)
    for k, (x, y, w, h) in enumerate(pcs):
        cx, cy = int(x + w / 2) + WIN, int(y + h / 2) + WIN
        c = pad[cy - WIN // 2:cy + WIN // 2, cx - WIN // 2:cx + WIN // 2]
        X[k, 0] = (255 - cv2.resize(c, (SZ, SZ), interpolation=cv2.INTER_AREA)).astype(np.float32) / 255
    return X


def in_box(pcs, b):
    out = [p for p in pcs if b["x"] <= p[0] + p[2] / 2 <= b["x"] + b["width"] and b["y"] <= p[1] + p[3] / 2 <= b["y"] + b["height"]]
    return sorted(out, key=lambda p: p[0])


class Net(nn.Module):
    def __init__(self):
        super().__init__()
        self.f = nn.Sequential(nn.Conv2d(1, 16, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Conv2d(16, 32, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Conv2d(32, 64, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
                               nn.Flatten(), nn.Linear(64 * 16, 64), nn.ReLU(), nn.Dropout(0.3), nn.Linear(64, 10))

    def forward(self, x):
        return self.f(x)


def shift(X):
    """Small moves and thickness changes, so the network does not learn one pen stroke."""
    out = np.empty_like(X)
    for i in range(len(X)):
        m = cv2.warpAffine(X[i, 0], np.float32([[1, 0, random.uniform(-2, 2)], [0, 1, random.uniform(-2, 2)]]), (SZ, SZ))
        r = random.random()
        if r < 0.25:
            m = cv2.dilate(m, np.ones((2, 2), np.uint8))
        elif r < 0.5:
            m = cv2.erode(m, np.ones((2, 2), np.uint8))
        out[i, 0] = m
    return out


def main():
    rsc, png, old, out = sys.argv[1:5]
    split = int(sys.argv[5]) if len(sys.argv) > 5 else None
    d = json.load(open(rsc, encoding="utf-8"))
    g = cv2.imread(png, 0)
    W = g.shape[1]
    split = split or W // 2
    pcs = pieces_of(g)
    boxes = [b for b in d["reviewBoxes"] if b["kind"] == "pin" and b.get("source") == 1 and b.get("state") != "rejected"
             and b.get("text") and (b.get("state") == "accepted" or not b.get("ask"))]
    tr, te = [], []
    for b in boxes:
        (tr if b["x"] + b["width"] / 2 < split else te).append(b)
    Xs, ys, skipped = [], [], 0
    for b in tr:
        p = in_box(pcs, b)
        if len(p) != len(b["text"]):
            skipped += 1; continue
        Xs.append(crops(g, p)); ys += [int(c) for c in b["text"]]
    X = np.concatenate(Xs); y = np.array(ys)
    net = Net(); opt = torch.optim.Adam(net.parameters(), 1e-3); lossf = nn.CrossEntropyLoss()
    for step in range(1500):
        idx = np.random.randint(0, len(X), 64)
        xb = torch.from_numpy(shift(X[idx])); yb = torch.from_numpy(y[idx])
        opt.zero_grad(); l = lossf(net(xb), yb); l.backward(); opt.step()
    net.eval()
    torch.onnx.export(net, torch.zeros(1, 1, SZ, SZ), out, input_names=["x"], output_names=["y"],
                      dynamic_axes={"x": {0: "n"}, "y": {0: "n"}}, dynamo=False)
    s_new = ort.InferenceSession(out, providers=["CPUExecutionProvider"])
    s_old = ort.InferenceSession(old, providers=["CPUExecutionProvider"])
    res = {"train boxes": len(tr), "train boxes used": len(tr) - skipped, "train digits": len(y), "test boxes": len(te),
           "test no piece": 0, "test wrong piece count": 0, "new right": 0, "old right": 0, "split x": split}
    for b in te:
        p = in_box(pcs, b)
        if not p:
            res["test no piece"] += 1; continue
        if len(p) != len(b["text"]):
            res["test wrong piece count"] += 1; continue
        c = crops(g, p)
        n = "".join(str(int(i)) for i in s_new.run(None, {"x": c})[0].argmax(1))
        o = "".join(str(int(i)) for i in s_old.run(None, {s_old.get_inputs()[0].name: c})[0][:, :10].argmax(1))
        res["new right"] += n == b["text"]; res["old right"] += o == b["text"]
    print(json.dumps(res))


if __name__ == "__main__":
    main()

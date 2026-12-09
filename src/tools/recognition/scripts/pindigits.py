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
import json, os, random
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
                               nn.Flatten(), nn.Linear(64 * 16, 64), nn.ReLU(), nn.Dropout(0.3), nn.Linear(64, 11))

    def forward(self, x):
        return self.f(x)


class LetterNet(nn.Module):
    """The letter network's own layout (models/letters-A.onnx: three 3x3 convolutions with 2x2
    pooling, 128 wide, 39 classes); from_onnx loads its weights, keeping the digit rows of the
    last layer, so training starts from what it already knows."""
    def __init__(self):
        super().__init__()
        self.c1 = nn.Conv2d(1, 16, 3, padding=1); self.c2 = nn.Conv2d(16, 32, 3, padding=1)
        self.c3 = nn.Conv2d(32, 64, 3, padding=1); self.fc = nn.Linear(1024, 128); self.out = nn.Linear(128, 11)
        self.drop = nn.Dropout(0.3)

    def forward(self, x):
        p = nn.functional.max_pool2d
        x = p(torch.relu(self.c1(x)), 2); x = p(torch.relu(self.c2(x)), 2); x = p(torch.relu(self.c3(x)), 2)
        return self.out(self.drop(torch.relu(self.fc(torch.flatten(x, 1)))))

    def from_onnx(self, path):
        import onnx
        from onnx import numpy_helper as nh
        w = {i.name: torch.from_numpy(nh.to_array(i).copy()) for i in onnx.load(path).graph.initializer}
        with torch.no_grad():
            for conv, (a, b) in ((self.c1, ("onnx::Conv_43", "onnx::Conv_44")), (self.c2, ("onnx::Conv_46", "onnx::Conv_47")),
                                 (self.c3, ("onnx::Conv_49", "onnx::Conv_50"))):
                conv.weight.copy_(w[a]); conv.bias.copy_(w[b])
            self.fc.weight.copy_(w["fc.weight"]); self.fc.bias.copy_(w["fc.bias"])
            # digits 0-9 keep their rows; row 10 ("not a digit") starts from nothing
            self.out.weight[:10].copy_(w["out.weight"][:10]); self.out.bias[:10].copy_(w["out.bias"][:10])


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
    # "not a digit" (class 10): pieces on the training half that lie in no pin or code box
    inbox = lambda p, b: b["x"] - 4 <= p[0] + p[2] / 2 <= b["x"] + b["width"] + 4 and b["y"] - 4 <= p[1] + p[3] / 2 <= b["y"] + b["height"] + 4
    allb = [b for b in d["reviewBoxes"] if b["kind"] in ("pin", "code") and b.get("source") == 1]
    neg = [p for p in pcs if p[0] + p[2] / 2 < split and not any(inbox(p, b) for b in allb)]
    random.shuffle(neg); neg = neg[:int(float(os.environ.get("NEGRATIO", "1")) * len(ys))]
    nneg = len(neg)
    Xs.append(crops(g, neg)); ys += [10] * nneg
    X = np.concatenate(Xs); y = np.array(ys)
    if os.environ.get("START") == "letters":
        # start from the letter network; prove the rebuilt weights give the .onnx digit scores
        net = LetterNet(); net.from_onnx(old); net.eval()
        so = ort.InferenceSession(old, providers=["CPUExecutionProvider"])
        diff = float(np.abs(net(torch.from_numpy(X[:32])).detach().numpy()[:, :10] - so.run(None, {so.get_inputs()[0].name: X[:32]})[0][:, :10]).max())
        if diff > 1e-3:
            raise RuntimeError(f"the rebuilt letter network differs from the .onnx file by {diff}")
        print("rebuilt letter network, largest difference", diff)
        net.train(); lr = 2e-4
    else:
        net = Net(); lr = 1e-3
    opt = torch.optim.Adam(net.parameters(), lr); lossf = nn.CrossEntropyLoss()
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
        n = "".join("?" if int(i) == 10 else str(int(i)) for i in s_new.run(None, {"x": c})[0].argmax(1))
        o = "".join(str(int(i)) for i in s_old.run(None, {s_old.get_inputs()[0].name: c})[0][:, :10].argmax(1))
        res["new right"] += n == b["text"]; res["old right"] += o == b["text"]
    res["train not-a-digit pieces"] = nneg
    tneg = [p for p in pcs if p[0] + p[2] / 2 >= split and not any(inbox(p, b) for b in allb)]
    if tneg and s_new.get_outputs()[0].shape[1] == 11:
        r = s_new.run(None, {"x": crops(g, tneg)})[0].argmax(1)
        res["test pieces in no box"] = len(tneg); res["of them read not a digit"] = int((r == 10).sum())
    print(json.dumps(res))


if __name__ == "__main__":
    main()

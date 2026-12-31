"""Teach the letter network a new hand, starting from the network in use.

The pages and letter piles that train3.py learned from were work files outside the repository and
are not kept, so the network cannot be trained again from nothing. This script goes on from the
network's own weights instead:

 - NEW letters: pieces cut from pages in the new hand (harvestpages.py), sorted into look-alike
   piles (cluster.py) and each pile named by eye (names file: "<pile> <name>", name = one of 0-9,
   A-Z, x = not a single character; a pile named "-" or not listed is left out). They are learned
   with their names.
 - OLD pages: pieces cut the same way from pages the network already reads. They have no names.
   The new network is held to give the same answer (all 39 scores) as the old network on each of
   them, also when the window is moved a few pixels, as the sliding code reader does.

Chosen: the pass with the most new letters right on the new pictures kept out of training; with
codes, the pass with the most kept-out codes right.
Measured and printed at the end, on pictures never trained on: new letters right (old network and
new network), and on old pieces how often the new network's first answer is the old network's.

 - CODES: position codes written across the inside of a chip box, their characters often joined
   into one blob ("26A"), which no cut into pieces can name. Each is a picture, the box of the
   writing in it, and the code read by eye. The sliding code reader (PageAnalyser.Slide) asks the
   network at windows along the writing's middle line; here the same windows are taken, the known
   code is laid over them (the split into characters the network likes best, held near equal
   widths), and the window at each character's middle is learned with that character.

Usage: python -I lettertune.py <old.onnx> <out.onnx> <result.json> --old <harvestdir> [...] --new <harvestdir> <names> [...]
           [--codes <cuts.json> <read.txt> <numbers> <letters>] [--texts <texts.json>]
  texts.json: [{"picture":..., "box":[x,y,w,h], "text":..., "keptOut":true|false}, ...] other joined
  writing (chip type notes; the multiplication sign is written x and learned as "not a character");
  learned like the codes, those kept out are left alone for measuring elsewhere.
  A new harvest's file numbers (pages.json) decide what is kept out: every 6th picture of pages.
  cuts.json: [[picture, x, y, w, h], ...] the box of the writing; read.txt: "<index> <code>" per line
  ("-" = no code read, left out); numbers such as 1-34 and letters such as ABCDEFGH say which codes
  the board allows. Every 6th code is kept out, and on those the sliding reader's own rule is run
  with the old and the new network: codes right is printed.
Environment: PASSES (default 12), NEWREP (how many times a new letter is shown per pass, default 3),
EVERYPASS=1 (also write each pass's network as <out>.pass<N>.onnx, to pick one by a measure of your own).
"""
import site, sys, os, json, time
sys.path.append(site.getusersitepackages())
import numpy as np, cv2, torch, torch.nn as nn, torch.nn.functional as F, onnx, onnxruntime as ort
from onnx import numpy_helper

CLASSES = list("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ") + ["sub0", "sub1", "x"]
CI = {c: i for i, c in enumerate(CLASSES)}


class Net(nn.Module):
    """train.py's network with each batch-norm folded into its convolution, as the .onnx file stores it."""

    def __init__(self, n=len(CLASSES)):
        super().__init__()
        self.c1 = nn.Conv2d(1, 16, 3, padding=1); self.c2 = nn.Conv2d(16, 32, 3, padding=1)
        self.c3 = nn.Conv2d(32, 64, 3, padding=1)
        self.fc = nn.Linear(64 * 4 * 4, 128); self.out = nn.Linear(128, n); self.dp = nn.Dropout(0.3)

    def forward(self, x):
        x = F.max_pool2d(F.relu(self.c1(x)), 2)
        x = F.max_pool2d(F.relu(self.c2(x)), 2)
        x = F.max_pool2d(F.relu(self.c3(x)), 2)
        return self.out(self.dp(F.relu(self.fc(x.flatten(1)))))


def rebuild(path):
    """The .onnx letter network -> a Net with the same weights."""
    m = onnx.load(path)
    init = {t.name: numpy_helper.to_array(t).copy() for t in m.graph.initializer}
    convs = [n for n in m.graph.node if n.op_type == "Conv"]
    net = Net()
    for layer, node in zip((net.c1, net.c2, net.c3), convs):
        layer.weight.data = torch.tensor(init[node.input[1]]); layer.bias.data = torch.tensor(init[node.input[2]])
    for layer, name in ((net.fc, "fc"), (net.out, "out")):
        layer.weight.data = torch.tensor(init[name + ".weight"]); layer.bias.data = torch.tensor(init[name + ".bias"])
    return net


def shifted(x, rng_max=4):
    """Each picture moved by up to rng_max pixels each way (paper comes in at the edge)."""
    n = len(x); dx = torch.randint(-rng_max, rng_max + 1, (n,)); dy = torch.randint(-rng_max, rng_max + 1, (n,))
    p = F.pad(x, (rng_max, rng_max, rng_max, rng_max))
    idx = torch.arange(32)
    rows = (idx[None, :] + rng_max - dy[:, None]); cols = (idx[None, :] + rng_max - dx[:, None])
    return p[torch.arange(n)[:, None, None], 0, rows[:, :, None], cols[:, None, :]][:, None]


WIN, SZ = 48, 32


def code_windows(g, x, y, w, h):
    """The windows the sliding reader asks about: every 2 px along the middle line of the writing."""
    cy = y + h // 2
    half = WIN // 2
    p = cv2.copyMakeBorder(g, half, half, half, half, cv2.BORDER_CONSTANT, value=255)
    xs = list(range(x, x + w + 1, 2))
    out = np.zeros((len(xs), SZ, SZ), np.float32)
    for i, cx in enumerate(xs):
        cxx = min(max(cx, 0), g.shape[1] - 1); cyy = min(max(cy, 0), g.shape[0] - 1)
        c = cv2.resize(p[cyy:cyy + WIN, cxx:cxx + WIN], (SZ, SZ), interpolation=cv2.INTER_AREA)
        out[i] = (255 - c).astype(np.float32) / 255.0
    return out


def splits(w, h, n):
    """Every split of a writing w wide into n characters, each 0.25 to 1.1 heights wide, cuts every 2 px
    (PageAnalyser.Slide's rule). Gives lists of (from, to) measured from the writing's left edge."""
    mn, mx = 0.25 * h, 1.1 * h
    res = []
    def go(start, left, acc):
        if left == 1:
            if mn <= w - start <= mx: res.append(acc + [(start, w)])
            return
        for c in range(0, w + 1, 2):
            if mn <= c - start <= mx: go(c, left - 1, acc + [(start, c)])
    go(0, n, [])
    return res


def at(seg):
    return int(round((seg[0] + seg[1]) / 2.0 / 2.0))   # the window nearest the character's middle


def slide_read(lp, w, h, numbers, letters):
    """PageAnalyser.Slide: the best code of 2 or 3 characters; the letter is the board letter the last
    window likes best; the score is the mean per character."""
    best, code = -99.0, None
    nwin = lp.shape[0]
    for n in (2, 3):
        for sp in splits(w, h, n):
            idx = [min(nwin - 1, at(s)) for s in sp]
            li = max(letters, key=lambda l: lp[idx[-1], CI[l]])
            for num in numbers:
                st = str(num)
                if len(st) != n - 1: continue
                sc = (lp[idx[-1], CI[li]] + sum(lp[idx[k], CI[st[k]]] for k in range(n - 1))) / n
                if sc > best: best, code = sc, st + li
    return code


def lay_over(lp, w, h, text):
    """The split into len(text) characters the network likes best for a known text, held near equal widths."""
    n = len(text); best, pick = -1e9, None
    for sp in splits(w, h, n):
        idx = [min(lp.shape[0] - 1, at(s)) for s in sp]
        sc = sum(lp[idx[k], CI[text[k]]] for k in range(n)) - 1.0 * sum(abs((b - a) - w / n) for a, b in sp) / h
        if sc > best: best, pick = sc, idx
    return pick


def lay_over_long(lp, w, h, text):
    """As lay_over, for a text of any length (a chip type note): cuts every 2 px, each character 0.25 to
    1.1 heights wide, held near equal widths. Gives the window of each character, or None."""
    n = len(text); P = w // 2 + 1
    mn, mx = max(1, int(0.25 * h / 2)), max(2, int(1.1 * h / 2))
    even = w / n / 2.0
    NEG = -1e9
    dp = np.full((n + 1, P), NEG); dp[0, 0] = 0.0; back = np.zeros((n + 1, P), np.int32)
    for k in range(1, n + 1):
        ci = CI[text[k - 1]]
        for b in range(P):
            for d in range(mn, mx + 1):
                a = b - d
                if a < 0 or dp[k - 1, a] <= NEG / 2: continue
                v = dp[k - 1, a] + lp[min(lp.shape[0] - 1, (a + b) // 2), ci] - 2.0 * abs(d - even) / h
                if v > dp[k, b]: dp[k, b] = v; back[k, b] = a
    if dp[n, P - 1] <= NEG / 2: return None
    idx, b = [], P - 1
    for k in range(n, 0, -1):
        a = back[k, b]; idx.append(min(lp.shape[0] - 1, (a + b) // 2)); b = a
    return idx[::-1]


def main():
    a = sys.argv[1:]
    old_path, out_path, res_path = a[0], a[1], a[2]
    olds, news, codes, texts, i = [], [], None, None, 3
    while i < len(a):
        if a[i] == "--old": olds.append(a[i + 1]); i += 2
        elif a[i] == "--new": news.append((a[i + 1], a[i + 2])); i += 3
        elif a[i] == "--codes": codes = a[i + 1:i + 5]; i += 5
        elif a[i] == "--texts": texts = a[i + 1]; i += 2
        else: sys.exit(__doc__)
    PASSES = int(os.environ.get("PASSES", "12")); NEWREP = int(os.environ.get("NEWREP", "3"))
    torch.manual_seed(0); np.random.seed(0)
    t0 = time.time()

    # the old network, and proof that the rebuilt one answers as the file does
    teacher = rebuild(old_path).eval()
    sess = ort.InferenceSession(old_path, providers=["CPUExecutionProvider"])

    Xo, heldo = [], []
    for d in olds:
        z = np.load(d + "/pieces.npz"); Xo.append(z["X"]); heldo.append(z["meta"][:, 0] % 6 == 5)
    Xo = np.concatenate(Xo); heldo = np.concatenate(heldo)
    probe = Xo[:2000, None].astype(np.float32) / 255.0
    with torch.no_grad():
        diff = float(np.abs(teacher(torch.tensor(probe)).numpy() - sess.run(None, {"x": probe})[0]).max())
    print("rebuilt network against the file, largest difference in a score:", diff)
    if diff > 1e-3: sys.exit("the rebuilt network does not answer as the file does")

    Xn, Yn, heldn = [], [], []
    for d, names in news:
        z = np.load(d + "/pieces.npz"); assign = np.load(d + "/clusters.npz")["assign"]
        nm = {}
        for l in open(names, encoding="utf-8"):
            p = l.split()
            if len(p) == 2 and not l.startswith("#") and p[1] != "-": nm[int(p[0])] = CI[p[1]]
        lab = np.array([nm.get(int(g), -1) for g in assign]); k = lab >= 0
        Xn.append(z["X"][k]); Yn.append(lab[k]); heldn.append(z["meta"][k, 0] % 6 == 5)
    Xn = np.concatenate(Xn); Yn = np.concatenate(Yn); heldn = np.concatenate(heldn)

    def f32(x): return torch.tensor(x[:, None].astype(np.float32) / 255.0)
    Xo_tr, Xo_va = f32(Xo[~heldo]), f32(Xo[heldo])
    Xn_tr, Yn_tr = f32(Xn[~heldn]), torch.tensor(Yn[~heldn])
    Xn_va, Yn_va = f32(Xn[heldn]), Yn[heldn]
    print("old pieces: train", len(Xo_tr), "kept out", len(Xo_va), " new letters: train", len(Xn_tr), "kept out", len(Xn_va), flush=True)

    def answers(net, X):
        net.eval()
        with torch.no_grad():
            r = torch.cat([net(X[i:i + 8192]).argmax(1) for i in range(0, len(X), 8192)]).numpy()
        return r

    # the codes: their windows, and which are kept out
    C = []
    if codes:
        cuts = json.load(open(codes[0])); lo, hi = codes[2].split("-"); numbers = list(range(int(lo), int(hi) + 1)); letters = codes[3]
        pics = {}
        for l in open(codes[1], encoding="utf-8"):
            p = l.split()
            if len(p) != 2 or p[1] == "-": continue
            k = int(p[0]); pic, x, y, w, h = cuts[k]
            if pic not in pics: pics[pic] = cv2.imread(pic, cv2.IMREAD_GRAYSCALE)
            C.append({"k": k, "text": p[1].upper(), "w": w, "h": h, "win": torch.tensor(code_windows(pics[pic], x, y, w, h))[:, None], "held": k % 6 == 5})
        print("codes read by eye:", len(C), "kept out", sum(c["held"] for c in C), flush=True)
    # other joined texts (chip type notes): learned like the codes; those marked kept out are not learned
    if texts:
        pics = {}
        for t in json.load(open(texts)):
            pic, (x, y, w, h) = t["picture"], t["box"]
            if pic not in pics: pics[pic] = cv2.imread(pic, cv2.IMREAD_GRAYSCALE)
            C.append({"k": -1, "text": t["text"], "w": w, "h": h, "win": torch.tensor(code_windows(pics[pic], x, y, w, h))[:, None], "held": bool(t.get("keptOut")), "note": True})
        print("with the other texts:", len(C), flush=True)

    def logp(net, win):
        net.eval()
        with torch.no_grad():
            return torch.log(F.softmax(net(win), 1) + 1e-6).numpy()

    def codes_right(net):
        held = [c for c in C if c["held"] and not c.get("note")]
        return sum(slide_read(logp(net, c["win"]), c["w"], c["h"], numbers, letters) == c["text"] for c in held), len(held)

    def code_samples(net):
        """Windows at each character's middle (and 2 px to each side) of the codes not kept out."""
        X, Y = [], []
        for c in C:
            if c["held"]: continue
            idx = (lay_over_long if c.get("note") else lay_over)(logp(net, c["win"]), c["w"], c["h"], c["text"])
            if idx is None: continue
            for k, i in enumerate(idx):
                for d in (-1, 0, 1):
                    j = min(len(c["win"]) - 1, max(0, i + d)); X.append(c["win"][j]); Y.append(CI[c["text"][k]])
        return torch.stack(X), torch.tensor(Y)

    old_on_new = float((answers(teacher, Xn_va) == Yn_va).mean())
    if C: print("codes right on the kept-out codes, old network:", codes_right(teacher), flush=True)
    old_first = answers(teacher, Xo_va)

    net = rebuild(old_path)
    opt = torch.optim.Adam(net.parameters(), 5e-4)
    B = 256
    steps = (len(Xn_tr) * NEWREP + B - 1) // B
    sched = torch.optim.lr_scheduler.OneCycleLR(opt, 1e-3, total_steps=PASSES * steps)
    best, best_state, log = -1.0, None, []
    for ep in range(PASSES):
        if C:
            Xc, Yc = code_samples(net if ep else teacher)   # laid over again each pass, with the network as it is
        net.train()
        for s in range(steps):
            xn_i = torch.randint(len(Xn_tr), (B,)); xo_i = torch.randint(len(Xo_tr), (B,))
            xn = shifted(Xn_tr[xn_i], 2); xo = shifted(Xo_tr[xo_i], 4)
            xn = (xn * torch.empty(B, 1, 1, 1).uniform_(0.7, 1.2) + torch.randn_like(xn) * 0.05).clamp(0, 1)
            with torch.no_grad():
                t = F.softmax(teacher(xo), 1)
            loss_new = F.cross_entropy(net(xn), Yn_tr[xn_i])
            loss_old = F.kl_div(F.log_softmax(net(xo), 1), t, reduction="batchmean")
            loss = loss_new + 2.0 * loss_old
            if C:
                ci = torch.randint(len(Xc), (B // 2,))
                xc = (Xc[ci] * torch.empty(B // 2, 1, 1, 1).uniform_(0.7, 1.2) + torch.randn(B // 2, 1, 32, 32) * 0.05).clamp(0, 1)
                loss = loss + F.cross_entropy(net(xc), Yc[ci])
            opt.zero_grad(); loss.backward(); opt.step(); sched.step()
        acc = float((answers(net, Xn_va) == Yn_va).mean()); same = float((answers(net, Xo_va) == old_first).mean())
        log.append({"pass": ep, "new_loss": round(loss_new.item(), 3), "old_loss": round(loss_old.item(), 4), "new_right": round(acc, 4), "old_same": round(same, 4)})
        if C:
            r, n = codes_right(net); log[-1]["codes_right"] = r; log[-1]["codes_kept_out"] = n
            acc = r / max(1, n) + acc / 100.0   # with codes: the pass with the most kept-out codes right
        print(log[-1], round(time.time() - t0), flush=True)
        if acc > best:
            best, best_ep, best_state = acc, ep, {k: v.clone() for k, v in net.state_dict().items()}
        if os.environ.get("EVERYPASS") == "1":
            net.eval()
            torch.onnx.export(net, torch.zeros(1, 1, 32, 32), out_path[:-5] + ".pass%d.onnx" % ep, input_names=["x"], output_names=["logits"],
                              dynamic_axes={"x": {0: "n"}, "logits": {0: "n"}}, opset_version=17, dynamo=False)
    net.load_state_dict(best_state); net.eval()
    torch.onnx.export(net, torch.zeros(1, 1, 32, 32), out_path, input_names=["x"], output_names=["logits"],
                      dynamic_axes={"x": {0: "n"}, "logits": {0: "n"}}, opset_version=17, dynamo=False)
    s2 = ort.InferenceSession(out_path, providers=["CPUExecutionProvider"])
    def onnx_first(X): return np.concatenate([s2.run(None, {"x": X[i:i + 8192].numpy()})[0].argmax(1) for i in range(0, len(X), 8192)])
    pn = onnx_first(Xn_va); po = onnx_first(Xo_va)
    per = {}
    for t, q in zip(Yn_va, pn):
        c = CLASSES[t]; per.setdefault(c, [0, 0]); per[c][1] += 1; per[c][0] += int(t == q)
    res = {"old_network": os.path.basename(old_path), "old_pieces_train": len(Xo_tr), "old_pieces_kept_out": len(Xo_va),
           "new_letters_train": len(Xn_tr), "new_letters_kept_out": len(Xn_va), "passes": log, "chosen_pass": best_ep,
           "new_letters_right_old_network": round(old_on_new, 4), "new_letters_right_new_network": round(float((pn == Yn_va).mean()), 4),
           "old_pieces_same_first_answer": round(float((po == old_first).mean()), 4),
           "codes_read_by_eye": len(C), "codes_right_kept_out_old_network": list(codes_right(teacher)) if C else None,
           "codes_right_kept_out_new_network": list(codes_right(net)) if C else None,
           "per_class_right_of": per, "seconds": round(time.time() - t0)}
    json.dump(res, open(res_path, "w"), indent=1)
    print(json.dumps({k: v for k, v in res.items() if k not in ("passes", "per_class_right_of")}))


if __name__ == "__main__":
    main()

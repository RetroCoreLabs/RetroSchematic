"""One training round from the checked chip and gate boxes (src/docs/manual-verify.md).

Started by the MCP tool review_finish or by `retroschematic review-finish`; they export the
checked boxes first and write round.json. Usage:

    python -I reviewround.py <round.json>

round.json holds:
  train    folder of training pages (page picture + JSON with "objects" and "labelled", detnet.py form)
  heldout  folder of held-out pages, same form; never trained on, only measured
  old      the detector in use (.onnx)
  dir      the round's own folder: log.txt, status.json, result.json and the new model go here
  iters    training steps (batches of 8 crops of 512 x 512)
  round    the round's name, e.g. R001
  readme   models/README.md, where the round is recorded (or empty for none)

Steps: rebuild the PyTorch weights of the old detector from its .onnx file and prove they give
the same output (the .onnx file folds each batch-norm into its convolution; the rebuilt network
keeps the folded weight and bias and sets the batch-norm to pass values through unchanged),
train further on the training pages (detnet.py train, INIT = the rebuilt weights), export the new
.onnx, measure the old and the new detector on the held-out pages, write result.json.

Every failure is written into result.json with "ok": false and the reason; no number is ever
made up.
"""
import site, sys, os, json, time, subprocess, glob, traceback
sys.path.append(site.getusersitepackages())
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

CFG = None


def log(msg):
    line = time.strftime("%Y-%m-%d %H:%M:%S") + " " + msg
    print(line, flush=True)


def stage(name, **more):
    d = {"round": CFG["round"], "stage": name, "time": time.strftime("%Y-%m-%d %H:%M:%S")}
    d.update(more)
    with open(os.path.join(CFG["dir"], "status.json"), "w", encoding="utf-8") as f:
        json.dump(d, f, indent=1)
    log("stage: " + name)


def finish(result):
    result["round"] = CFG["round"]
    result["time"] = time.strftime("%Y-%m-%d %H:%M:%S")
    with open(os.path.join(CFG["dir"], "result.json"), "w", encoding="utf-8") as f:
        json.dump(result, f, indent=1)
    stage("done" if result.get("ok") else "failed")


def rebuild(onnx_path, pt_path, check_page):
    """The .onnx detector -> a detnet.Det state dict, proved equal on one page crop."""
    import numpy as np, torch, onnx, onnxruntime as ort, cv2
    import detnet
    m = onnx.load(onnx_path)
    init = {t.name: onnx.numpy_helper.to_array(t).copy() for t in m.graph.initializer}
    convs = [n for n in m.graph.node if n.op_type == "Conv"]
    model = detnet.Det()
    # the convolutions in the order forward() runs them, each with its batch-norm or None
    order = []
    def cbrs(seq):
        for blk in seq:
            order.append((blk[0], blk[1]))
    for s in (model.s1, model.s2, model.s3, model.s4, model.s5):
        cbrs(s)
    order += [(model.u4, None)]; cbrs([model.m4])
    order += [(model.u3, None)]; cbrs([model.m3])
    order += [(model.u2, None)]; cbrs([model.m2])
    for head in (model.hm, model.reg, model.kind):
        cbrs([head[0]]); order.append((head[1], None))
    if len(order) != len(convs):
        raise RuntimeError(f"the .onnx file has {len(convs)} convolutions, the network {len(order)}")
    with torch.no_grad():
        for (conv, bn), node in zip(order, convs):
            w = init[node.input[1]]
            b = init[node.input[2]] if len(node.input) > 2 else None
            if tuple(conv.weight.shape) != w.shape:
                raise RuntimeError(f"shape {w.shape} in the .onnx file where the network has {tuple(conv.weight.shape)}")
            conv.weight.copy_(torch.from_numpy(w))
            if bn is None:
                conv.bias.copy_(torch.from_numpy(b))
            else:
                # folded: y = conv(x) + b. The batch-norm passes values through: mean 0,
                # var 1 - eps (so it divides by exactly 1), scale 1, shift b.
                bn.running_mean.zero_(); bn.running_var.fill_(1.0 - bn.eps)
                bn.weight.fill_(1.0); bn.bias.copy_(torch.from_numpy(b))
    model.eval()
    g = cv2.imread(check_page, cv2.IMREAD_GRAYSCALE)[:512, :512]
    x = np.ones((1, 1, 512, 512), np.float32); x[0, 0, :g.shape[0], :g.shape[1]] = g / 255.0
    sess = ort.InferenceSession(onnx_path, providers=["CPUExecutionProvider"])
    want = sess.run(None, {"page": x})
    with torch.no_grad():
        got = [t.numpy() for t in model(torch.from_numpy(x))]
    diff = max(float(np.abs(a - b).max()) for a, b in zip(want, got))
    if diff > 1e-3:
        raise RuntimeError(f"the rebuilt network differs from the .onnx file by {diff} on a page crop")
    torch.save(model.state_dict(), pt_path)
    return diff


def measure(onnx_path, folder):
    """The finds of one detector (chips, gates, pin numbers, position codes) on every page of a folder, counted only for the
    classes each page is labelled for."""
    import cv2
    import detio, detnet
    tot = {}
    pages = sorted(glob.glob(os.path.join(folder, "*.json")))
    for f in pages:
        L = json.load(open(f, encoding="utf-8"))
        img = f[:-5] + ".png"
        g = cv2.imread(img, cv2.IMREAD_GRAYSCALE)
        if g is None:
            raise RuntimeError("cannot read " + img)
        dets = detio.detect(g, onnx_path, 0.3)
        tup = [(d["cls"], d["score"], *d["box"], d.get("kind")) for d in dets]
        res = detnet.match(tup, L["objects"])
        for c in L.get("labelled", []):
            v = res[c]
            t = tot.setdefault(c, {"pages": 0, "truth": 0, "found": 0, "extra": 0})
            t["pages"] += 1
            for k in ("truth", "found", "extra"):
                t[k] += v[k]
            if "kind_right" in v:
                t["kind_right"] = t.get("kind_right", 0) + v["kind_right"]
    for c, t in tot.items():
        p = t["found"] / max(1, t["found"] + t["extra"]); r = t["found"] / max(1, t["truth"])
        t["precision"] = round(p, 4); t["recall"] = round(r, 4); t["f1"] = round(2 * p * r / max(1e-9, p + r), 4)
    return {"pages": len(pages), "classes": tot}


def record(readme, result):
    """One line per round in models/README.md (no machine paths: the repository is public)."""
    if not readme or not os.path.exists(readme):
        return
    head = "## Rounds trained from the checked boxes"
    text = open(readme, encoding="utf-8").read()
    if head not in text:
        text = text.rstrip("\n") + "\n\n" + head + "\n\n" \
            "Written by `scripts/reviewround.py` (src/docs/manual-verify.md). Numbers are on the held-out pages\n" \
            "(`tools/recognition/data/review-heldout.json`), counted only against the boxes the finder made and a\n" \
            "person checked: a missed chip nobody added is in no count. A round's model is not used by the app\n" \
            "until the owner says so (MCP `review_use_model`).\n\n" \
            "| Round | Date | Training pages | Held-out pages | Old chip F1 | New chip F1 | Old gate F1 | New gate F1 | Old pin number F1 | New pin number F1 | Old code F1 | New code F1 | Model |\n" \
            "|---|---|---|---|---|---|---|---|---|---|---|---|---|\n"
    def f1(side, c):
        v = result.get(side, {}).get("classes", {}).get(c)
        return "-" if v is None else f"{v['f1']:.3f} ({v['found']}/{v['truth']}, {v['extra']} extra)"
    line = f"| {CFG['round']} | {time.strftime('%Y-%m-%d')} | {result.get('trainPages', 0)} | {result.get('old', {}).get('pages', 0)} | " \
           f"{f1('old', 'chip')} | {f1('new', 'chip')} | {f1('old', 'gate')} | {f1('new', 'gate')} | " \
           f"{f1('old', 'pinnum')} | {f1('new', 'pinnum')} | {f1('old', 'poscode')} | {f1('new', 'poscode')} | candidate, not in use |\n"
    if not text.endswith("\n"):
        text += "\n"
    open(readme, "w", encoding="utf-8").write(text + line)


def main():
    global CFG
    CFG = json.load(open(sys.argv[1], encoding="utf-8"))
    d = CFG["dir"]
    # everything said, by this script and by detnet.py, goes into the round's log
    sys.stdout = sys.stderr = open(os.path.join(d, "log.txt"), "a", encoding="utf-8", buffering=1)
    try:
        stage("checking python")
        import torch, cv2, onnx, onnxruntime  # noqa: F401  every package the round needs
        log(f"torch {torch.__version__}, opencv {cv2.__version__}, onnx {onnx.__version__}, onnxruntime {onnxruntime.__version__}")
        train = sorted(glob.glob(os.path.join(CFG["train"], "*.json")))
        if not train:
            finish({"ok": False, "why": "no training page: no page has a kind whose boxes are all checked"}); return
        stage("rebuilding the old detector's weights")
        pt0 = os.path.join(d, "old.pt")
        diff = rebuild(CFG["old"], pt0, train[0][:-5] + ".png")
        log(f"rebuilt from {os.path.basename(CFG['old'])}, largest difference to the .onnx output {diff:.2e}")
        stage("training", iters=CFG["iters"])
        pt1 = os.path.join(d, "new.pt")
        env = dict(os.environ); env["INIT"] = pt0
        # the batch-norm layers keep the rebuilt values (batch statistics would change the network
        # from the first step), and a small learning rate fine-tunes instead of starting over
        env["FREEZEBN"] = "1"; env["LR"] = str(CFG.get("lr", 2e-4))
        # the training pages also pick the best step; the held-out pages are never seen here
        r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "detnet.py"), "train", CFG["train"], CFG["train"], pt1, str(CFG["iters"])],
                           env=env, stdout=sys.stdout, stderr=sys.stderr)
        if r.returncode != 0 or not os.path.exists(pt1):
            finish({"ok": False, "why": f"detnet.py train ended with code {r.returncode}; see log.txt"}); return
        stage("exporting")
        new = os.path.join(d, "det-" + CFG["round"] + ".onnx")
        r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "detnet.py"), "export", pt1, new], stdout=sys.stdout, stderr=sys.stderr)
        if r.returncode != 0 or not os.path.exists(new):
            finish({"ok": False, "why": f"detnet.py export ended with code {r.returncode}; see log.txt"}); return
        stage("measuring on the held-out pages")
        result = {"ok": True, "trainPages": len(train), "iters": CFG["iters"], "model": new}
        if not glob.glob(os.path.join(CFG["heldout"], "*.json")):
            result["note"] = "no held-out page is checked yet, so there is nothing to measure on"
        else:
            result["old"] = measure(CFG["old"], CFG["heldout"])
            result["new"] = measure(new, CFG["heldout"])
        record(CFG.get("readme", ""), result)
        finish(result)
    except Exception as e:
        log(traceback.format_exc())
        finish({"ok": False, "why": f"{type(e).__name__}: {e}"})


if __name__ == "__main__":
    main()

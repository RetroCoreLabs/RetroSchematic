"""The photo chip finder as a trained network: finds the chip bodies on a colour board photo.

Why: the colour rule in ChipFinder.cs (a chip is dark and nearly grey) was measured on the 28
NORD-10 component-side photos on 2026-12-12 and fails on most of them: boards run from dark green
to grey to light, chips are black, blue, grey or white, and on grey boards the board itself passes
the rule (card 1056: 15 chips found of about 40). Ronny chose a trained finder (2026-12-12).

Same design as detnet.py (a small CenterNet, trained on CPU or graphics card, ONNX), with a colour
input and one class:
  input  image  float [1, 3, H, W], RGB 0..1, the photo scaled to TUNED px per mm (ChipFinder.TunedPxPerMm)
  output hm     [1, 1, H/4, W/4]  centre heat of a chip body (sigmoid)
         reg    [1, 4, H/4, W/4]  log(box width/4), log(box height/4), sub-cell centre offset

What it learns from: the chips a person decided on in the window's photo check (accepted, fixed or
added; a rejected box is not a chip). A photo is used only when NO box on it is left not checked,
because a photo half gone through would teach that the chips not reached yet are board.

Usage (python -I photonet.py ...):
  harvest <out dir>                       photos from src/sheets that a person went through
  train   <data dir> <out.pt> <iters> [held-out file name part ...]
  export  <in.pt> <out.onnx>
  eval    <in.pt> <data dir> [file name part ...]
"""
import site, sys, os, json, glob, math, random, time
sys.path.append(site.getusersitepackages())
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, cv2, torch, torch.nn as nn, torch.nn.functional as F

S, CROP = 4, 384
TUNED = 6.07                    # px per mm the app scales a photo to (ChipFinder.TunedPxPerMm)
DEV = os.environ.get("DEVICE") or ("cuda" if torch.cuda.is_available() else "cpu")
SRC = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
CHIP_STATES = ("accepted", "fixed", "added")


def cbr(i, o, s=1, d=1):
    return nn.Sequential(nn.Conv2d(i, o, 3, s, d, dilation=d, bias=False), nn.BatchNorm2d(o), nn.ReLU(inplace=True))


class PhotoDet(nn.Module):
    def __init__(self, c=(24, 48, 64, 96, 128)):
        super().__init__()
        self.s1 = nn.Sequential(cbr(3, c[0], 2), cbr(c[0], c[0]))            # /2
        self.s2 = nn.Sequential(cbr(c[0], c[1], 2), cbr(c[1], c[1]))         # /4
        self.s3 = nn.Sequential(cbr(c[1], c[2], 2), cbr(c[2], c[2]))         # /8
        self.s4 = nn.Sequential(cbr(c[2], c[3], 2), cbr(c[3], c[3]))         # /16
        # a 16-pin chip is about 20 x 120 px at 6 px/mm: the /32 stage with dilation sees a whole one
        self.s5 = nn.Sequential(cbr(c[3], c[4], 2), cbr(c[4], c[4], d=2), cbr(c[4], c[4], d=4))
        self.u4 = nn.Conv2d(c[4], c[3], 1); self.u3 = nn.Conv2d(c[3], c[2], 1); self.u2 = nn.Conv2d(c[2], c[1], 1)
        self.m4 = cbr(c[3], c[3]); self.m3 = cbr(c[2], c[2]); self.m2 = cbr(c[1], 48)
        self.hm = nn.Sequential(cbr(48, 48), nn.Conv2d(48, 1, 1))
        self.reg = nn.Sequential(cbr(48, 48), nn.Conv2d(48, 4, 1))
        self.hm[-1].bias.data.fill_(-4.0)

    def forward(self, x):
        a2 = self.s2(self.s1(x)); a3 = self.s3(a2); a4 = self.s4(a3); a5 = self.s5(a4)
        up = lambda t, r: F.interpolate(t, size=r.shape[2:], mode="nearest")
        b4 = self.m4(a4 + up(self.u4(a5), a4))
        b3 = self.m3(a3 + up(self.u3(b4), a3))
        b2 = self.m2(a2 + up(self.u2(b3), a2))
        return torch.sigmoid(self.hm(b2)), self.reg(b2)


# ---------------------------------------------------------------- harvest
def board_width_mm(card):
    # the same rule as the app (PcbGrid.IdFor): the card's own template, else the board's ND machine,
    # else the sheet's bus. Before 2026-12-23 only the template was read, so 12 of the 14 NORD-10
    # cards with photos (1056, 1020 ...) were skipped without a word even when fully checked.
    t = (card.get("pcb") or {}).get("template")
    if not t:
        sysname = (card.get("board") or {}).get("ndSystem")
        bus = (card.get("sheet") or {}).get("bus")
        t = ("nord10-card" if sysname == "NORD-10" else "nd100-card" if sysname == "ND-100"
             else "nd100-card" if bus == "nd-100" else "nord10-card" if bus == "nord-10" else None)
    if not t:
        return None
    f = os.path.join(SRC, "catalog", "boards", t + ".json")
    return json.load(open(f, encoding="utf-8"))["size"]["widthMm"] if os.path.exists(f) else None


def harvest(out):
    """Every component-side photo a person went through -> <out>/<name>.jpg at TUNED px/mm + .json boxes."""
    os.makedirs(out, exist_ok=True)
    n = 0
    for rsc in sorted(glob.glob(os.path.join(SRC, "sheets", "*", "*.rsc"))):
        try:
            card = json.load(open(rsc, encoding="utf-8"))
        except (ValueError, UnicodeDecodeError):
            continue
        wmm = board_width_mm(card)
        for p in card.get("photos") or []:
            chips = p.get("chips") or []
            if p.get("side") != "component" or not chips:
                continue
            if wmm is None:
                print("skipped (board size not known):", p["file"])
                continue
            states = [c.get("state", "not-checked") for c in chips]
            if "not-checked" in states:
                continue                      # not gone through: would teach missed chips as board
            img = cv2.imread(os.path.join(os.path.dirname(rsc), p["file"]))
            if img is None:
                continue
            # the board's width in the photo: the saved corners, else the photo's width (the catalogue
            # photos show the board edge to edge, give or take a few percent; training spreads the scale)
            cs = p.get("corners")
            wpx = math.hypot(cs[1]["x"] - cs[0]["x"], cs[1]["y"] - cs[0]["y"]) if cs else img.shape[1]
            k = TUNED / (wpx / wmm)
            small = cv2.resize(img, None, fx=k, fy=k, interpolation=cv2.INTER_AREA)
            objs = [{"box": [c["x"] * k, c["y"] * k, c["width"] * k, c["height"] * k]}
                    for c in chips if c.get("state") in CHIP_STATES]
            name = os.path.splitext(os.path.basename(p["file"]))[0]
            cv2.imwrite(os.path.join(out, name + ".jpg"), small, [cv2.IMWRITE_JPEG_QUALITY, 95])
            json.dump({"card": os.path.basename(rsc), "objects": objs}, open(os.path.join(out, name + ".json"), "w"))
            print(name, len(objs), "chips")
            n += 1
    print(n, "photos")


def load(d, parts=None, keep=True):
    """Photos in a harvest folder; parts: file name parts that pick (keep=True) or leave out the held-out ones."""
    out = []
    for f in sorted(glob.glob(os.path.join(d, "*.json"))):
        name = os.path.basename(f)
        hit = parts is not None and any(s in name for s in parts)
        if parts is not None and hit != keep:
            continue
        out.append((name, cv2.cvtColor(cv2.imread(f[:-5] + ".jpg"), cv2.COLOR_BGR2RGB), json.load(open(f))["objects"]))
    return out


# ---------------------------------------------------------------- training
def gauss(hm, cx, cy, sx, sy):
    H, W = hm.shape
    rx, ry = int(3 * sx) + 1, int(3 * sy) + 1
    x0, x1, y0, y1 = max(0, int(cx) - rx), min(W, int(cx) + rx + 1), max(0, int(cy) - ry), min(H, int(cy) + ry + 1)
    if x0 >= x1 or y0 >= y1:
        return
    X, Y = np.meshgrid(np.arange(x0, x1), np.arange(y0, y1))
    hm[y0:y1, x0:x1] = np.maximum(hm[y0:y1, x0:x1], np.exp(-((X - cx) ** 2 / (2 * sx * sx) + (Y - cy) ** 2 / (2 * sy * sy))))


def recolour(c, rng):
    """Other board and chip colours than the few photos checked: hue turned, saturation and light spread."""
    hsv = cv2.cvtColor(c, cv2.COLOR_RGB2HSV).astype(np.int32)
    hsv[..., 0] = (hsv[..., 0] + rng.randint(-25, 25)) % 180
    hsv[..., 1] = np.clip(hsv[..., 1] * rng.uniform(0.5, 1.5), 0, 255)
    hsv[..., 2] = np.clip(hsv[..., 2] * rng.uniform(0.7, 1.3) + rng.uniform(-20, 20), 0, 255)
    return cv2.cvtColor(hsv.astype(np.uint8), cv2.COLOR_HSV2RGB)


def sample(photos, rng):
    _, img, objs = photos[rng.randrange(len(photos))]
    f = rng.uniform(0.85, 1.2)                       # the harvest scale is only as good as the board width
    H, W = img.shape[:2]
    cw = int(CROP / f) + 1
    x0, y0 = rng.randint(0, max(0, W - cw)), rng.randint(0, max(0, H - cw))
    c = np.zeros((cw, cw, 3), np.uint8); part = img[y0:y0 + cw, x0:x0 + cw]; c[:part.shape[0], :part.shape[1]] = part
    c = cv2.resize(c, (CROP, CROP), interpolation=cv2.INTER_AREA if f < 1 else cv2.INTER_LINEAR)
    turn = rng.random() < 0.5                         # chips stand both ways on the ND boards
    O = CROP // S
    hm = np.zeros((1, O, O), np.float32); reg = np.zeros((4, O, O), np.float32); rm = np.zeros((O, O), np.float32)
    for o in objs:
        bx, by, bw, bh = o["box"]
        X0, Y0 = max(bx, x0), max(by, y0); X1, Y1 = min(bx + bw, x0 + cw), min(by + bh, y0 + cw)
        if X1 <= X0 or Y1 <= Y0 or (X1 - X0) * (Y1 - Y0) < 0.6 * bw * bh:
            continue
        w, h = bw * f / S, bh * f / S
        cx, cy = (bx + bw / 2 - x0) * f / S, (by + bh / 2 - y0) * f / S
        if turn:
            cx, cy, w, h = cy, cx, h, w
        ix, iy = int(cx), int(cy)
        gauss(hm[0], ix, iy, max(0.6, w / 6), max(0.6, h / 6))
        if 0 <= ix < O and 0 <= iy < O:
            reg[:, iy, ix] = (math.log(max(w, 0.25)), math.log(max(h, 0.25)), cx - ix, cy - iy)
            rm[iy, ix] = 1
    if turn:
        c = np.ascontiguousarray(c.transpose(1, 0, 2))
    if rng.random() < 0.8:
        c = recolour(c, rng)
    return c.astype(np.float32).transpose(2, 0, 1) / 255.0, hm, reg, rm


def loss_fn(out, hm, reg, rm):
    p, r = out
    p = p.clamp(1e-4, 1 - 1e-4)
    pos = hm.eq(1).float(); neg = 1 - pos
    lp = -(torch.log(p) * (1 - p) ** 2 * pos).sum()
    ln = -(torch.log(1 - p) * p ** 2 * (1 - hm) ** 4 * neg).sum()
    lh = (lp + ln) / pos.sum().clamp(min=1)
    m = rm.unsqueeze(1)
    lr = F.l1_loss(r * m, reg * m, reduction="sum") / rm.sum().clamp(min=1)
    return lh + lr


def train(d, out, iters, held):
    photos = load(d, held or None, keep=False)
    if not photos:
        sys.exit("no photos to train on in " + d + " (run harvest; a photo counts when none of its boxes is left not checked)")
    print(len(photos), "photos,", sum(len(o) for _, _, o in photos), "chips; held out:", held)
    rng = random.Random(1)
    model = PhotoDet().to(DEV)
    opt = torch.optim.AdamW(model.parameters(), 2e-3, weight_decay=1e-4)
    sched = torch.optim.lr_scheduler.OneCycleLR(opt, 2e-3, total_steps=iters)
    t0 = time.time()
    for it in range(iters):
        model.train()
        b = [sample(photos, rng) for _ in range(8)]
        x, hm, reg, rm = [torch.from_numpy(np.stack(t)).to(DEV) for t in zip(*b)]
        loss = loss_fn(model(x), hm, reg, rm)
        opt.zero_grad(); loss.backward(); opt.step(); sched.step()
        if it % 100 == 0:
            print(it, round(loss.item(), 3), round(time.time() - t0), "s", flush=True)
    torch.save(model.state_dict(), out)


# ---------------------------------------------------------------- use
def decode(hm, reg, thr=0.3):
    t = torch.from_numpy(hm)[None]
    mx = F.max_pool2d(t, 5, 1, 2)[0].numpy()
    out = []
    for _, y, x in zip(*np.nonzero((hm == mx) & (hm >= thr))):
        w, h = math.exp(reg[0, y, x]) * S, math.exp(reg[1, y, x]) * S
        cx, cy = (x + reg[2, y, x]) * S, (y + reg[3, y, x]) * S
        out.append((float(hm[0, y, x]), cx - w / 2, cy - h / 2, w, h))
    return out


def run(model, rgb):
    H, W = rgb.shape[:2]
    Hp, Wp = (H + 31) // 32 * 32, (W + 31) // 32 * 32
    x = np.zeros((1, 3, Hp, Wp), np.float32); x[0, :, :H, :W] = rgb.transpose(2, 0, 1) / 255.0
    with torch.no_grad():
        p, r = model(torch.from_numpy(x).to(DEV))
    return p[0].cpu().numpy(), r[0].cpu().numpy()


def iou(a, b):
    ax, ay, aw, ah = a; bx, by, bw, bh = b
    i = max(0, min(ax + aw, bx + bw) - max(ax, bx)) * max(0, min(ay + ah, by + bh) - max(ay, by))
    return i / max(1e-6, aw * ah + bw * bh - i)


def evaluate(pt, d, parts):
    model = PhotoDet().to(DEV); model.load_state_dict(torch.load(pt, map_location=DEV)); model.eval()
    for name, rgb, objs in load(d, parts or None, keep=True):
        dets = sorted(decode(*run(model, rgb)), key=lambda t: -t[0])
        used, tp = set(), 0
        for s, *box in dets:
            best, bj = 0.5, -1
            for j, o in enumerate(objs):
                if j not in used and iou(box, o["box"]) >= best:
                    best, bj = iou(box, o["box"]), j
            if bj >= 0:
                used.add(bj); tp += 1
        print(f"{name}: {len(objs)} chips, found {tp}, missed {len(objs) - tp}, extra {len(dets) - tp}")


def export(pt, onnx_out):
    model = PhotoDet(); model.load_state_dict(torch.load(pt, map_location="cpu")); model.eval()
    x = torch.zeros(1, 3, 640, 640)
    torch.onnx.export(model, x, onnx_out, input_names=["image"], output_names=["hm", "reg"], opset_version=17,
                      dynamic_axes={"image": {2: "h", 3: "w"}, "hm": {2: "h4", 3: "w4"}, "reg": {2: "h4", 3: "w4"}})
    print("wrote", onnx_out)


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "harvest":
        harvest(sys.argv[2])
    elif cmd == "train":
        train(sys.argv[2], sys.argv[3], int(sys.argv[4]), sys.argv[5:])
    elif cmd == "export":
        export(sys.argv[2], sys.argv[3])
    elif cmd == "eval":
        evaluate(sys.argv[2], sys.argv[3], sys.argv[4:])
    else:
        print(__doc__)

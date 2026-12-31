"""Cut letter-size pieces from stored page pictures (the PNG pages of card files), for naming and
training the letter network on a new hand. The cut rule is harvest.py's (which is realcomp.py's);
that script reads a PDF, this one reads pictures and can also cut from the page made larger, for
text written smaller than the signal names (the type notes on ND-500 drawings).
Writes <outdir>/pieces.npz: X (n,32,32) uint8 ink=255 (window with neighbours), M (same, the piece
alone), meta (n,5) = file index, x, y, w, h in the pixels of the (scaled) page; and
<outdir>/pages.json: the files in order with their piece counts. A picture met twice (one drawing
kept in two cards) is cut once.
Usage: python -I harvestpages.py <outdir> <scale> <picture> [<picture> ...]
"""
import site, sys, json, time, hashlib
sys.path.append(site.getusersitepackages())
import numpy as np, cv2

WIN, SZ = 48, 32
out, scale, files = sys.argv[1], float(sys.argv[2]), sys.argv[3:]
X, M, meta, pages, seen = [], [], [], [], set()
t0 = time.time()
for fi, f in enumerate(files):
    raw = open(f, "rb").read()
    h = hashlib.sha256(raw).hexdigest()
    if h in seen:
        pages.append({"index": fi, "file": f.replace("\\", "/"), "skip": "same picture as an earlier file"}); continue
    seen.add(h)
    g = cv2.imdecode(np.frombuffer(raw, np.uint8), cv2.IMREAD_GRAYSCALE)
    if scale != 1.0:
        g = cv2.resize(g, None, fx=scale, fy=scale, interpolation=cv2.INTER_CUBIC)
    _, ink = cv2.threshold(g, 0, 255, cv2.THRESH_BINARY_INV + cv2.THRESH_OTSU)
    L = 60
    hl = cv2.morphologyEx(ink, cv2.MORPH_OPEN, cv2.getStructuringElement(cv2.MORPH_RECT, (L, 1)))
    vl = cv2.morphologyEx(ink, cv2.MORPH_OPEN, cv2.getStructuringElement(cv2.MORPH_RECT, (1, L)))
    txt = cv2.bitwise_and(ink, cv2.bitwise_not(cv2.dilate(hl | vl, np.ones((3, 3), np.uint8))))
    n, lab, st, cen = cv2.connectedComponentsWithStats(txt, 8)
    a = st[1:]
    k = (a[:, 3] >= 18) & (a[:, 3] <= 38) & (a[:, 2] >= 4) & (a[:, 2] <= 30) & (a[:, 4] >= 40)
    pd_ = cv2.copyMakeBorder(g, 24, 24, 24, 24, cv2.BORDER_CONSTANT, value=255)
    lp = np.pad(lab, 24)
    for i in np.nonzero(k)[0]:
        x, y, w, hh, _ = a[i]
        cx, cy = x + w // 2, y + hh // 2
        c = cv2.resize(pd_[cy:cy + WIN, cx:cx + WIN], (SZ, SZ), interpolation=cv2.INTER_AREA)
        X.append(255 - c); meta.append([fi, x, y, w, hh])
        lw = lp[cy:cy + WIN, cx:cx + WIN] == i + 1
        M.append(cv2.resize(np.where(lw, 255 - pd_[cy:cy + WIN, cx:cx + WIN], 0).astype(np.uint8), (SZ, SZ), interpolation=cv2.INTER_AREA))
    pages.append({"index": fi, "file": f.replace("\\", "/"), "size": [int(g.shape[1]), int(g.shape[0])], "pieces": int(k.sum())})
np.savez_compressed(out + "/pieces.npz", X=np.array(X, np.uint8), M=np.array(M, np.uint8), meta=np.array(meta, np.int32))
json.dump({"scale": scale, "pages": pages}, open(out + "/pages.json", "w"), indent=0)
print("pieces", len(X), "pictures cut", sum(1 for p in pages if "skip" not in p), "of", len(files), "s", round(time.time() - t0))

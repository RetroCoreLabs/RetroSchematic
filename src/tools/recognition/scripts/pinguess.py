"""Put the pin-number readers' guesses on a card's pages as pin review boxes, for a person to
accept or fix (docs/PLAN.md, the unseen test card).

Each number found by the piece finder near a found chip or gate box becomes a pin box. Its text
is the piece reader's answer where the piece count matches the digits the whole-box reader saw,
otherwise the whole-box answer; when the two readers differ the box asks "the readers differ".

Usage: python -I pinguess.py <sheet.rsc> <digits.onnx> <pinbox.onnx>   (writes the sheet)
"""
import site, sys, os
sys.path.append(site.getusersitepackages())
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import json, datetime
import numpy as np, cv2, onnxruntime as ort
from pinharvest import pieces_of, read_digits, numbers, near
from pinbox import crop


def main():
    rsc, dig, boxm = sys.argv[1:4]
    raw = open(rsc, encoding="utf-8").read()
    d = json.loads(raw)
    sd = ort.InferenceSession(dig, providers=["CPUExecutionProvider"])
    sb = ort.InferenceSession(boxm, providers=["CPUExecutionProvider"])
    found = "pin readers (pieces + whole box), " + datetime.date.today().isoformat()
    boxes = d.setdefault("reviewBoxes", [])
    if any(b["kind"] == "pin" for b in boxes):
        raise SystemExit("the sheet already has pin boxes; nothing written")
    added = {}
    for si, s in enumerate(d["sources"], 1):
        g = cv2.imread(os.path.join(os.path.dirname(rsc), s["file"]), 0)
        parts = [(b["x"], b["y"], b["width"], b["height"]) for b in boxes
                 if b.get("source") == si and b["kind"] in ("chip", "gate") and b.get("state") != "rejected"]
        pcs = pieces_of(g)
        for nm in numbers(pcs, read_digits(sd, g, pcs)):
            if not any(near(nm["box"], p) for p in parts):
                continue
            x, y, w, h = nm["box"]
            ta, ua = sb.run(None, {"x": crop(g, {"x": x, "y": y, "width": w, "height": h})[None]})
            bt = str(int(ta.argmax()) * 10 + int(ua.argmax()))
            pt = nm["text"]
            text = pt if "?" not in pt and len(pt) == len(bt) else bt
            if text in ("0",) or text.startswith("0"):
                continue
            b = {"source": si, "x": x, "y": y, "width": w, "height": h, "kind": "pin", "score": 0,
                 "finder": found, "state": "not-checked", "text": text}
            if pt != bt:
                b["ask"] = f"the readers differ: pieces {pt}, whole box {bt}"
            boxes.append(b); added[si] = added.get(si, 0) + 1
    open(rsc, "w", encoding="utf-8", newline="\n").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
    print(json.dumps({"pin boxes added per page": added}))


if __name__ == "__main__":
    main()

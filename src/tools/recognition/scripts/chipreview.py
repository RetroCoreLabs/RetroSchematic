"""Two readers' chip lists of one page -> the chips both gave, and what a person must look at.
Usage: python -I chipreview.py <reader1.json> <reader2.json> <chips out.json> <boxes.json to add the gates to>
  reader*.json {"chips": [{"code", "type", "box": [x0,y0,x1,y1]}], "gates": [{"code", "box"}],
                "parts": [{"count", "type"}], "total": n}
A chip is settled when both gave the same code and type with no ? and box edges within 15 px (the
first reader's box is kept). Otherwise it is asked about and left out. The settled chips are then
counted by type against the printed parts list when both read that list alike: a type drawn as
boxes with another count than printed is asked about. Single gates are in the parts list too but
drawn one by one, so a type with no chip box is only named."""
import sys, json
from collections import Counter

EDGE = 15


def main():
    a, b = (json.load(open(f, encoding="utf-8")) for f in sys.argv[1:3])
    ask = []; chips = []
    B = {}
    for c in b["chips"]:
        if c["code"] in B:
            ask.append(f"{c['code']}: reader 2 lists it twice")
        B[c["code"]] = c
    seen = set()
    for c in a["chips"]:
        k = c["code"]
        if k in seen:
            ask.append(f"{k}: reader 1 lists it twice"); continue
        seen.add(k); o = B.get(k)
        if o is None:
            ask.append(f"{k}: only reader 1")
        elif "?" in c["code"] + c["type"] + o["type"] or c["type"] != o["type"]:
            ask.append(f"{k}: types {c['type']} / {o['type']}")
        elif max(abs(u - v) for u, v in zip(c["box"], o["box"])) > EDGE:
            ask.append(f"{k}: the boxes differ")
        else:
            chips.append(c)
    ask += [f"{k}: only reader 2" for k in B if k not in seen]
    pa, pb = ({(p["type"].rstrip("?"), p["count"]) for p in r["parts"]} for r in (a, b))
    if pa != pb:
        ask.append("the parts lists differ; not used")
    else:
        n = Counter(c["type"] for c in chips)
        for t, k in sorted(pa):
            if n.get(t, 0) and n[t] != k:
                ask.append(f"{t}: {n[t]} chips drawn, {k} printed")
            elif not n.get(t, 0):
                print(f"{k} x {t}: no chip box (gates, or not drawn as a box)")
        for t in n:
            if t not in {q for q, _ in pa}:
                ask.append(f"{t}: drawn, not in the printed list")
        if a["total"] == b["total"] and a["total"] != sum(k for _, k in pa):
            ask.append("the parts list does not add up to its total")
    json.dump(chips, open(sys.argv[3], "w"), indent=1)
    x = json.load(open(sys.argv[4]))
    x["gates"] = [[g["box"][0], g["box"][1], g["box"][2] - g["box"][0], g["box"][3] - g["box"][1]] for g in a["gates"]]
    json.dump(x, open(sys.argv[4], "w"))
    print(len(chips), "chips settled;", len(ask), "to ask:", ask)


if __name__ == "__main__":
    main()

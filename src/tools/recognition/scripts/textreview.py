"""Pin numbers and position codes of a page: two readers' answers -> what is settled, what a person
must look at. No network and no reader runs here; it only joins and checks.

Usage: python -I textreview.py <boxes.json> <readerA.json> <readerB.json> <out.json> [column letters]
  boxes.json   {"pins": [[x,y,w,h], ...], "codes": [...]} in page pixels
  reader*.json {"pins": ["13", "5?", "-", ...], "codes": [...]}, same order; ? = unsure, - = no such text
  out.json     one entry per box: text, state (agreed / ask / not-text / double), why

Rules (2026-12-02, from card 1002):
  - two boxes round the same text (the small one inside the big one) are one; the smaller is kept;
  - a code is 1-19 and a letter of the board (default A-E), so 100 or 80 can not be a code;
  - a pin number is 1-99;
  - the same number twice in one column of pins: both are asked about (a chip has a pin once);
  - an unsure number is settled only when another whole column on the page has the same numbers at
    every other place; it is then marked "agreed" with why = "same column elsewhere".
A column is boxes with the same centre (12 px) and less than 70 px between them, page at the
detector's scale. Nothing here marks a box as checked by a person."""
import sys, json, re


def inside(a, b):
    """the centre of box a lies in box b"""
    cx, cy = a[0] + a[2] / 2, a[1] + a[3] / 2
    return b[0] <= cx <= b[0] + b[2] and b[1] <= cy <= b[1] + b[3]


def columns(idx, box):
    cx = lambda i: box[i][0] + box[i][2] / 2
    cy = lambda i: box[i][1] + box[i][3] / 2
    cols = []
    for i in sorted(idx, key=cy):
        for c in cols:
            if abs(cx(i) - cx(c[-1])) < 12 and 0 < cy(i) - cy(c[-1]) < 70:
                c.append(i); break
        else:
            cols.append([i])
    return cols


def judge(box, a, b, pattern, is_pin):
    n = len(box)
    if not (len(a) == len(b) == n):
        raise SystemExit(f"{n} boxes but {len(a)} and {len(b)} answers")
    out = []
    for i in range(n):
        ta, tb = a[i].rstrip("?"), b[i].rstrip("?")
        if ta == "-" and tb == "-":
            e = {"text": "", "state": "not-text", "why": ""}
        elif ta != tb:
            e = {"text": "", "state": "ask", "why": f"readers differ: {a[i]} / {b[i]}"}
        elif not re.fullmatch(pattern, ta):
            e = {"text": ta, "state": "ask", "why": "not possible here"}
        elif "?" in a[i] + b[i]:
            e = {"text": ta, "state": "ask", "why": "a reader was unsure"}
        else:
            e = {"text": ta, "state": "agreed", "why": "both readers"}
        e["box"] = box[i]; out.append(e)
    # one text, two boxes: only when the answers are the same, the smaller box is kept
    area = lambda i: box[i][2] * box[i][3]
    for i in range(n):
        for j in range(n):
            if i != j and out[i]["text"] and out[i]["text"] == out[j]["text"] and out[j]["state"] != "double" \
                    and inside(box[j], box[i]) and (area(i), i) > (area(j), j):
                # an unsure big box is the same text as a sure small one
                out[i]["state"] = "double"; out[i]["why"] = f"same text as box {j + 1}"; break
    if not is_pin:
        return out
    live = [i for i in range(n) if out[i]["state"] in ("agreed", "ask") and out[i]["text"]]
    cols = columns(live, box)
    key = lambda c: [out[i]["text"] for i in c]
    # a pin number is on a chip once: both of a pair in one column are asked about
    for c in cols:
        for p, i in enumerate(c):
            for j in c[p + 1:]:
                if out[i]["text"] == out[j]["text"]:
                    for k in (i, j):
                        out[k]["state"] = "ask"; out[k]["why"] = "the same number twice in one column"
    # settle unsure numbers from a column with the same numbers, all of them sure
    solid = [key(c) for c in cols if len(c) >= 4 and all(out[i]["state"] == "agreed" for i in c)]
    for c in cols:
        if len(c) >= 4 and key(c) in solid:
            for i in c:
                if out[i]["why"] == "a reader was unsure":
                    out[i]["state"] = "agreed"; out[i]["why"] = "same column elsewhere"
    return out


def main():
    box = json.load(open(sys.argv[1])); A = json.load(open(sys.argv[2])); B = json.load(open(sys.argv[3]))
    letters = sys.argv[5] if len(sys.argv) > 5 else "ABCDE"
    res = {"pins": judge(box["pins"], A["pins"], B["pins"], r"[1-9]\d?", True),
           "codes": judge(box["codes"], A["codes"], B["codes"], r"(?:[1-9]|1\d)[" + letters + "]", False)}
    json.dump(res, open(sys.argv[4], "w"), indent=1)
    for k, v in res.items():
        c = {}
        for e in v:
            c[e["state"]] = c.get(e["state"], 0) + 1
        print(k, len(v), c)
        w = {}
        for e in v:
            if e["state"] == "ask":
                y = e["why"].split(":")[0]; w[y] = w.get(y, 0) + 1
        print("  to ask:", w)


if __name__ == "__main__":
    main()

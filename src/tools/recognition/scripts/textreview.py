"""Pin numbers and position codes of a page: two readers' answers -> what is settled, what a person
must look at. No network and no reader runs here; it only joins and checks.

Usage: python -I textreview.py <boxes.json> <readerA.json> <readerB.json> <out.json> [letters [chips.json]]
  boxes.json   {"pins": [[x,y,w,h], ...], "codes": [...]} in page pixels
  reader*.json {"pins": ["13", "5?", "-", ...], "codes": [...]}, same order; ? = unsure, - = no such text
               optional "circles": the connector circles, optional "gates": the gate symbols
  chips.json   [{"code": "5E", "type": "74151", "box": [x0,y0,x1,y1]}, ...] as read from the page
               optional "labels": per pin box, the text on the line at the pin ("GND", "+5V", "H", a
               signal name, "" for none), same order as "pins"; a trailing ? = unsure
  out.json     one entry per box: text, state (agreed / ask / not-text / double), why; a pin entry
               has "label" when both readers read the same text at the pin and neither was unsure

Rules (2026-12-02, from card 1002):
  - two boxes round the same text (the small one inside the big one) are one; the smaller is kept;
  - a code is 1-19 and a letter of the board (default A-E), so 100 or 80 can not be a code;
  - a pin number is 1-99;
  - the same number twice in one column of pins: both are asked about (a chip has a pin once);
  - an unsure number is settled only when another whole column on the page has the same numbers at
    every other place; it is then marked "agreed" with why = "same column elsewhere".
  - with chips.json: a number at a chip's edge must be a pin of that type (catalog/chips) and be there
    once; a number at no chip, gate or circle has no owner and is asked about (the parts list's "4 pk").
A column is boxes with the same centre (12 px) and less than 70 px between them, page at the
detector's scale. Nothing here marks a box as checked by a person."""
import sys, json, re, os

CATALOG = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "catalog", "chips")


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


def labels(res, a, b):
    """the text on the line at each pin, kept when both readers read the same; the C# role pass compares it
    with the pin's role (a supply on an output, a signal name on a supply pin: a misread pin number?)"""
    if a is None or b is None:
        return
    if not (len(a) == len(b) == len(res)):
        raise SystemExit(f"{len(res)} pin boxes but {len(a)} and {len(b)} labels")
    for i, e in enumerate(res):
        la, lb = a[i].strip(), b[i].strip()
        # an unsure label is not kept, as an unsure pin number is not agreed: "GND?" kept as it is would
        # read as a signal name in the role pass and hide a ground on an output (card 1002 run,
        # 2026-12-08: 28 of 259 labels both readers read the same had a ?)
        if la and la == lb and "?" not in la and e["state"] in ("agreed", "ask"):
            e["label"] = la


def chip_pins(typ):
    """the pin numbers of a chip type, or None when the catalogue has no such type (DM8599 = 8599)"""
    for name in (typ, re.sub(r"^DM", "", typ)):
        f = os.path.join(CATALOG, name + ".json")
        if os.path.exists(f):
            return {q["pin"] for q in json.load(open(f, encoding="utf-8"))["pins"]}
    return None


def owners(res, chips, circles, gates):
    """every number to a chip, a gate or a connector circle; breaks of the chip's pin list are asked about"""
    owned = set(); missing = set()
    def ask(i, why):
        res[i]["state"] = "ask"; res[i]["why"] = why
    live = [i for i, e in enumerate(res) if e["state"] in ("agreed", "ask") and e["text"]]
    centre = lambda i: (res[i]["box"][0] + res[i]["box"][2] / 2, res[i]["box"][1] + res[i]["box"][3] / 2)
    for i in live:
        cx, cy = centre(i)
        for x, y, w, h in circles:
            if x <= cx <= x + w and y <= cy <= y + h:
                owned.add(i); res[i]["owner"] = "connector"
        for x, y, w, h in gates:
            if x - 42 <= cx <= x + w + 42 and y - 12 <= cy <= y + h + 12:
                owned.add(i); res[i].setdefault("owner", "gate")
    for c in chips:
        L, T, R, B = c["box"]; got = {}
        for i in live:
            if res[i].get("owner") == "connector":
                continue
            cx, cy = centre(i)
            side = T - 12 <= cy <= B + 12 and (L - 42 < cx < L + 4 or R - 4 < cx < R + 42)
            end = L - 6 < cx < R + 6 and (T - 34 < cy < T + 5 or B - 5 < cy < B + 34)
            if side or end:
                owned.add(i); res[i]["owner"] = c["code"]; got.setdefault(int(res[i]["text"]), []).append(i)
        pins = chip_pins(c["type"])
        if pins is None:
            missing.add(c["type"])
        for k, l in got.items():
            for i in l:
                if len(l) > 1:
                    ask(i, f"pin {k} twice on {c['code']}")
                elif pins is not None and k not in pins:
                    ask(i, f"{c['type']} has no pin {k}")
    for i in live:
        if i not in owned:
            ask(i, "no owner")
    return missing


def main():
    box = json.load(open(sys.argv[1])); A = json.load(open(sys.argv[2])); B = json.load(open(sys.argv[3]))
    letters = sys.argv[5] if len(sys.argv) > 5 else "ABCDE"
    res = {"pins": judge(box["pins"], A["pins"], B["pins"], r"[1-9]\d?", True),
           "codes": judge(box["codes"], A["codes"], B["codes"], r"(?:[1-9]|1\d)[" + letters + "]", False)}
    labels(res["pins"], A.get("labels"), B.get("labels"))
    if len(sys.argv) > 6:
        miss = owners(res["pins"], json.load(open(sys.argv[6])), box.get("circles", []), box.get("gates", []))
        print("chip types not in the catalogue:", sorted(miss))
    json.dump(res, open(sys.argv[4], "w"), indent=1)
    for k, v in res.items():
        c = {}
        for e in v:
            c[e["state"]] = c.get(e["state"], 0) + 1
        print(k, len(v), c)
        w = {}
        for e in v:
            if e["state"] == "ask":
                y = re.sub(r"pin \d+.*", "pin list", e["why"].split(":")[0]); w[y] = w.get(y, 0) + 1
        print("  to ask:", w)


if __name__ == "__main__":
    main()

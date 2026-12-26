#
# SPDX-License-Identifier: MIT
# Copyright (c) 1985-2026 Ronny Hansen
# RetroCore Labs - https://github.com/RetroCoreLabs
#
"""Reads a card's per-sheet reading files (docs/<card>-readings/pNN.txt), checks them and
merges them per block.

    python -I tools/card-readings.py check docs/3207-readings
    python -I tools/card-readings.py json docs/3207-readings out.json
    python -I tools/card-readings.py sheet docs/3207-readings sheets/nd-100/3207-scsi-floppy.rsc
    python -I tools/card-readings.py open-points docs/card-readings/1003 [more folders]

open-points prints, as Markdown, what each reading left for a person: the pins on its "open"
lines, the count of worked-out pins and types, and every note that says something is open, not
known, not readable or reads two ways. It changes nothing.

The reading format is described in docs/3207-readings/README.md. The checks:
  - every pin names a part listed in the same block;
  - a pin is in only one net in its block (after the sheets of the block are merged by net name);
  - a part listed on two sheets has the same type on both, also across blocks, and a pin is used in one
    block only (one board position is one chip);
  - the pin number exists on the chip (from catalog/chips/<type>.json, or the plain 74xx type for
    the pin numbers only when the printed family such as 74LS00 has no file: same pins, other
    timing), and a supply pin is only on +5V / GND;
  - every name on a "port BLOCK NAME..." line (the signals drawn leaving a block box) is a net in that
    block;
  - a "connector REF CATALOG use..." line marks a part as a socket or header on the board: its pins
    may be named by a letter and a number (A1) and are not checked against a chip file; the sheet
    file stores it as connector J.REF with catalogue CATALOG, its pins as J.REF.a1;
  - a gate line names pins that are in nets, or listed on an "open" line (a pin that could not be
    settled from the drawing: left out on purpose, never guessed) or an "nc" line (drawn as a stub,
    not connected); such a pin must not be in a net;
  - a pin on an "inferred" line (worked out, not read as printed) must be in a net; a part's
    ref alone on an inferred line says its TYPE is worked out, not printed at it.
Types with no catalogue file at all are listed, so they can be added from their datasheets.

Two prints of one card: when the book has the same card twice (an older and a newer print, each
drawing the whole card), every file of the folder has a "print NAME" line, and all but one
"print NAME older". The print not marked older is the card: check, json, sheet and open-points
use that file alone. Each older print is checked by itself and compared with the card's print
(part types, parts on one print only, pins wired differently); its problems are listed and do
not count.
"""
import datetime
import json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
CHIPS = os.path.join(HERE, '..', 'catalog', 'chips')
SUPPLY = {'+5V', 'GND', '12V', '+12V', '-12V', '5VSTBY'}
# the supplies of the card being read: SUPPLY plus its supply lines (filled by merge)
CARD_SUPPLY = set(SUPPLY)
FAMILY = re.compile(r'^74(ALS|AS|LS|HCT|HC|F|S|L|H|PCT)?(\d+)$')


def parse_file(path):
    """One reading file -> dict with block, page, parts, gates, nets, notes."""
    r = {'file': os.path.basename(path), 'block': None, 'page': None, 'print': None, 'older': False, 'parts': {}, 'boxes': {}, 'gates': [], 'nets': {}, 'notes': [], 'open': set(), 'nc': set(), 'inferred': set(), 'ports': {}, 'connectors': {}, 'supplies': set()}
    for n, raw in enumerate(open(path, encoding='utf-8'), 1):
        line = raw.split('#', 1)[0].strip() if not raw.lstrip().startswith('note ') else raw.strip()
        if not line:
            continue
        word, _, rest = line.partition(' ')
        rest = rest.strip()
        where = '%s:%d' % (r['file'], n)
        if word == 'block':
            r['block'] = rest
        elif word == 'page':
            r['page'] = rest
        elif word == 'print':
            # print NAME [older]: this file is the WHOLE card as one print of the drawing draws it
            # (cards 1096, 1090, 1045: the book has the same card twice, an older and a newer
            # print, not two halves). The print without "older" is the card; an older print is
            # kept beside it for comparing and never merged into it (owner, 2026-12-26).
            f = rest.split()
            if not f or len(f) > 2 or (len(f) == 2 and f[1] != 'older'):
                raise SystemExit('%s: a print line is "print NAME" or "print NAME older"' % where)
            r['print'], r['older'] = f[0], len(f) == 2
        elif word == 'part':
            f = rest.split()
            r['parts'][f[0]] = f[1]
            if len(f) >= 6:
                r['boxes'][f[0]] = [int(v) for v in f[2:6]]
        elif word == 'gate':
            f = rest.split()
            ins, out = f[2].split('>')
            r['gates'].append({'id': f[0], 'kind': f[1], 'inputs': [int(v) for v in ins.split(',')], 'output': int(out),
                               'box': [int(v) for v in f[3:7]] if len(f) >= 7 else None, 'where': where})
        elif word == 'net':
            name, _, pins = rest.partition(':')
            name = name.strip()
            lst = r['nets'].setdefault(name, [])
            for p in pins.split():
                lst.append((p, where))
        elif word == 'port':
            f = rest.split()
            r['ports'].setdefault(f[0], []).extend(f[1:])
        elif word == 'connector':
            f = rest.split(None, 2)
            r['connectors'][f[0]] = (f[1], f[2] if len(f) > 2 else '')
        elif word in ('open', 'nc', 'inferred'):
            r[word].update(rest.split())
        elif word == 'supply':
            # supply NAME [what it is]: the signal is a supply on this card (card wide)
            r['supplies'].add(rest.split()[0])
        elif word == 'note':
            r['notes'].append(rest)
        else:
            raise SystemExit('%s: unknown line "%s"' % (where, word))
    if not r['block'] or not r['page']:
        raise SystemExit('%s: needs a block and a page line' % r['file'])
    return r


_pincache = {}


# the package suffixes a written type may end in (ChipCatalog.PackageSuffixes): the maker's
# letter for the case
CASE_SUFFIXES = ('CP', 'N', 'J', 'W', 'D', 'P', 'L')


def case_pins(ctype):
    """{pin number: role} for a type written with the letter of one of its file's other cases
    (75361P: the 8-pin case of 75361.json), and the file used; (None, None) when the type names
    no such case. A chip file holds the chip once, with the pin numbers of its main case, and
    a "cases" list gives each other case's numbers by pin name (catalog/chips/FORMAT.md, Cases;
    the same rule as ChipCases.Apply in RetroSchematic.Model/ChipCases.cs)."""
    for sfx in CASE_SUFFIXES:
        base = ctype[:-len(sfx)]
        if not ctype.endswith(sfx) or len(base) < 2:
            continue
        # the file of the part, or of the part without its revision letter (75361AP)
        for nm in (base, base[:-1] if base[-1].isalpha() and base[-2].isdigit() else None):
            p = os.path.join(CHIPS, nm + '.json') if nm else None
            if not p or not os.path.exists(p):
                continue
            d = json.load(open(p, encoding='utf-8'))
            if nm != base and not any(r.get('part') == base for r in d.get('revisions', [])):
                continue
            for c in d.get('cases', []):
                if c.get('case') != sfx:
                    continue
                left = {k: (list(v) if isinstance(v, list) else [v]) for k, v in c['pins'].items()}
                pins = {}
                for x in d['pins']:
                    key = ('/' if x.get('inverted') else '') + x.get('name', '')
                    if left.get(key):
                        pins[int(left[key].pop(0))] = x.get('role', '')
                for n in c.get('nc', []):
                    pins[int(n)] = 'nc'
                return pins, nm
    return (None, None)


_also = None


def also_named():
    """{other name: chip file id} from the alsoNamed lists of the chip files."""
    global _also
    if _also is None:
        _also = {}
        for f in sorted(os.listdir(CHIPS)):
            if not f.endswith('.json'):
                continue
            text = open(os.path.join(CHIPS, f), encoding='utf-8').read()
            if '"alsoNamed"' not in text:
                continue
            for e in json.loads(text).get('alsoNamed', []):
                if e.get('name') and not os.path.exists(os.path.join(CHIPS, e['name'] + '.json')):
                    _also.setdefault(e['name'], f[:-5])
    return _also


def chip_pins(ctype):
    """{pin number: role} from the catalogue, the file used, or (None, None)."""
    if ctype in _pincache:
        return _pincache[ctype]
    # (file name, True when the file must name this exact type in its `revisions` list)
    names = [(ctype, False)]
    # a revision of a part (8820A, 74LS163A) has no file of its own: it is a set in the
    # `revisions` list of the part's file, and that set never changes the pins
    # (catalog/chips/FORMAT.md, Revisions; the same rule as ChipCatalog.Resolve). Only one
    # upper-case ASCII letter after a digit counts.
    if len(ctype) >= 3 and ctype[-1] in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' and ctype[-2].isdigit():
        names.append((ctype[:-1], True))
    m = FAMILY.match(ctype)
    if m:
        names.append(('74' + m.group(2), False))
        names.append(('74S' + m.group(2), False))
    found = case_pins(ctype)
    if found[0] is not None:
        _pincache[ctype] = found
        return found
    # a file that answers to this name by its alsoNamed list (MSD047 -> 7447.json; the same
    # rule as ChipCatalog.AlsoNamed), when no file has the name itself
    if not os.path.exists(os.path.join(CHIPS, ctype + '.json')) and ctype in also_named():
        names.insert(1, (also_named()[ctype], False))
    for nm, revision in names:
        p = os.path.join(CHIPS, nm + '.json')
        if os.path.exists(p):
            d = json.load(open(p, encoding='utf-8'))
            if revision and not any(r.get('part') == ctype for r in d.get('revisions', [])):
                continue
            found = ({int(x['pin']): x.get('role', '') for x in d['pins'] if str(x['pin']).isdigit()}, nm)
            break
    _pincache[ctype] = found
    return found


PASSIVES = os.path.join(HERE, '..', 'catalog', 'passives')
_BOURNS_4600 = re.compile(r'^46(\d\d)X_?(101|102|104)_')
_BOURNS_4100 = re.compile(r'^41(\d\d)R_?0*(1)_')
_PASSIVE_NAMED = {'1N4148': ('diode-1n4148', 2), '2N3906': ('transistor-2n3906', 3), '2N3904': ('transistor-2n3904', 3), '2N2221': ('transistor-2n2221', 3), '1N4151': ('diode-1n4151', 2), 'LAMP': ('lamp', 2),
                  'STRAP': ('strap', 2),
                  'STR2': ('strap', 2), 'TESTPOINT': ('test-point', 1), 'YELLOW': ('led', 2), 'RED': ('led', 2),
                  'GREEN': ('led', 2)}


def passive_part(ctype):
    """(catalog/passives file id, pin count) of a reading part type, or None for a chip. The pin
    count is 0 when the file does not know the pin numbering (an oscillator module). The SAME rule as
    PassiveParts.ReadingPart in RetroSchematic.Model/PassiveParts.cs: change the two together."""
    if re.match(r'^\d*\.?\d+(PF|NF|UF|KOHM|OHM|MOHM)$', ctype):
        return ('resistor' if ctype.endswith('OHM') else 'capacitor', 2)
    m = _BOURNS_4600.match(ctype)
    if m:
        return ('bourns-4600x-' + m.group(2), int(m.group(1)))
    m = _BOURNS_4100.match(ctype)
    if m:
        return ('bourns-4100r-' + m.group(2), int(m.group(1)))
    if ctype in _PASSIVE_NAMED:
        return _PASSIVE_NAMED[ctype]
    # a resistor or capacitor with no value printed on the drawing
    if ctype == 'R':
        return ('resistor', 2)
    if ctype == 'C':
        return ('capacitor', 2)
    if re.match(r'^\d+(\.\d+)?V_ZENER$', ctype):
        return ('zener', 2)
    if re.match(r'^\d+(\.\d+)?MHZ$', ctype):
        return ('oscillator', 0)
    return None


def is_passive(ctype):
    return passive_part(ctype) is not None


def merge(files):
    """Merge the sheets per block; returns {block: {...}} and a list of problems."""
    # the card's supplies: the fixed ones and every supply line (a supply is card wide); sig()
    # reads the same set when the sheet is written
    CARD_SUPPLY.clear()
    CARD_SUPPLY.update(SUPPLY)
    for r in files:
        CARD_SUPPLY.update(r['supplies'])
    blocks, problems = {}, []
    for r in files:
        b = blocks.setdefault(r['block'], {'parts': {}, 'partpage': {}, 'boxes': {}, 'nets': {}, 'gates': [], 'pages': [], 'notes': [], 'open': set(), 'nc': set(), 'inferred': set(), 'connectors': {}})
        b['pages'].append(r['page'])
        b['open'] |= r['open']
        for ref, c in r['connectors'].items():
            b['connectors'][ref] = (c, r['page'])
        b['nc'] |= r['nc']
        b['inferred'] |= r['inferred']
        b['notes'] += ['sheet %s: %s' % (r['page'], t) for t in r['notes']]
        for ref, t in r['parts'].items():
            if ref in b['parts'] and b['parts'][ref] != t:
                problems.append('%s: part %s is %s here but %s on sheet %s' % (r['file'], ref, t, b['parts'][ref], b['partpage'][ref]))
            b['parts'].setdefault(ref, t)
            b['partpage'].setdefault(ref, r['page'])
            if ref in r['boxes']:
                b['boxes'].setdefault(ref, (r['page'], r['boxes'][ref]))
        for name, pins in r['nets'].items():
            b['nets'].setdefault(name, []).extend(pins)
        for g in r['gates']:
            g['page'] = r['page']
            b['gates'].append(g)
    missing = set()
    for bn, b in blocks.items():
        owner = {}
        for name, pins in b['nets'].items():
            seen = set()
            for p, where in pins:
                if p in seen:
                    continue
                seen.add(p)
                ref, _, num = p.rpartition('.')
                if ref not in b['parts']:
                    problems.append('%s: %s in net %s: no part %s in block %s' % (where, p, name, ref, bn))
                    continue
                if p in owner and owner[p][0] != name:
                    problems.append('%s: %s is in net %s and in net %s (%s)' % (where, p, name, owner[p][0], owner[p][1]))
                owner.setdefault(p, (name, where))
                ctype = b['parts'][ref]
                if ref in b['connectors']:
                    continue
                pp = passive_part(ctype)
                if pp:
                    # a passive part: its file in catalog/passives/ must exist, and when the file
                    # knows the pin count the pin must be one of them
                    if not os.path.exists(os.path.join(PASSIVES, pp[0] + '.json')):
                        missing.add(ctype)
                    elif pp[1] and not (num.isdigit() and 1 <= int(num) <= pp[1]):
                        problems.append('%s: %s: %s (%s) has no pin %s' % (where, p, ctype, pp[0], num))
                    continue
                pins_of, used = chip_pins(ctype)
                if pins_of is None:
                    missing.add(ctype)
                    continue
                k = int(num)
                if k not in pins_of:
                    problems.append('%s: %s: %s (%s) has no pin %d' % (where, p, ctype, used, k))
                elif pins_of[k] in ('power', 'ground') and name not in CARD_SUPPLY:
                    problems.append('%s: %s is a %s pin of %s but is in net %s' % (where, p, pins_of[k], ctype, name))
        for g in b['gates']:
            ref = g['id'].split('/')[0]
            if ref not in b['parts']:
                problems.append('%s: gate %s: no part %s' % (g['where'], g['id'], ref))
                continue
            for k in g['inputs'] + [g['output']]:
                if '%s.%d' % (ref, k) not in owner and '%s.%d' % (ref, k) not in b['open'] | b['nc']:
                    problems.append('%s: gate %s pin %d is in no net' % (g['where'], g['id'], k))
        for p in b['open'] | b['nc']:
            if p in owner:
                problems.append('%s is marked open/nc but is in net %s (%s)' % (p, owner[p][0], owner[p][1]))
        for p in sorted(b['inferred']):
            # a part's ref alone on an inferred line: its TYPE is worked out, not printed at it
            if '.' not in p:
                if p not in b['parts']:
                    problems.append('%s is marked inferred but is not a part' % p)
                continue
            if p not in owner:
                problems.append('%s is marked inferred but is in no net' % p)
        b['owner'] = owner
    # across blocks: a board position is one chip, so the same type everywhere, and each pin used once
    gtype, gpin = {}, {}
    for bn, b in blocks.items():
        for ref, t in b['parts'].items():
            if ref in gtype and gtype[ref][0] != t:
                problems.append('part %s is %s in block %s but %s in block %s' % (ref, t, bn, gtype[ref][0], gtype[ref][1]))
            gtype.setdefault(ref, (t, bn))
        for p, (name, where) in b['owner'].items():
            if name in CARD_SUPPLY:
                continue
            if p in gpin and gpin[p][0] != bn:
                problems.append('%s: pin %s is used in block %s (net %s) and in block %s (net %s)' % (where, p, bn, name, gpin[p][0], gpin[p][1]))
            gpin.setdefault(p, (bn, name))
    # a port line on the sheet that holds the block boxes names a signal that leaves the block: it must be a net there
    for r in files:
        for bn, names in r['ports'].items():
            if bn not in blocks:
                problems.append('%s: port list for block %s, which has no reading' % (r['file'], bn))
                continue
            for nm in names:
                if nm not in blocks[bn]['nets']:
                    problems.append('%s: port %s of block %s is not a net in that block' % (r['file'], nm, bn))
    # a gate is named REF/<output pin>, so one name is one gate everywhere
    gseen = {}
    for bn, b in blocks.items():
        for g in b['gates']:
            ref, _, num = g['id'].partition('/')
            if num != str(g['output']):
                problems.append('%s: gate %s must be named %s/%d (after its output pin)' % (g['where'], g['id'], ref, g['output']))
            sig = (tuple(g['inputs']), g['output'], g['kind'])
            if g['id'] in gseen and gseen[g['id']][0] != sig:
                problems.append('%s: gate %s differs from %s' % (g['where'], g['id'], gseen[g['id']][1]))
            gseen.setdefault(g['id'], (sig, g['where']))
    return blocks, problems, sorted(missing)


PASSIVE_R = re.compile(r'^\d*\.?\d+[KM]?OHM$')
PASSIVE_C = re.compile(r'^\d*\.?\d+(PF|NF|UF)$')
SUPPLY_NAMES = SUPPLY | {'5V'}


def sig(name, parts):
    """A reading name -> (stored name, active, printed). A tilde marks active low (BD~00 -> BD00,
    low, printed BD~00); an unnamed net REF_pin and a supply have no level; any other name is high."""
    if name in SUPPLY_NAMES or name in CARD_SUPPLY:
        return name, 'none', None
    ref, _, num = name.rpartition('_')
    if ref in parts and num.isdigit():
        return name, 'none', None
    if '~' in name:
        return name.replace('~', ''), 'low', name
    return name, 'high', None


def port_name(name):
    """The port name for a signal: the tilde written as _0, the way the sheet's other ports are named."""
    return name.replace('~', '_0')


def direction(pins, parts):
    """(direction, confidence, note) of a port, from the catalogue roles of the chip pins on its net
    inside the block. Drivers outside the block are not seen, so this is INFERRED, never read."""
    roles = set()
    for p in pins:
        ref, _, num = p.rpartition('.')
        t = parts.get(ref)
        if t is None or is_passive(t):
            continue
        pins_of, _ = chip_pins(t)
        if pins_of and num.isdigit() and int(num) in pins_of:
            roles.add(pins_of[int(num)])
    why = 'from the catalogue roles of the chip pins on this signal inside the block; drivers outside the block are not counted'
    if 'output' in roles:
        return 'output', 'inferred', 'inferred ' + why + ' (a chip output drives it)'
    if roles & {'input', 'clock', 'enable'}:
        return 'input', 'inferred', 'inferred ' + why + ' (only chip inputs on it)'
    return 'inout', 'open', 'direction not known: no catalogued chip pin on this signal inside the block'


def pin_at(p, conns):
    """A reading pin as the sheet file writes it: a connector pin as J.REF.a1 (row letter in lower
    case, as the format wants), any other pin as it is."""
    ref, _, num = p.rpartition('.')
    if ref in conns:
        return 'J.%s.%s' % (ref, num[0].lower() + num[1:] if num[:1].isalpha() else num)
    return p


def part_entry(ref, t, page):
    e = {'ref': ref}
    if PASSIVE_R.match(t):
        e.update(type='R', value=t)
    elif PASSIVE_C.match(t):
        e.update(type='C', value=t)
    elif t in ('R', 'C'):
        # no value printed on the drawing: the part with no value
        e['type'] = t
    else:
        e['type'] = t
    e['confidence'] = 'read'
    e['page'] = page
    return e


def write_sheet(files, blocks, path):
    """Put every block that has a reading into the sheet file at path: its parts, gates, nets, pages
    and ports, and an instance of it in the block whose sheet draws its box (a reading with port lines).
    The top level, the board facts and the blocks with no reading are left as they are.

    A card read as ONE block with no port lines, into a card file that has no blocks, is a flat
    card: its parts, gates and nets are the card's own top level (the way card 1050 is stored).
    The chips already placed in the card file stay and are marked read; a placed chip the reading
    does not have, a chip with another type, or a card that already has wires stops the run:
    nothing is overwritten."""
    d = json.load(open(path, encoding='utf-8'))
    flat = len(blocks) == 1 and not any(r['ports'] for r in files) and not d.get('blocks')
    src_by_page = {}
    for i, s in enumerate(d.get('sources', []), 1):
        pg = s.get('original', {}).get('pdfPage')
        if pg:
            src_by_page[str(pg)] = i
    total = len(d.get('sources', []))
    existing = {b['name']: b for b in d.get('blocks', [])}
    parent_of = {}
    for r in files:
        for bn in r['ports']:
            parent_of[bn] = (r['block'], r['ports'][bn])
    out_blocks = []
    for bn, b in blocks.items():
        if bn in parent_of or flat:
            parts = b['parts']
            blk = {'name': bn, 'ports': [], 'parts': [], 'gates': [], 'nets': [], 'pages': []}
            for pg in b['pages']:
                e = {'id': pg, 'sheetNumber': '%s of %d' % (pg, total)}
                if pg in src_by_page:
                    e['source'] = src_by_page[pg]
                blk['pages'].append(e)
            conns = b['connectors']
            # on a flat card the backplane and front connectors keep the card form of FORMAT.md:
            # ref P or F, pins P.<n>; only other sockets become J.REF
            plain = {ref for ref in conns if flat and ref in ('P', 'F')}
            jconns = {ref: v for ref, v in conns.items() if ref not in plain}
            for ref in sorted(parts):
                # a flat card's P or F with no connector line: the circled pins of a connector
                # that is not known yet (FORMAT.md: P.<n>, F.<n>), so no part is written for it
                if flat and ref in ('P', 'F'):
                    continue
                if ref not in conns:
                    e = part_entry(ref, parts[ref], b['partpage'][ref])
                    if ref in b['inferred']:
                        e['confidence'] = 'inferred'
                        e['note'] = 'The type is worked out, not printed at the part; the card note says how.'
                    blk['parts'].append(e)
            for ref, ((cat, use), pg) in conns.items():
                rows = set()
                most = 0
                for pins in b['nets'].values():
                    for p, _ in pins:
                        m = re.match(re.escape(ref) + r'\.([A-Z])(\d+)$', p)
                        if m:
                            rows.add(m.group(1).lower()); most = max(most, int(m.group(2)))
                card_conns = d.setdefault('connectors', [])
                if ref in plain:
                    if not any(c['ref'] == ref for c in card_conns):
                        card_conns.append({'ref': ref, 'catalog': cat, 'use': use})
                    continue
                card_conns[:] = [c for c in card_conns if c['ref'] != 'J.' + ref]
                card_conns.append({'ref': 'J.' + ref, 'catalog': cat, 'use': use, 'rows': sorted(rows), 'pinsPerRow': most})
            seen = set()
            for g in b['gates']:
                if g['id'] in seen:
                    continue
                seen.add(g['id'])
                kind = g['kind'] if g['kind'] in ('nand', 'nor', 'not', 'and', 'or', 'buffer', 'and-or-invert') else 'other'
                ge = {'id': g['id'], 'part': g['id'].split('/')[0], 'kind': kind, 'inputs': g['inputs'], 'output': g['output'], 'confidence': 'read'}
                if kind == 'other' and g['kind'] != 'other':
                    ge['note'] = 'read as ' + g['kind']
                blk['gates'].append(ge)
            netpins = {}
            for name, pins in b['nets'].items():
                uniq = []
                for p, _ in pins:
                    if p not in uniq:
                        uniq.append(p)
                netpins[name] = uniq
                n, act, printed = sig(name, parts)
                ne = {'name': n, 'active': act}
                if printed:
                    ne['printed'] = printed
                # a supply named by a supply line (not a fixed one) is marked in the file, so the
                # sheet check knows it too
                if name in CARD_SUPPLY and name not in SUPPLY:
                    ne['supply'] = True
                # a pin named by a letter and a number (socket 18A: E1) is stored with the letter in
                # lowercase, the form the file format allows (e1)
                ne['pins'] = [{'at': pin_at(p, jconns), 'confidence': 'inferred' if p in b['inferred'] else 'read'} for p in uniq]
                blk['nets'].append(ne)
            # the pins drawn as stubs (nc) and the ones not settled (open) are kept as a block note
            notes = list(b['notes'])
            if b['nc']:
                notes.append('Pins drawn as unconnected stubs: ' + ' '.join(sorted(b['nc'])))
            if b['open']:
                notes.append('OPEN, pins not settled from the drawing (left out of every net): ' + ' '.join(sorted(b['open'])))
            blk['note'] = '\n'.join(notes)
            # ports: the names on the parent sheet's port lines, in order; BD~00..BD~23 as one bus port
            names = []
            for nm in (parent_of[bn][1] if bn in parent_of else []):
                if nm not in names:
                    names.append(nm)
            bus = [nm for nm in names if re.match(r'^BD~\d\d$', nm)]
            for nm in names:
                if nm in bus and nm != bus[0]:
                    continue
                group = bus if nm in bus else [nm]
                pins = []
                for g in group:
                    pins += netpins.get(g, [])
                dr, conf, why = direction(pins, parts)
                s = []
                for g in group:
                    n, act, _ = sig(g, parts)
                    s.append({'net': n, 'active': act})
                blk['ports'].append({'name': 'BD_0' if nm in bus else port_name(nm), 'direction': dr, 'directionConfidence': conf, 'note': why, 'signals': s})
            out_blocks.append(blk)
    if flat:
        blk = out_blocks[0]
        for n in d.get('nets', []):
            if n.get('pins'):
                raise SystemExit('%s already has wires (signal %s): not overwritten' % (path, n['name']))
        read = {e['ref']: e for e in blk['parts']}
        kept = []
        for e in d.get('parts', []):
            r = read.pop(e['ref'], None)
            if r is None:
                raise SystemExit('%s: placed part %s (%s) is not in the reading' % (path, e['ref'], e['type']))
            if r['type'] != e['type']:
                raise SystemExit('%s: part %s is %s in the card file and %s in the reading' % (path, e['ref'], e['type'], r['type']))
            e['confidence'] = r['confidence']
            e['note'] = r.get('note', 'Type and pins read on the original page.')
            kept.append(e)
        d['parts'] = kept + [read[ref] for ref in sorted(read)]
        d['gates'] = blk['gates']
        d['nets'] = blk['nets']
        if files[0]['print']:
            # the card is one print of several (print lines): the card file has ONE page, and it
            # shows the source the card's print was read from. The reading's page number is that
            # source's number, so the parts and gates go on the card's one page and the page
            # points at that source (card 1090, 2026-12-26: the parts came out on "page 2" of a
            # card with one page, which retroschematic check refuses).
            pages = d.get('pages', [])
            if len(pages) != 1:
                raise SystemExit('%s: a card read from one print of several must have one page, it has %d' % (path, len(pages)))
            for e in d['parts'] + d['gates']:
                if e.get('page') == files[0]['page']:
                    e['page'] = pages[0]['id']
            pages[0]['source'] = int(files[0]['page'])
        sheet = d.setdefault('sheet', {})
        sheet['note'] = 'Parts, gates and wires read pin by pin from the original page.' + ('\n' + blk['note'] if blk['note'] else '')
        stamp = d.get('file') or {'revision': 0}
        stamp['revision'] = stamp.get('revision', 0) + 1
        stamp['modified'] = datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
        d['file'] = stamp
        with open(path, 'w', encoding='utf-8', newline='\n') as f:
            json.dump(d, f, indent=2, ensure_ascii=False)
            f.write('\n')
        print('wrote the flat card %s: %d parts, %d gates, %d nets' % (path, len(d['parts']), len(d['gates']), len(d['nets'])))
        return
    # instances in the parent blocks; a signal the parent level does not have yet is added there with no pins
    byname = dict(existing)
    for blk in out_blocks:
        byname[blk['name']] = blk
    for blk in out_blocks:
        parent = byname[parent_of[blk['name']][0]]
        have = {(n['name'], n['active']) for n in parent['nets']}
        conns = []
        for p in blk['ports']:
            nets = []
            for s in p['signals']:
                key = (s['net'], s['active'])
                if key not in have:
                    ne = {'name': s['net'], 'active': s['active'], 'pins': []}
                    parent['nets'].append(ne)
                    have.add(key)
                nets.append({'net': s['net'], 'active': s['active']})
            conns.append({'port': p['name'], 'nets': nets})
        inst = parent.setdefault('instances', [])
        inst[:] = [i for i in inst if i['name'] != blk['name']]
        inst.append({'name': blk['name'], 'block': blk['name'], 'connections': conns})
    order = [b['name'] for b in d.get('blocks', [])]
    for blk in out_blocks:
        if blk['name'] not in order:
            order.append(blk['name'])
    d['blocks'] = [byname[n] for n in order]
    # every save raises the file's revision and sets its time (FORMAT.md, "File stamp")
    stamp = d.get('file') or {'revision': 0}
    stamp['revision'] = stamp.get('revision', 0) + 1
    stamp['modified'] = datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
    d['file'] = stamp
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(d, f, indent=2, ensure_ascii=False)
        f.write('\n')
    print('wrote %d blocks into %s' % (len(out_blocks), path))


# words that mark a note as an open point for a person (open-points)
OPEN_WORDS = re.compile(r'\bOPEN\b|\bopen\b|not known|unknown|cannot be read|can not be read|not readable|unreadable|'
                        r'cannot be made out|not settled|left out|not printed|no text|blotted|reads? \S+ or \S+|\bor\b \d')


def natural(ref):
    """Sort key that puts 2A before 10A and pin 2 before pin 10."""
    return [int(v) if v.isdigit() else v for v in re.split(r'(\d+)', ref)]


def read_folder(folder):
    """The reading files of a folder -> (the files of the card, the files of older prints).

    A folder whose files have no print line is one card on several sheets: all files are the
    card. With print lines every file is a whole card of its own print; the one print not
    marked older is the card."""
    files = [parse_file(os.path.join(folder, f)) for f in sorted(os.listdir(folder)) if re.match(r'^p\d+\.txt$', f)]
    marked = [r for r in files if r['print']]
    if not marked:
        return files, []
    if len(marked) != len(files):
        raise SystemExit('%s: %s has a print line, so every file of the folder needs one' % (folder, marked[0]['file']))
    card = [r for r in files if not r['older']]
    if len(card) != 1:
        raise SystemExit('%s: exactly one print is the card; %d files have a print line without "older"' % (folder, len(card)))
    return card, [r for r in files if r['older']]


def mates(blocks):
    """{pin: the other pins of its net} over all blocks of a merged reading."""
    m = {}
    for b in blocks.values():
        for v in b['nets'].values():
            pins = frozenset(p for p, _ in v)
            for q in pins:
                m[q] = pins - {q}
    return m


def compare_prints(card, card_blocks, old):
    """Prints how one older print differs from the card's print: part types and wiring."""
    old_blocks, problems, _ = merge([old])
    new_parts = {ref: t for b in card_blocks.values() for ref, t in b['parts'].items()}
    old_parts = {ref: t for b in old_blocks.values() for ref, t in b['parts'].items()}
    print('older print %s (%s), kept for comparing with print %s (%s): %d problem(s) of its own'
          % (old['print'], old['file'], card['print'], card['file'], len(problems)))
    for q in problems:
        print('  older: ' + q)
    only_old = sorted(set(old_parts) - set(new_parts), key=natural)
    only_new = sorted(set(new_parts) - set(old_parts), key=natural)
    if only_old:
        print('  parts only on print %s: %s' % (old['print'], ' '.join(only_old)))
    if only_new:
        print('  parts only on print %s: %s' % (card['print'], ' '.join(only_new)))
    for ref in sorted(set(old_parts) & set(new_parts), key=natural):
        if old_parts[ref] != new_parts[ref]:
            print('  %s: %s on print %s, %s on print %s' % (ref, old_parts[ref], old['print'], new_parts[ref], card['print']))
    a, b = mates(old_blocks), mates(card_blocks)
    shared = set(old_parts) & set(new_parts)
    differ = sorted((q for q in set(a) | set(b) if q.split('.')[0] in shared and a.get(q) != b.get(q)), key=natural)
    print('  pins of shared parts wired differently: %d%s' % (len(differ), (': ' + ' '.join(differ)) if differ else ''))


def open_points(folders):
    """Markdown: per reading folder, what was left for a person."""
    for folder in folders:
        files, _ = read_folder(folder)   # the card's own print; an older print is not the card
        if not files:
            continue
        opens, pins, types, notes, block = set(), 0, 0, [], files[0]['block']
        for r in files:
            opens.update(r['open'])
            pins += sum(1 for v in r['inferred'] if '.' in v)
            types += sum(1 for v in r['inferred'] if '.' not in v)
            notes.extend(n for n in r['notes'] if OPEN_WORDS.search(n))
        print('## %s (%s)\n' % (os.path.basename(os.path.normpath(folder)), block))
        print('- Pins left open: %s' % (', '.join(sorted(opens, key=natural)) if opens else 'none'))
        print('- Worked out, not read as printed: %d pins, %d part types' % (pins, types))
        for n in notes:
            print('- ' + n)
        print()


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    if sys.argv[1] == 'open-points':
        open_points(sys.argv[2:])
        return 0
    folder = sys.argv[2]
    files, older = read_folder(folder)
    blocks, problems, missing = merge(files)
    for old in older:
        compare_prints(files[0], blocks, old)
    if older:
        # merge() keeps the card's supplies in a module value that write_sheet reads: an older
        # print was merged last, so the card is merged again
        blocks, problems, missing = merge(files)
    for bn, b in blocks.items():
        npins = sum(len(set(p for p, _ in v)) for v in b['nets'].values())
        print('block %s: sheets %s, %d parts, %d nets, %d pins, %d gates' % (bn, ','.join(b['pages']), len(b['parts']), len(b['nets']), npins, len(b['gates'])))
    if missing:
        print('no catalogue entry (pins not checked): ' + ' '.join(missing))
    for p in problems:
        print('PROBLEM ' + p)
    print('%d problem(s)' % len(problems))
    if sys.argv[1] == 'json':
        out = {bn: {'pages': b['pages'], 'parts': b['parts'], 'partpage': b['partpage'],
                    'boxes': b['boxes'], 'gates': b['gates'], 'notes': b['notes'],
                    'nets': {n: sorted(set(p for p, _ in v)) for n, v in b['nets'].items()}} for bn, b in blocks.items()}
        json.dump(out, open(sys.argv[3], 'w', encoding='utf-8'), indent=1)
    if sys.argv[1] == 'sheet':
        # written even with problems: they are printed above, stay in the exit code, and each one
        # must have a note in the readings and an entry in BUGS.md
        write_sheet(files, blocks, sys.argv[3])
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main())

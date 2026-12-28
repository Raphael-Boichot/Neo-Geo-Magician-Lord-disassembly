#!/usr/bin/env python3
"""Lists the labels of the source that may be plain numbers. The identical rebuild never shows this mistake: only a moved program does.

Usage: doubtful_labels.py [src_dir, default src]        (make doubtful)

An immediate, or an address held in data, is listed when its value also reads as
  round     a multiple of $1000: a position or speed in 16.16 ($0A0000 = 10 pixels), or a mask
  vram      $7000 to $75FF, the fix layer, in an instruction: the number may be a place on the screen
  score     decimal digits only and at least two zeros at the end: a score in BCD (70000)
Read each one in the code. A number takes the hint `number ADDRESS` in tools/hints.txt (ADDRESS = the instruction); an address takes the
hint `address ADDRESS ; reason`: its label is right, and it is not listed again. Data: a cell that is not a pointer takes another letter in symbols/data_layout.csv.
"""
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import config    # noqa: E402


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else 'src'
    at, uses = {}, []
    for f in sorted(glob.glob(os.path.join(src, '*.s'))):
        name = None
        for n, line in enumerate(open(f, encoding='utf-8'), 1):
            k = re.match(r'([A-Za-z_][A-Za-z0-9_]*):', line)
            if k:
                name = name or []
                name.append(k.group(1))
                continue
            code, _, note = line.partition('\t| ')
            here = re.match(r'([0-9A-F]{6})', note)
            if here and name:
                for x in name:
                    at[x] = int(here.group(1), 16)
            if code.strip():
                name = None
            k = re.match(r'\s+([a-z]+(?:\.[bwl])?)\s+#([A-Za-z_][A-Za-z0-9_]*)\b', code)
            if k and here:
                uses.append((os.path.basename(f), n, here.group(1), k.group(1), k.group(2), code.strip()))
    read = set()
    if os.path.exists(config.HINTS):
        with open(config.HINTS, encoding='utf-8') as f:
            read = {int(k.group(1), 16) for k in (re.match(r'address\s+([0-9A-Fa-f]+)', x) for x in f) if k}
    listed = known = 0
    for f, n, here, mn, label, code in uses:
        k = re.match(r'(?:loc|sub|dat|tbl)_([0-9A-F]{6})$', label)
        v = int(k.group(1), 16) if k else at.get(label)
        if v is None:
            continue
        why = []
        if v % 0x1000 == 0:
            why.append('round')
        if 0x7000 <= v < 0x7600:
            why.append('vram')
        if re.fullmatch(r'[1-9][0-9]*00', f'{v:X}'):
            why.append('score')
        if why and int(here, 16) in read:
            known += 1
        elif why:
            listed += 1
            print(f'{here}  {"/".join(why):12} {v:06X}  {code.expandtabs(1)}   ({f}:{n})')
    print(f'{len(uses)} immediates written as labels, {listed} to read, {known} read before (hints)')


if __name__ == '__main__':
    main()

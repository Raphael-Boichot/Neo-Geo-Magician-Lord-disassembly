"""Magician Lord: pieces of the maps that no list of a stage points to, for tools/unused_sheets.py.

A map block is four pieces of 8 x 8 tiles, row by row, packed in runs. Each run starts with a byte (bits 7-6 the kind, bits 5-0 the count - 1), then
the attributes (palette, flips) and the tile number. Kinds: 0 new low byte of the attributes for each tile (or, for the blank tile $20, the same tile
again), 1 new palette, 2 same attributes, 3 both new. The palette is a number of the palette RAM; the game fills it from the list at $001000 with a shift
that depends on the stage. No stage uses these pieces, so the shift is that of the pieces next to them (I), or chosen by eye (?).
"""

# name, addresses in rows of pieces, shift, tag of the palette
PIECES = [
    ('Armour in a niche', [[0x6A5AB]], 0, 'I'),
    ('Mountain', [[0x6A99B, 0x6AA34], [0x6AA6A, None]], 0, 'I'),
    ('Frieze with skulls', [[0x737D3, 0x73843]], 512, 'I'),
    ('Castle wall with towers', [[0x710F6, 0x711FE, 0x714AA], [0x7106E, 0x711AF, 0x71536]], 256, '?'),
    ('Town, small tiles', [[0x71F2B, 0x71FA1], [0x72005, 0x72073]], 256, '?'),
]


def piece(rom, a):
    """64 (tile, attributes)"""
    out = []
    while len(out) < 64:
        n, kind = (rom[a] & 0x3F) + 1, rom[a] >> 6
        at, high, tile = rom[a + 1] << 8 | rom[a + 2], rom[a + 3] << 8, rom[a + 3] << 8 | rom[a + 4]
        a += 5
        out.append((tile, at))
        if kind == 0 and tile == 0x20:
            out += [(tile, at)] * (n - 1)
            continue
        for _ in range(n - 1):
            if kind == 0:
                at, a = at & 0xFF00 | rom[a], a + 1
            elif kind == 1:
                at, a = at & 0xFF | rom[a] << 8, a + 1
            elif kind == 3:
                at, a = rom[a] << 8 | rom[a + 1], a + 2
            tile, a = high | rom[a], a + 1
            out.append((tile, at))
    return out


def pictures(rom):
    for name, rows, shift, tag in PIECES:
        cells = []
        for y, row in enumerate(rows):
            for x, a in enumerate(row):
                if a is None:
                    continue
                for i, (tile, at) in enumerate(piece(rom, a)):
                    if tile != 0x20:
                        cells.append((x * 128 + i % 8 * 16, y * 128 + i // 8 * 16, (tile | (at & 0xF0) << 12) & 0x7FFF, bool(at & 1), bool(at & 2),
                                      0x1000 + 32 * ((at >> 8) + shift)))
        yield {'name': name, 'tag': 'C', 'palette': '', 'palette_tag': tag, 'map': f'{rows[0][0]:06X}'}, cells

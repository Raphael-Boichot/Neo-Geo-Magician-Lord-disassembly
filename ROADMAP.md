# Roadmap

Levels: see [SKILL.md](SKILL.md). `done` only when the test holds in full.

| ROM | L0 | L1 | L2 | L3 | L4 | L5 | L6 |
|---|---|---|---|---|---|---|---|
| P (68000), MVS `005-pg1.p1` | done | | partial: 13 computed jumps unresolved, enemy routines not traced, no coverage run | | | | |
| P (68000), AES `005-p1.p1` | not started: SHA-1 matches MAME `maglordh`, only the debug switch compared | | | | | | |
| M1 (Z80) | not started | | | | | | |
| S1, C (graphics) | not started | | | | | | |
| V (samples) | not started | | | | | | |
| Neo Geo CD | waits for the owner's go | | | | | | |

## Sound driver

Alpha Denshi, "Operation System Program for Music & Effective Sound Ver. 1.2", 18 February 1990, by M. Chiba. Not the MAKOTO driver:
`gen_m1.py` and `music.py` do not read it.

## Left on purpose

Closed subjects and what remains in each, one line each (stop rule of SKILL.md).

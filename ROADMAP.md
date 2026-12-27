# Roadmap

Levels: see [SKILL.md](SKILL.md). `done` only when the test holds in full.

| ROM | L0 | L1 | L2 | L3 | L4 | L5 | L6 |
|---|---|---|---|---|---|---|---|
| P (68000), MVS `005-pg1.p1` | done | | partial: 32,321 instructions, no computed jump unresolved, nothing executed outside the trace; 15,155 (46.9 %) seen running in MAME | partial: 272 routines named (hidden features, main loop, most called, enemies, bosses, items) | partial: 74 RAM addresses named | | |
| P (68000), AES `005-p1.p1` | done | | partial: instructions traced: 32,054, no computed jump unresolved, nothing executed outside the trace; 14,434 (45 %) seen running in MAME | partial: 267 routines named, carried from MVS | partial: 73 RAM addresses named | | |
| M1 (Z80) | not started | | | | | | |
| S1, C (graphics) | not started | | | | | | |
| V (samples) | not started | | | | | | |
| Neo Geo CD | waits for the owner's go | | | | | | |

## Sound driver

Alpha Denshi, "Operation System Program for Music & Effective Sound Ver. 1.2", 18 February 1990, by M. Chiba. Not the MAKOTO driver:
`gen_m1.py` and `music.py` do not read it.

## Left on purpose

Closed subjects and what remains in each, one line each (stop rule of SKILL.md).

- Trace of the MVS program (step 5): 53 % of the instructions have not been seen running: probably (I) later parts of the stages, the bosses' ends, the six
  transformations, two-player play beyond the first stage, the ending, and code that nothing calls. Runs: attract mode, five bots, 14 forced starts
  (`cover_runs` of `game.json`), one with the debug switch, one with the unused story scene.
- Trace of the AES program ([aes/](aes), step 5): the same runs and the same kinds of code left as for the MVS program. Its hints were carried over from
  the MVS ones by matching the code. Runs with the MVS system ROM: an AES system ROM was not tried.
- [Differences between the two programs](docs/aes_mvs_differences.md): one table of the AES program and four data blocks are not read yet.
- About 45 entries marked "nothing calls it" in `tools/hints.txt` were traced from reading alone.
- Names (step 7) are limited on purpose, at the owner's choice: main routines only, small labels stay automatic. The names of
  enemies, bosses, items and forms come from two guides, listed in [docs/game_terms.md](docs/game_terms.md).

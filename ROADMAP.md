# Roadmap

Levels: see [SKILL.md](SKILL.md). `done` only when the test holds in full.

| ROM | L0 | L1 | L2 | L3 | L4 | L5 | L6 |
|---|---|---|---|---|---|---|---|
| P (68000), MVS `005-pg1.p1` | done | done | partial: 32,724 instructions, no computed jump unresolved, nothing executed outside the trace; 15,155 (46 %) seen running in MAME | partial: 272 routines named (hidden features, main loop, most called, enemies, bosses, items) | partial: 74 RAM addresses named | | |
| P (68000), AES `005-p1.p1` | done | done | partial: instructions traced: 32,457, no computed jump unresolved, nothing executed outside the trace; 14,434 (44 %) seen running in MAME | partial: 267 routines named, carried from MVS | partial: 73 RAM addresses named | | |
| M1 (Z80) | done | done, by `make m1-source m1-check` | partial: 3,746 instructions | partial: 152 names | partial | partial: 18 tunes and every code asked for ([docs/sound.md](docs/sound.md)) | |
| S1, C (graphics) | done, by `make gfx-source gfx-check` | | | | | partial: unused tiles ([docs/unused_data.md](docs/unused_data.md)) | |
| V (samples) | done, cut into 147 samples, by `make samples-table samples-source samples-check` | | | | | done: who plays each one (`m1/samples.csv`) | |
| Neo Geo CD | waits for the owner's go | | | | | | |

## Sound driver

Alpha Denshi, "Operation System Program for Music & Effective Sound Ver. 1.2", 18 February 1990, by M. Chiba. Not the MAKOTO driver.
The kit reads it since version 8 (`tools/music_text.py`, block `sound` of `game.json`). The sound, graphics and sample ROMs are the same in both versions: they are
rebuilt once, at the root.

## Left on purpose

Closed subjects and what remains in each, one line each (stop rule of SKILL.md).

- Trace of the MVS program (step 5): 53 % of the instructions have not been seen running: probably (I) later parts of the stages, the bosses' ends, the six
  transformations, two-player play beyond the first stage, the ending, and code that nothing calls. Runs: attract mode, five bots, 14 forced starts
  (`cover_runs` of `game.json`), one with the debug switch, one with the unused story scene.
- Trace of the AES program ([aes/](aes), step 5): the same runs and the same kinds of code left as for the MVS program. Its hints were carried over from
  the MVS ones by matching the code. Runs with the MVS system ROM: an AES system ROM was not tried.
- [Differences between the two programs](docs/aes_mvs_differences.md): one table of the AES program and four data blocks are not read yet.
- About 180 entries marked "nothing calls it" in `tools/hints.txt` were traced from reading alone.
- Names (step 7) are limited on purpose, at the owner's choice: main routines only, small labels stay automatic. The names of
  enemies, bosses, items and forms come from two guides, listed in [docs/game_terms.md](docs/game_terms.md).
- Data (step 8): `symbols/data_layout.csv` describes 384,884 of 385,708 data bytes of the MVS program and 385,910 of 386,734 of the AES one. The other
  824 are the vector table (256 bytes, written by the generator) and one block that stays raw, `$01626C` to `$0164A3` on MVS and `$015F34` to `$01616B` on AES:
  pairs of words, no code that reads them was found and no run read them.
  The meaning of many small tables is not known: their rows only say what size the reader takes.
- `make relocate` (every module after the header moved, 26 modules): both moved programs give the same pictures as the originals in MAME, compared every
  300 frames for two minutes: demo, two bots from the first stage, 14 forced stages, debug switch, and on AES the opening story. Not compared: two players,
  the ending, code that these runs never reach. An address left as a number there would not show.
- Sound, graphics and samples (step 9): the 11 ROMs rebuild identically. Left: small labels of the sound program, the meaning of each letter of the music text,
  the use of each text tile of S1, the palettes of the unused pictures.

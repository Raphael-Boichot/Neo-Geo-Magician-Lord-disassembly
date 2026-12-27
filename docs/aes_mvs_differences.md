# The two programs: AES and MVS

Magician Lord has two P ROMs and shares everything else (sound, samples, graphics). Each program has its own disassembly:

| | MVS | AES |
|---|---|---|
| P ROM | `005-pg1.p1` (MAME `maglord`) | `005-p1.p1` (MAME `maglordh`) |
| Files | the root of the repository | [aes/](../aes) (`make -C aes check`) |
| Opening story after HOW TO PLAY | never played, though it is in the ROM (`$02022A`) | played: call at `$00C0AE` to `$02005C` |
| Health | fewer points (table below) | more points |
| After losing a life | goes on at the place of the death | starts the section again |

The quickest way to tell a dump: the long at `$00C0AE` is `$4EB90002` on AES only; in MAME, the health gauge at the default difficulty has 2 points on MVS, 3 on AES.
Most of the other code is the same, moved by up to `$338` bytes. Player 1's block is at `$103B00` on MVS and `$103C00` on AES; player 2's at `$103C00` and `$103C80`.

## Health (C)

Byte 7 of the player is the health. It is set from a table indexed by the difficulty (`$100C63`, level minus 1), one table for the normal form and one for the
six transformations. The first value was also seen in MAME: 2 on MVS and 3 on AES at LEVEL 4 (the default).

| Difficulty | MVS normal (`$014D5E`) | AES normal (`$014A26`) | MVS transformed (`$014D56`) | AES transformed (`$014A1E`) |
|---|---|---|---|---|
| LEVEL 1 to 3 | 3 | 4 | 5 | 8 |
| LEVEL 4 to 6 | 2 | 3 | 4 | 6 |
| LEVEL 7 | 1 | 2 | 2 | 4 |
| LEVEL 8 | 1 | 1 | 2 | 2 |

The AES program also draws longer gauges (up to 8 points instead of 5, `$016946`). After a life is lost the player is invincible longer on MVS
(`$A0` in byte 9 at `$00D350`) than on AES (`$40` at `$00D160`).

## Where the game goes on after a life is lost (C)

- **MVS**: `$02C5F6`, called when the test of the ground succeeds (`$00DC92`) (I), keeps the scroll positions and the player's position in the player's block. When a life is
  lost, `$00CA54` copies the objects of the section to `$107000` (player 1) or `$10B000` (player 2); `$00CAD2` puts them back for the next life. The
  number of the current music is kept too (`$100CBD`), so that it goes on.
- **AES**: none of these routines exists. The section starts again from its beginning, or from a fixed point recorded in `$100C24`
  (numbers 3 to 15, written from `$03473C` on; the MVS program has them too) (I).

Both were seen in MAME with the same bot in the first stage: killed at the stone pillar, the MVS game goes on at the pillar, the AES game at the start of the stage.

## Other differences

- MVS clears and tests `$100CBC`, a flag that the bosses set while they start (I); AES changes the state `$100C1E` in those places.
- In the attract mode the MVS program also stays silent when `$D00046` is not 0 (`$00D180`): that byte is the DEMO SOUND setting of the cabinet, 1 = WITHOUT (W, owner's
  BIOS disassembly). AES tests only the soft DIP (I).
- AES has a table of 32 records of 22 bytes at `$031D4C` (position, speeds, flags of 32 objects, I), with code that uses it (`$032000`), not in the MVS program.
- Data blocks that differ at `$04B442`, `$051EAE`, `$056578` and `$056A76` (addresses of the MVS program); not read yet (?).

The [debug switches](debug_switches.md) are the same in both, at other addresses: see [aes/docs/debug_switches.md](../aes/docs/debug_switches.md).

# Hidden features: debug switches, an unused scene and unused objects

What the MVS program holds and nobody can reach, in home or arcade mode. The game has two program ROMs, so each one is judged on its own
(owner's rule). Sounds, pictures and maps that nothing uses are in [sound.md](sound.md)
and [graphics.md](graphics.md). Menus are in [menus.md](menus.md), button codes in [codes.md](codes.md).

## Master switch: byte `$0000FF` = `$DB`

The switch is a byte of the program ROM. It is `$FF` in both cartridges (MVS `005-pg1.p1` and AES `005-p1.p1`), so no player can turn it on.
On the development board that place was probably RAM (I): the unused start code at `$007388` and `$0073A2` writes `$DB` there.
Both programs test it at seven places. All effects below were seen in forced runs, with the byte changed in MAME's memory: `ROMPOKES=FF=DB`.

| Tested at (MVS) | Effect | Forced run (MVS) | Tag |
|---|---|---|---|
| `$00D3CA` | P1 C opens the debug menu below | menu seen, on the AES program too | C |
| `$00C72C` | P1 D pauses, P2 D goes on; P2 C sets the game state `$100C04` to 2 | PAUSE seen; P2 C started the section again without losing a life | C |
| `$00B13E` | P1 Select opens a colour table and tile editor (COL TBL, `$00A4EE`) | screen seen, its functions not tried | C |
| `$00CC36` | bar of blue and grey tiles on the left, drawn during the frame: probably a processor load meter (I) | seen | C |
| `$00C574` | P2 C cuts a wait short | not tried | I |
| `$0320B2` | skips a test of bit 7 of the player's byte 8 | not tried | I |
| `$00745E`, `$00AB28` | keep the tile numbers of each palette at `$000900`, for the colour table (RAM on the development board) | no effect on a cartridge: that place is ROM | I |

## Debug menu (`$012FE6`, table at `$0131E4`)

Up and Down move, A turns an item on or off, C closes. **Nothing works until STATPRINT is on**: without it the code returns at `$013028`.
The Japanese names are in half-width kana.

| Item | Flag | Effect | Forced run | Tag |
|---|---|---|---|---|
| STATPRINT | `$103988` | prints the player's values | seen | C |
| UNDER CHECK | `$103930` | freezes the game, prints values and a yellow square; A leaves | seen, meaning of the values not read | C |
| POWER CHANGE | `$103980` | Up and Down change the power (0 to 3), A leaves | 0 to 2 seen, POW gauge follows | C |
| V BIG CHANGE | `$103984` | vertical size of the sprite, A leaves | value changed, no change of the picture seen | C |
| H BIG CHANGE | `$103985` | horizontal size of the sprite, A leaves | same | C |
| ｽﾋｨﾄ ｶｴﾙ (change speed) | `$103982` | byte 2 of the player, 0 to 15 | `$0A` to `$0C` seen | C |
| ｼﾞｬﾝﾌﾟ ｶｴﾙ (change jump) | `$103983` | byte 3 of the player, 0 to 15 | `$0A` to `$08` seen | C |
| ｴﾚﾒﾝﾄ ﾍﾝｺｳ (change element) | `$103986` | byte 5 of the player | 1 to 3 seen, the orb changes from red to green | C |
| ﾍｪﾝｼﾝ!! (transform) | `$103987` | sets `$103823` to 3 | the player started again, no transformation seen | ? |
| ﾃｽﾄ ｷｬﾗ (test character) | `$10391F` | the stick changes the animation number of the player | seen, Down made the player vanish | C |
| HIT STATUS | `$10390D` | prints the positions and boxes used for hits | seen | C |
| HIT_CHE CK | `$10390C` | two large boxes with VPOS, HPOS, VBIG, HBIG, FLIP | seen | C |
| MUTEKI (invincible) | `$103931` | puts `$FF` in byte 9 of the player, the invincibility timer | about 2900 frames without losing a life; two lives lost without it, or without STATPRINT | C |

## Hidden scene: the opening story

`$02022A` plays the whole opening: "The following is a story of fantasy.", the book with the seal, Gal Agiese, "IT IS AN AGE OF TURMOIL." and the old man
with Elta. It has a Japanese and an English version, chosen by the country code. **Nothing calls it in the MVS program.** The AES program calls its own
copy (`$02005C`) at `$00C0AE`, right after HOW TO PLAY; the MVS code has the same instructions around, without this call. Seen in MAME (C, forced on MVS):
with the call put back in place of HOW TO PLAY (`PATCH=C0AC=4EB90002022A`), the MVS cartridge plays the scene to its end and goes on to the first stage.
Its three tunes, `$13`, `$18` and `$1A`, are played nowhere else, so the MVS program never plays them. It is not a debug tool. No player can reach it with this program, so it is hidden here; in the AES program it is a genuine scene.

## Development code that nothing calls

- `$000480` to `$000669`: monitor of the development board, at the same place in both programs. It waits for a command number in `$0006E8` and finds the routine
  in the table at `$00066A`: 0 gives the address of the last error message, 1 starts or goes on with the program (or answers "Run Aborted! Mode=User"),
  2 and 4 copy a block by bytes or by words, 3 reads or writes one byte or word. Its variables are in ROM on a cartridge, so it can't work there.
  Next to it, `$000200` writes and checks a block of memory and leaves "OK" in a register. Read in the code (I).
- `$01693C`: loads faded palettes from the table at `$001000`. `$016B26` and `$0276A4`: print pictures made of text tiles. Read in the code (I).
- `$0073A2` and `$00AC88`: start code of the development board with a hardware test (PROG, WORK, VRAM, PALETTE, pads, DIP switches, sound codes:
  HARD CHECK). Read in the code (I). Forced once from inside the game, it gave garbage and a watchdog reset, so the screen was not seen.
- `$0132BC` to `$013304`: small routines that turn debug flags on and off (`$10391C` to `$10391F`, `$103930`), left from an earlier menu whose items
  were routines (`$015B78`). Read in the code (I).
- `$02AFEC`: moves an object with the pad of player 2. Nothing calls it (I).
- Pad recorder in `Pad1_Read` (`$0074A0`) and `Pad2_Read` (`$007536`), in both programs. `bDemoPadMode` (`$1002C9`, one half byte for each pad) is 0 for the real pad and 1 to play a
  recorded demo. The value 2 records the pad at `$000B00` and `$000D00`, which is ROM in the cartridge and probably was RAM on the development board, and 3 goes
  on recording. The program only ever sets 0 and 1, so nothing starts a recording. Read in the code (I).

## Objects that no stage uses

The lists of the stages were read in full, in both programs (1,102 objects placed on MVS, 1,100 on AES). These entries of the object table `$036B8A` work and appear in no list.
Each was put in the first stage of the MVS program in MAME by changing one number of the list (C, forced). The AES program holds the same code; it was not run there.

| Object | Entry | Routine | What it does |
|---|---|---|---|
| 1UP item | 390 | `$0143AE` | gives one life: 2 lives became 3. The AES manual shows it among the items, but no stage holds it. A chest, entry 432, is made to hold it and is not placed either |
| Dark beast with a white back | 8 | `$02BA16` | walks across the ground; neither guide of [game_terms.md](game_terms.md) lists it |
| Large wheel | 282, 316, 366, 367 | `$03676A`, `$0367DA`, `$034A6C` | rolls through the screen |
| Round pedestal | 112 | `$032084` | stands on the ground. It reads the debug byte `$DB` at `$0320B2`; without it, it needs bit 7 of byte 8 of the player |

The extra lives given by the score are another thing, and genuine.

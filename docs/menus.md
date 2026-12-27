# Menus and screens that can be reached

| Screen | How to reach it | Code | Tag |
|---|---|---|---|
| Soft DIP settings: continue, demo sound, how to play, difficulty, bonus, hero, timer | operator menu of the MVS system ROM | table `$007096` | I |
| HOW TO PLAY demonstration | after Start; A skips it | seen in MAME | C |
| Memory card: SAVE and LOAD, YES or NO | "MEMORY CARD CONTINUE" on the title; the save question is at `$00B1D0` | `$00B22E`, `$00B36C`, `$00B45C` | I |
| PAUSE | Select of either player | `$00C706` | I |

## Unused scene in the MVS program: the opening story

`$02022A` plays the whole opening: "The following is a story of fantasy.", the book with the seal, Gal Agiese, "IT IS AN AGE OF TURMOIL." and the old man
with Elta. It has a Japanese and an English version, chosen by the country code. **Nothing calls it in the MVS program.** The AES program calls its own
copy (`$02005C`) at `$00C0B0`, right after HOW TO PLAY; the MVS code has the same instructions around, without this call. Seen in MAME (C, forced on MVS):
with the call put back in place of HOW TO PLAY (`PATCH=C0AC=4EB90002022A`), the MVS cartridge plays the scene to its end and goes on to the first stage.
It is not a debug tool, and no player can reach it on MVS.

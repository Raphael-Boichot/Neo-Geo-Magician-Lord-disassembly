# Menus and screens that can be reached

Genuine features of the MVS program: a player or an operator reaches them in home or in arcade mode. What this program holds and never shows is in
[debug_switches.md](debug_switches.md). The [AES program](../aes/docs/menus.md) has the same menus, and shows one scene more.

| Screen | How to reach it | Code | Tag |
|---|---|---|---|
| Soft DIP settings: continue, demo sound, how to play, difficulty, bonus, hero, timer | operator menu of the MVS system ROM | table `$007096` | I |
| HOW TO PLAY demonstration | after Start; A skips it | seen in MAME | C |
| Memory card: SAVE and LOAD, YES or NO | "MEMORY CARD CONTINUE" on the title; the save question is at `$00B1D0`. The manual (AES) says that the game is saved when the countdown of the CONTINUE screen reaches 0 | `$00B22E`, `$00B36C`, `$00B45C` | I |
| PAUSE | Select of either player (also in the AES manual) | `$00C706` | I |

# Menus and screens that can be reached

| Screen | How to reach it | Code | Tag |
|---|---|---|---|
| Soft DIP settings: continue, demo sound, how to play, difficulty, bonus, hero, timer | operator menu of the MVS system ROM | table `$007096` | I |
| HOW TO PLAY demonstration | after Start; A skips it | seen in MAME | C |
| Memory card: SAVE and LOAD, YES or NO | "MEMORY CARD CONTINUE" on the title; the save question is at `$00B1D0` | `$00B22E`, `$00B36C`, `$00B45C` | I |
| PAUSE | Select of either player | `$00C706` | I |

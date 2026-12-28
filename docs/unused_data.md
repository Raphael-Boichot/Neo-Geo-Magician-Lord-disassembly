# Unused sounds, pictures and maps

What the ROMs hold and the game never plays or shows. The sound, sample and graphics ROMs are the same in both versions, and so are the maps (at the same
addresses). Unused sounds are at the end of [sound.md](sound.md); unused objects, which do have code, are in [debug_switches.md](debug_switches.md).

How it was found: every picture of the picture table (8,192 entries, 1,835 different pictures on MVS and 1,834 on AES) was drawn by running the game's own
drawing routine, and every strip of the maps (1,376) was unpacked. Only these two kinds of code write sprite tiles; the text of the CONTINUE screen, its small countdown
included, is made of text tiles. Together they use 21,001 of the 22,866 tiles that are not blank, the same ones in both programs. 2,786 tiles, a few of
them blank, are in neither. 57 of these (`$4F00` to `$4F39`) are the NEO GEO logo that the system ROM draws. **The other 2,729 are used by nothing** (C), and none
of them was seen in 44 recorded runs (22 for each program).

## Notable pictures

Tile numbers are those of the C ROMs, 16 x 16 pixels, eight tiles per row. What a picture shows is a reading of the picture alone (I); nothing says in which stage
or for what it was meant.

| Tiles | Picture |
|---|---|
| `$59E0` to `$5A0F` | a horned beast on four legs, 7 tiles wide, one frame |
| `$5DC0` to `$5DFF` | a horned demon with bat wings, walking and folding its wings, at least four frames |
| `$49F0` to `$4A27` | a large face of a man with white hair and moustache, about 7 x 7 tiles |
| `$5BF8` to `$5C5F` | large figures 0 to 9, each 2 x 4 tiles. They would fit a countdown; the CONTINUE screen counts with small text figures instead |
| `$3AC8` to `$3B1F` | a mound that rises from the ground and becomes a small skeleton, which then runs: 24 frames |
| `$5180` to `$51BF` | a large eye or marble that turns, four frames of 4 x 4 tiles |
| `$3FE0` to `$3FFF` | a ball with spikes, 4 x 4 tiles |
| `$3CC0` to `$3CDF` | a ball that cracks, eight frames; just before it, ten leaves (`$3CB0`) |
| `$39D0` to `$3A1F` | a sword that turns, 2 x 2 tiles for each frame |
| `$4344` to `$434B`, `$4350` to `$4357` | turning coins with the letters E and T, and with 1000 and 100. The coins next to them, among them P, are used |
| `$48C0` to `$48DF` | wall plates, one with the word END, one with the letters E and D |
| `$5CE0` to `$5D05` | a bank of clouds |

The rest is mostly leftover pieces of scenery and single frames of things that are used.

## Pictures and maps that nothing points to

- 545 bytes among the pictures (`$04BADA` to `$0553E6` on MVS) belong to no entry of the picture table. Two groups there, at `$0523EF` and `$05245F`, are eight
  one-tile pictures each, for the tiles `$39D0` to `$39D7` of the sword that turns: the sword once had a table (I).
- 10,321 bytes of the maps (`$05D369` to `$07F6C1`, in 34 places between the strips) are 120 map strips that no list of a stage points to. They unpack without
  fault (C) and use 96 tiles found nowhere else: older versions of parts of the scenery (I). The largest places are `$060F87` (855 bytes), `$06CF48` (597) and
  `$06D52D` (521).

## Text tiles

The text ROM (S1) holds 3,282 tiles that are not blank, most of them Japanese characters. Which ones no text uses was not looked at.

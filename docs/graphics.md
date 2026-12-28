# Graphics

The six C ROMs hold 24,576 sprite tiles of 16 x 16 pixels, the S1 ROM 4,096 text tiles of 8 x 8. The same ROMs serve both programs. `make gfx-source` writes them as pictures in
`build/` (never committed) and `make gfx-check` rebuilds the seven ROMs from these pictures: all identical.

## How the game draws

- **Palettes**: 768 palettes of 16 colours at `$001000` in the P ROM, copied by `Palette_Load`. Numbers `$00` to `$7F` are the same in the whole game; from `$80` up they
  change with the stage (`Stage_LoadPalettes`).
- **Pictures**: the table at `$0374FC` (MVS) or `$0375FE` (AES) holds 8,192 numbers, for 1,835 different pictures on MVS and 1,834 on AES. A picture is a number of columns and rows,
  then the tiles. `Obj_DrawAll` sends the pictures of the objects to the video chip.
- **Maps**: each map block is four pieces of 8 x 8 tiles, packed. 1,376 pieces are in use. Same addresses in both programs.
- **Text**: the letters, the gauges and the countdown of the CONTINUE screen are text tiles.

## Unused pictures

Two sheets show them out of the game, so that nothing hides them: [raw tiles in grey](pictures/unused_raw.png) and [assembled, in colour](pictures/unused_colour.png). `make unused` writes both from
`symbols/unused_graphics.csv` and, for the pieces of maps, `tools/unused_game.py`. The title of each picture says where its colours come from: "inferred" means the palette of the used pictures next to
it, "guessed" means chosen by eye.

How they were found: every picture of the table was drawn by running the drawing routine of the game, and every map piece was unpacked. No other code writes sprite tiles. Together they use
21,001 of the 22,866 tiles that are not blank, the same ones in both programs. 2,786 tiles, a few of them blank, are in neither. 58 of these (`$4F00` to `$4F39` and `$4FFE`) belong to the NEO GEO logo that the system
ROM draws. **The other 2,728 are used by nothing** (C), and none was seen in 44 recorded runs, nor in a forced run of the ending.
A picture that is in the table and that no code asks for is not in this count: that was not looked for, except for the four objects below.

What a picture shows is a reading of the picture alone (I).

| Tiles | Picture |
|---|---|
| `$59E3` to `$5A0E` | a horned beast on four legs, one frame |
| `$5DC0` to `$5DFE` | a green winged demon, five frames. **It is the Gargoyle of stage 4 drawn again**: the game shows that enemy with nine pictures made of the tiles `$3B20` to `$3B91`, never with these |
| `$3610` to `$364F` | a man with the head of an eagle, five frames |
| `$49F0` to `$4A27` | the face of Gal Agiese seen from the side. The opening story and the CONTINUE screen show him from the front, in other tiles |
| `$5BF8` to `$5C5B` | large figures 0 to 9. They would fit a countdown; the CONTINUE screen counts with small text figures |
| `$3AC8` to `$3B1F` | a mound that rises from the ground and becomes a small skeleton, which then runs: 22 frames |
| `$5180` to `$51BF` | a large ball that turns, four frames. Neither the opening story nor the ending draws it: the ball at the centre of the book is part of the picture of the book. Other balls, which are in the picture table, are at `$3CE0` (a moon) and `$5100` (a ring) |
| `$3FE0` to `$3FFB` | a ball with spikes |
| `$3CC0` to `$3CDF`, `$3CB0` to `$3CB9` | a ball that cracks, eight frames; ten leaves |
| `$39D0` to `$3A1F` | a sword that turns |
| `$4344` to `$434B`, `$4350` to `$4357` | turning coins with E, T, 1000 and 100. The coins with P and 1UP next to them are in the picture table |
| `$48C2` to `$48DF` | wall plates, one with the word END, one with the letters E and D |
| `$5CE0` to `$5D0B` | a bank of clouds |
| `$32B0` to `$32D7`, `$28F4` to `$28FF`, `$5BB0` to `$5BBE`, `$3A38` to `$3A4F` | a larva, small objects, a moon or a claw, discs |

The rest is mostly scenery and single frames of things that are used.

The first four pictures of the sheets are not unused tiles but unused **objects**: the dark beast, the rolling wheel, the 1UP coin and the pedestal. Their code works and no stage holds them, see
[debug_switches.md](debug_switches.md). The manual describes the 1UP.

## Pictures and maps that nothing points to

- 545 bytes among the pictures (`$04BADA` to `$0553E6` on MVS) belong to no entry of the picture table. Two groups there, at `$0523EF` and `$05245F`, are eight one-tile pictures each, for the tiles
  `$39CF` to `$39D7` of the sword that turns: the sword once had a table (I).
- 10,321 bytes of the maps (`$05D369` to `$07F6C1`, in 34 places) are 120 map pieces that no list of a stage points to. They unpack without fault (C) and use 96 tiles found nowhere else. Among them: a
  castle wall with towers, a mountain, an armour in a niche, a frieze with skulls and a town made of small tiles.

## Text tiles

3,282 tiles of S1 are not blank, most of them Japanese characters. Which ones no text uses was not looked at.

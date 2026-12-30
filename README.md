# Neo Geo Magician Lord disassembly, MVS, AES and NGCD versions
## Work in progress

_Disclaimer: No original SNK copyrighted material is included in this repository. The GNU General Public License v3.0 applies exclusively to the disassembly methods, tools, and original interpretations or reconstructions of the code logic provided for explanatory and educational purposes. It does not grant any rights over the original SNK intellectual property._

This is part of a disassembly series of games I've been grinding for years on AES, MVS or NGCD. I know them sufficiently to guide the disassembly. The entry point was the [disassembly of the Neo Geo sp-s2 MVS bios](https://github.com/Raphael-Boichot/Neo-Geo-sp-s2-bios-disassembly), which is generic enough to understand low level interactions of game with the various bioses of the system. All the games disassembled here have a special significance for me, the list is closed, there won't be any other game I will put effort on. The series comprises:
- [disassembly of NGH-005 Magician Lord](https://github.com/Raphael-Boichot/Neo-Geo-Magician-Lord-disassembly) (my beloved first AES game, punish me more!)
- [disassembly of NGH-010 Cyber Lip](https://github.com/Raphael-Boichot/Neo-Geo-Cyber-Lip-disassembly) (the first Neo Geo AES game I ever played)
- [disassembly of NGH-014 Mutation Nation](https://github.com/Raphael-Boichot/Neo-Geo-Mutation-Nation-disassembly) (my first NGCD game)
- [disassembly of NGH-024 Last Resort](https://github.com/Raphael-Boichot/Neo-Geo-Last-Resort-disassembly) (game that I consider as one on the best shmup of all times, grinded on MVS and NGCD)
- [disassembly of NGH-032 Robo Army](https://github.com/Raphael-Boichot/Neo-Geo-Robo-Army-disassembly) (my second AES game, grinded on AES and arcade)
- [disassembly of NGH-037 Crossed Swords](https://github.com/Raphael-Boichot/Neo-Geo-Crossed-Swords-disassembly) (grinded on NGCD and MVS late after SNK's fall)
- [disassembly of NGH-039 King of the Monsters 2](https://github.com/Raphael-Boichot/Neo-Geo-King-of-the-Monsters-2-disassembly) (my guilty pleasure grinded in arcade with sister)
- [disassembly of NGH-040 Sengoku 2](https://github.com/Raphael-Boichot/Neo-Geo-Sengoku-2-disassembly) (my prefered game of the series, grinded on all existing supports)
- [disassembly of NGH-089 Pulstar](https://github.com/Raphael-Boichot/Neo-Geo-Pulstar-disassembly) (my second NGCG game, finished in hard mode)

That's it. As you can see, most are early releases prior to the VS fighting mania and some may have not aged very well from a 2026 gameplay point of view. But I still consider these games as very representative of the golden era of video games / 2D pixel art.

## Concerning Magician Lord specifically
This was my first Neo Geo game bundled with my beloved AES (sold since...). I have a love-hate relationship with this game. It's beautiful, it has an interesting gameplay (for an arcade game I mean) but god this is a tough game! I had the infamous set 1 which is considered as the real deal compared to the set 2. I think I remind seing the last level but not the game ending. My conclusion that still stand today: game not dapated to an arcade stick at all. I have more pleasure now playing on MVS with a [SNES adapter featuring autofire](https://github.com/Raphael-Boichot/SNES-to-Neo-Geo-MVS-controller-adapter). But this game is still tough and I'm not done one-crediting it. Fun fact, this is the only Neo Geo game to have AES (set 1) and MVS (set 2) versions not merged into one single rom. The disassembly so have an extra AES folder.

## What is in this repository
The source of the two programs of the game, which can be assembled again into the original ROMs, byte for byte. The names, the tables and the pages explain what the code does. The ROMs themselves belong to SNK and are not here: you need your own dumps.

- **MVS program** (MAME set `maglord`): the root of the repository, source in [src/](src).
- **AES program** (MAME set `maglordh`): the extra folder [aes/](aes). The [differences](docs/aes_mvs_differences.md) have their own page.
- Sound, graphics and samples are the same in both versions and are done once, at the root.

## How to rebuild
Install the tools listed in [HOW_TO_DISASSEMBLE.md](HOW_TO_DISASSEMBLE.md), then put the ROMs of `maglord` in `roms/mvs/` and those of `maglordh` in `aes/roms/mvs/`, with the names given in [docs/intake.md](docs/intake.md) and [aes/docs/intake.md](aes/docs/intake.md).

```
make roms-check source check                      # MVS program
make -C aes roms-check source check               # AES program
make m1-source m1-check                           # sound program
make gfx-source gfx-check                         # graphics
make samples-source samples-check                 # samples
```

Each check says `OK` when the ROM is identical to yours.

## What to read
- What a player can reach: [menus](docs/menus.md), [codes](docs/codes.md) (none found).
- **What is hidden**: [undocumented](docs/undocumented.md) is the way in. A debug menu, objects placed in no stage, sounds and pictures that nothing uses and, in the MVS program only, the whole opening story. For the AES program, see [its own page](aes/docs/undocumented.md).
- How it works: [sound](docs/sound.md), [music table](docs/music_table.md), [graphics](docs/graphics.md), [names of the game](docs/game_terms.md).
- [Elements of gameplay and trivia](docs/gameplay_and_trivia.md).

## What is not done
Every instruction found is traced and the program rebuilds, but only the main routines have a name, and about half of the code has not been seen running. The Neo Geo CD version is not started. [ROADMAP.md](ROADMAP.md) has the details, with the evidence.

In the pages, each fact has a tag: C is checked, W comes from an outside source, I is deduced, ? is a guess.

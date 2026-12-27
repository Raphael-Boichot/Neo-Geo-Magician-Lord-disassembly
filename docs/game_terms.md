# Names particular to the game

Names used in the symbol tables for the forms, items, enemies, bosses and stages. Names and facts only, no text of the guides.

- Guide A: Vc Viper, "Magician Lord" walkthrough, version 1.0, GameFAQs: <https://gamefaqs.gamespot.com/neo/563373-magician-lord/faqs/64363>.
- Guide B: THe MeSSiaH oF DaRKNeSS, "The Unofficial FAQ for Magician Lord", 18 January 1999, GameFAQs.
- ROM: text of the program itself. Where the ROM has a name, it wins.

Where the guides differ, the name of guide A is used, except "Skeleton" (guide A writes "Skelton") and "Death Bringer" (guide A has no name).
A name was given to a routine by putting its object number in the first stage in MAME and looking at the picture (tag C, forced), or by its place in the code (tag I).

## Forms and orbs

Two boxes hold the last two orbs. `Player1_Orbs` holds them (1 red, 2 blue, 3 green) and the table at `$014B6A` gives the form.

| Form | Number | Orbs | ROM (HOW TO PLAY) |
|---|---|---|---|
| Elta | 0 | one orb | |
| Dragon Warrior | 1 | red, red | DRAGON WARRIOR |
| Raijin | 2 | green, green | RAIJIN |
| Shinobi | 3 | red, green | SHINOBI |
| Samurai | 4 | blue, green | SAMURAI |
| Poseidon | 5 | blue, blue | POSEIDON |
| Waterman | 6 | red, blue | WATERMAN |

## Stages, guardians and bosses

The boss rooms are the stage numbers 8 to 15.

| Stage | Name in the ROM (English) | Guardian (guide B) | Boss (guide B) |
|---|---|---|---|
| 1 | Dale of evil gods. | Sword Skeleton (Skeleton Sword) | Face (Face of Evil) |
| 2 | To the evil mine. | Moon Demon (Skeleton of Moon) | Giant Eye (Pulsating Eye) |
| 3 | Highway leading to a foreign space. | Alien Fish (Alien) | Alien Dragon (Dragon Wyrm) |
| 4 | Castle of devils. | Wizard (Warlock) | Hellhound (Hell Hound) |
| 5 | Anderground passage of terror. | Axe Warrior (Boomerang Ax) | Eye Tower (Tower of Terror) |
| 6 | Corridor leading to hell. | Hell Mistress (Beautiful Assassin) | Hell Spawn (Hell's Creation) |
| 7 | Gal Agiese. | Sword Knight (Grand Knight) | Demon Giant (Incarnation of Az Atorse) |
| 8 | God of destruction reincarnates. | the seven again | Az Atorse (Spirit of Az Atorse) |

## Enemies

The number is the one of the object table at `$036B8A`, used by the lists of the stages.

| Name | Guide B | Numbers |
|---|---|---|
| Mosquito | same | 9, 14 |
| Arm Demon | Long Arm | 12, 13 |
| Electro Bird | same | 3 |
| Eyeball Skeleton | Ledge Horror | 16 |
| Alien Spider | | 17 |
| Floating Trilobite | Flying Head | 18 |
| Fish | same | 19 |
| Sword Master | same | 30, 31 |
| Wandering Skeleton | Skeleton | 32 |
| Gargoyle | same | 33 |
| Leap Demon | | 35, 36 |
| Face Shooter | Bug | 37 |
| Trilobite | same | 38, 39 |
| Winged Demon | Winged man | 40 |
| Skeleton | same | 41, 42 |
| Frog, frogman | same | 43, 44 |
| Gargoyle Knight | same | 45 |
| Chariot | Chariot Knight | 48 |
| Cat Girl | Cat | 49, 50 |
| Armor Dog | Armored Dog | 51 |
| Skull | same | 52, 53 |
| Floating Eye | Eye | 60, 61 |
| Treasure Hider (guide A: mimic) | Treasure Hider | contents of some chests |
| Death Bringer (guide A: tentacle monster) | Death Bringer | comes when the time is over |

## Without a routine

- Minion of the Wizard, small spiders, eyeballs, small fish and the other shots: made inside the routines of their owners, not named.
- Treasures: one routine for each kind of picture, left with their automatic labels. The points are in the table at `$0140DA`, 10 to 10,000 as it is written there.
- Collapsing, sinking and moving platforms: several routines each, the guides have no name for them.
- The shots of each form are chosen in the table at `$010AB8`, 16 routines a form, left with their automatic labels.

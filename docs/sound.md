# Sound: who asks for what

The two programs share one sound ROM (`005-m1.m1`, 256 KB) and three sample ROMs (`005-v11`, `005-v21`, `005-v22`). The driver is Alpha Denshi's
"Operation System Program for Music & Effective Sound Ver. 1.2" (18 February 1990, M. Chiba). Its source is written by `make m1-source` with the names of
[m1/names.csv](../m1/names.csv), the sizes of the tunes are in [music_table.md](music_table.md) and the samples in [m1/samples.csv](../m1/samples.csv).
No note and no sample is copied in this repository.

The codes were found by reading every call of the 68000 programs, and every table that holds codes (C for the address, I for the use when only the routine
was read). Both programs ask for the same 74 codes from `$04` up. The hardware test of the development board (`Dev_HardCheck`), which nobody can reach, can
send any code: it is not counted.

## How a code reaches the sound ROM

- `Sound_Play` (`$00D138` on MVS, `$00CF44` on AES) queues a code, `Sound_SendNext` (`$0099E2` on both) sends the queue, one code at a time.
- In the Z80, the interrupt at `$0066` takes the code. Tables of the sound ROM: tunes `$020E`, instruments and FM effects `$5AD0`, effects `$5D48`
  (three bytes for each code from `$20`), short samples `$55E0` (ADPCM-A, 104 records), long samples `$5850` (ADPCM-B, 80 records), SSG effects `$5FB8`.

| Codes | Meaning |
|---|---|
| `$01`, `$03` | codes of the system ROM: silence, start again |
| `$02` | code of the system ROM: tune `$02`, the jingle of the NEO-GEO logo |
| `$04` to `$1F` | tunes of the game; 18 hold music, the other ten are empty |
| `$20` to `$2F` | effects on the FM channels; only `$20`, `$26`, `$2D`, `$2E` and `$2F` hold something |
| `$30` to `$7F` | long samples (ADPCM-B): record number = code - `$30` |
| `$80` to `$E7` | short samples (ADPCM-A): record number = code - `$80` |
| `$E8` to `$EF` | effects on the SSG channels; only `$E9`, `$EA` and `$EB` hold something |
| `$F0` to `$F4`, `$FF` | commands: fades, pause, stop |

## Tunes

The system ROM asks for one more tune, `$02`: the jingle of the NEO-GEO logo, four FM channels (C). It plays while the logo is on the screen, because byte `$114` of
the header is 0 in both programs. It is genuine. In the other games of the series this jingle has the number `$5F`; here `$5F` is an empty sample code.

| Code | For | Asked by, MVS | AES |
|---|---|---|---|
| `$04` | boss beaten | `Boss_End` `$01B522`, `$01B68E` | `$01B330`, `$01B49C` |
| `$05` | music of stage 4 | table `$02B318` | table `$02B174` |
| `$06` | name entry after the game over | `NameEntry_Screen` `$028C22` | `$028A54` |
| `$07` | name entry, end of the screen | `NameEntry_Screen` `$02907C` | `$028EAE` |
| `$08` | music of stage 5 | table `$02B318` | table `$02B174` |
| `$0F` | silence before a new screen (one-letter tune) | `Demo_Play` `$00BC68`; `Game_Play` `$00BE6E`; `Game_RunStates` `$00BECC`; `Game_StateContinue` `$00BFD2`; `Game_StateNameEntry` `$00BFFA`; `HowToPlay_Play` `$00C1E6`; `Game_StatePlay` `$00C7BE` | `$00BC78`; `$00BE70`; `$00BECE`; `$00BFCC`; `$00BFF4`; `$00C1DE`; `$00C6FE` |
| `$10` | music of stages 1 and 6 | table `$02B318` | table `$02B174` |
| `$11` | bosses | `Boss_Face` `$01B9A0`; `Boss_GiantEye` `$01C4FA`; `Boss_AlienDragon` `$01CC2C`; `Boss_Hellhound` `$01D7A8`; `Boss_EyeTower` `$01DC82`; `Boss_HellSpawn` `$01E6EA`; `Boss_DemonGiant` `$01EDFA` | `$01B7AE`; `$01C308`; `$01CA46`; `$01D5C8`; `$01DAA2`; `$01E50A`; `$01EC1A` |
| `$12` | music of stages 2 and 7 | table `$02B318` | table `$02B174` |
| `$13` | opening story, first part | `Intro_Play` `$0202EE` | `$020120` |
| `$14` | start of a stage (map) | `Game_StateStartSection` `$00C396`, `$00C400` | `$00C34C`, `$00C3B2` |
| `$15` | CONTINUE screen | `Continue_Screen` `$027C64`, `$027D46` | `$027A96`, `$027B78` |
| `$16` | guardians | `Guardian_SwordSkeleton` `$0317CC`; `Guardian_MoonDemon` `$032334`; `Guardian_AlienFish` `$032840`; `Guardian_AxeWarrior` `$032F2A`; `Guardian_SwordKnight` `$0333C2`; `Guardian_Wizard` `$033750`; `Guardian_HellMistress` `$034194` | `$0315D2`; `$0323FE`; `$032910`; `$033000`; `$03349E`; `$033832`; `$03427C` |
| `$18` | opening story | `story.s` `$0232B6` | `$0230E8` |
| `$19` | top five scores | `NameEntry_Screen` `$028CCC` | `$028AFE` |
| `$1A` | opening story | `story.s` `$023292` | `$0230C4` |
| `$1B` | last boss | `Game_StateStartSection` `$00C434` | `$01F16E` |
| `$1C` | music of stage 3 | table `$02B318` | table `$02B174` |

The stages take their music from a table of eight codes, `10 12 1C 05 08 10 12 00`: stages 1 and 6, and 2 and 7, share a tune; stage 8 has none.

Tunes `$13`, `$18` and `$1A` are asked for by the opening story only. The AES program plays it, so they are normal there. **Nothing in the MVS program calls the
story, so an MVS cartridge never plays these three tunes** (C): they are hidden with the scene (see [debug_switches.md](debug_switches.md)).

## Effects and voices

| Code | For | Sample | Asked by, MVS | AES |
|---|---|---|---|---|
| `$20` | frog |  | `Enemy_Frog` `$02FF82` | `$02FD74` |
| `$21` | ball and chain. The effect is empty: silence |  | `Hazard_BallAndChain` `$035454` | `$035556` |
| `$26` | item taken |  | `Player_TakeItem` `$014186` | `$013E4E` |
| `$2D` | power orb taken |  | `Player_TakePowerOrb` `$014292` | `$013F5A` |
| `$2E` | extra life |  | `Player_AddLife` `$02EA86` | `$02E876` |
| `$2F` | coin |  | `Game_CoinSound` `$00708E` | `$00708E` |
| `$46` | voice of the CONTINUE screen, countries other than Japan | B22 at `$1601` | table `$0287D8` | table `$02860A` |
| `$47` | voice of the CONTINUE screen, countries other than Japan | B23 at `$1637` | table `$0287D8` | table `$02860A` |
| `$48` | voice of the CONTINUE screen, countries other than Japan | B24 at `$1650` | table `$0287D8` | table `$02860A` |
| `$49` | voice of the CONTINUE screen, countries other than Japan | B25 at `$1675` | table `$0287D8` | table `$02860A` |
| `$4A` | voice of the CONTINUE screen, Japan | B26 at `$0C01` | table `$0287D0` | table `$028602` |
| `$4B` | special voice of the CONTINUE screen, Japan | B27 at `$0C6A` | `Continue_Screen` `$027F92` | `$027DC4` |
| `$4C` | voice of the CONTINUE screen, countries other than Japan | B28 at `$16A9` | table `$0287D8` | table `$02860A` |
| `$4D` | voice of the CONTINUE screen, countries other than Japan | B29 at `$16D1` | table `$0287D8` | table `$02860A` |
| `$4E` | voice of the CONTINUE screen, countries other than Japan | B30 at `$16FA` | table `$0287D8` | table `$02860A` |
| `$53` | voice of the CONTINUE screen, Japan | B35 at `$0E01` | table `$0287D0` | table `$028602` |
| `$54` | voice of the CONTINUE screen, Japan | B36 at `$0E4B` | table `$0287D0` | table `$028602` |
| `$55` | voice of the CONTINUE screen, Japan | B37 at `$0E80` | table `$0287D0` | table `$028602` |
| `$56` | voice of the CONTINUE screen, Japan | B38 at `$0EBF` | table `$0287D0` | table `$028602` |
| `$57` | voice of the CONTINUE screen, Japan | B39 at `$0F06` | table `$0287D0` | table `$028602` |
| `$58` | voice of the CONTINUE screen, Japan | B40 at `$0F3E` | table `$0287D0` | table `$028602` |
| `$59` | voice of the CONTINUE screen, Japan | B41 at `$0F71` | table `$0287D0` | table `$028602` |
| `$5A` | special voice of the CONTINUE screen, other countries | B42 at `$172A` | `Continue_Screen` `$027F92` | `$027DC4` |
| `$5B` | voice of the CONTINUE screen, countries other than Japan | B43 at `$1774` | table `$0287D8` | table `$02860A` |
| `$C0` | enemy destroyed, boss exploding | A64 at `$0401` | `Boss_End` `$01B772`, `$01B842`, `$01B8C8`; `Obj_Die` `$02AD18`, `$02AD74` | `$01B580`, `$01B650`, `$01B6D6`; `$02AB40`, `$02AB9C` |
| `$C1` | shot that hits | A65 at `$043B` | `shots.s` `$011CEE`, `$011D36`, `$011D86` and 15 more; `Boss_GiantEye` `$01CA2C`; `Boss_HellSpawn` `$01E7F6`; `Boss_AzAtorse` `$01FEF8` | `$0119B6`, `$0119FE`, `$011A4E` and 15 more; `$01C83A`; `$01E616`; `$01FD2A` |
| `$C3` | alien dragon, alien cannon | A67 at `$048F` | `Boss_AlienDragon` `$01D120`; `Hazard_AlienCannon` `$03557E` | `$01CF50`; `$035680` |
| `$C7` | a shot | A71 at `$04DC` | `shots.s` `$011406` | `$0110D8` |
| `$C8` | hellhound | A72 at `$050A` | `Boss_Hellhound` `$01DB36` | `$01D956` |
| `$C9` | giant face, ball and chain | A73 at `$0538` | `Boss_Face` `$01C152`, `$01C1D6`; `Hazard_BallAndChain` `$03536A` | `$01BF60`, `$01BFE4`; `$03546C` |
| `$CA` | guardians: alien fish, moon demon, wizard | A74 at `$0556` | `Guardian_MoonDemon` `$032500`; `Guardian_AlienFish` `$032BE6`; `Guardian_Wizard` `$0339B6` | `$0325CA`; `$032CB6`; `$033A98` |
| `$CB` | wall spear | A75 at `$0589` | `Hazard_WallSpear` `$03527E` | `$035380` |
| `$CC` | hell mistress | A76 at `$05D8` | `Guardian_HellMistress` `$0342D2` | `$0343BA` |
| `$CD` | demon giant | A77 at `$059E` | `Boss_DemonGiant` `$01F100` | `$01EF20` |
| `$CE` | doors | A78 at `$05B9` | table `$02CC18` | table `$02CA08` |
| `$CF` | start button, end of the pause | A79 at `$0201` | `Player_Start` `$00BBD2`; `Player2_Start` `$00BC5E`; `Game_PauseOff` `$00C8DE` | `$00BBE2`; `$00BC6E`; `$00C814` |
| `$D2` | a shot | A82 at `$062C` | `shots.s` `$0117C8` | `$011490` |
| `$D4` | giant face, death of an enemy | A84 at `$0679` | `Boss_Face` `$01BAD0`; `Obj_Die` `$02ADDC` | `$01B8DE`; `$02AC08` |
| `$D5` | ceiling spike, chest | A85 at `$0696` | `Hazard_CeilingSpike` `$0351AE`; `Chest_Main` `$035888` | `$0352B0`; `$03598A` |
| `$D6` | a shot, elevator | A86 at `$06AF` | `shots.s` `$010ED4`; `Obj_Elevator` `$0350C2` | `$010BA6`; `$0351C4` |
| `$D7` | shots | A87 at `$06FF` | `shots.s` `$010CD4`, `$010CF8`, `$010D1C` and 9 more | `$0109A6`, `$0109CA`, `$0109EE` and 9 more |
| `$D8` | shots | A88 at `$0707` | `shots.s` `$010F2A`, `$010F54`, `$010F7E` and 9 more | `$010BFC`, `$010C26`, `$010C50` and 9 more |
| `$DA` | a shot | A90 at `$0718` | `shots.s` `$0116A4` | `$011376` |
| `$DB` | giant face | A91 at `$0750` | `Boss_Face` `$01C3C2` | `$01C1D0` |
| `$DC` | player: jump and moves | A92 at `$078B` | `player.s` `$00E804`, `$00FB8E`, `$01071C` | `$00E4D6`, `$00F860`, `$0103EE` |
| `$DD` | orb taken | A93 at `$0793` | `Player_TakeOrb` `$01427C` | `$013F44` |
| `$DE` | death of the player | A94 at `$07B1` | `Player_DeathEffect` `$00E1B8` | `$00DED2` |
| `$DF` | a shot. The record is empty (zeros): it plays the silent block at the start of the ROM | A95, empty | `shots.s` `$0117BC` | `$011484` |
| `$E0` | shots | A96 at `$038A` | `shots.s` `$0119BC`, `$011A84` | `$011684`, `$01174C` |
| `$E1` | sword skeleton | A97 at `$03B8` | `Guardian_SwordSkeleton` `$031A2E` | `$031834` |
| `$E2` | player hit | A98 at `$03DC` | `Player_CheckHits` `$00D5A0` | `$00D3BC` |

## Commands

| Code | For | Asked by, MVS | AES |
|---|---|---|---|
| `$F0` | fades the music: end of a guardian, before the last boss, giant face | `Boss_Face` `$01C4B2`; `Guardian_End` `$02B2C2`; `Unused_Pedestal` `$032172`; `Final_Start` `$0349EA` | `$01C2C0`; `$02B122`; `$032236`; `$034AE2` |
| `$F1` | fades the music: end of a stage or of a boss | `Game_StatePlay` `$00C784`; `Boss_End` `$01B4D4`, `$01B628`; `story.s` `$0232A2` | `$00C6E0`; `$01B2E2`, `$01B436`; `$0230D4` |
| `$F2` | pause: keeps the tune and stops it | `Game_PauseOn` `$00C89A` | `$00C7D0` |
| `$F3` | end of the pause: puts the tune back | `Game_PauseOff` `$00C8D0` | `$00C806` |
| `$FF` | stops the music | `Demo_Play` `$00BC70`; `Game_Play` `$00BE76`; `HowToPlay_Play` `$00C1EE`; `Boss_Face` `$01B998`; `Boss_GiantEye` `$01C4F2`; `Boss_AlienDragon` `$01CC24`; `Boss_Hellhound` `$01D7A0`; `Boss_EyeTower` `$01DC7A`; `Boss_HellSpawn` `$01E6E2`; `Boss_DemonGiant` `$01EDF2`; `Intro_Play` `$02022E`, `$020872`; `story.s` `$023456`; `Stage_PlayMusic` `$02B2F4` | `$00BC80`; `$00BE78`; `$00C1E6`; `$01B7A6`; `$01C300`; `$01CA3E`; `$01D5C0`; `$01DA9A`; `$01E502`; `$01EC12`; `$01F166`; `$020060`, `$0206A4`; `$023288`; `$02B156` |

## What nothing asks for

The same in both programs.

- **Tunes**: `$09` `$0A` `$0B` `$0C` `$0D` `$0E` `$17` `$1D` `$1E` `$1F` are empty and never asked for. Every tune that holds music is asked for by some code.
- **Effects of the SSG channels**: `$E9`, `$EA`, `$EB`, three short sounds. No code asks for them, so the game never uses the SSG channels for an effect (C).
- **Short samples that no effect asks for and no tune plays** (11, C): codes `$82` `$A3` `$B1` `$B9` `$C2` `$C4` `$C5` `$D0` `$D1` `$D3` `$D9`.
  Code `$C6` (record 70) is only a block of silence at the start of the ROM.
- **Long samples that no effect asks for and no tune plays** (4): `$3A` (0.3 s), `$52` (3.5 s), `$6A` (3.7 s) and `$6B` (3.1 s). The last three look like held
  musical notes on a spectrogram, not like voices (I). No voice of the cartridge is unused.
- **Leftover bytes in no record**: two short tails of samples at `$0388` (0.06 s) and `$074B` (0.14 s). `$07E2` to `$07FF` is filling (`$FF`).
- 157 of the 208 effect codes are never asked for. Most of them are only the effect number of a sample that the tunes play as an instrument or a drum.

Two codes are asked for and are silent: `$21` (ball and chain) has no text and `$DF` (one shot) has an empty record.

Record 64 of the long samples ends at `$0C23`, before its start. Only tune `$19` uses it, and MAME gives the same recording with either end. Probably `$0D23` was
meant (I).

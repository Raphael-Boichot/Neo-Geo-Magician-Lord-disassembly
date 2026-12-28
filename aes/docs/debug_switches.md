# Hidden features of the AES program: debug switches

Nobody can reach these with this program, in home or arcade mode. The same as in the MVS program: what each one does is explained in [the MVS page](../../docs/debug_switches.md). Here are the addresses in this program.
The master switch is byte `$0000FF` = `$DB` (`$FF` in the cartridge). Debug menu and MUTEKI seen in MAME on this program (`ROMPOKES=FF=DB`, C);
the other rows are read in the code, which is identical to that of the MVS program apart from the addresses (I).

| Function | MVS | AES |
|---|---|---|
| P1 C opens the debug menu | `$00D3CA` | `$00D1E0` |
| P1 D pauses, P2 C sets the game state to 2 | `$00C72C` | `$00C68A` |
| Tile numbers kept at `$000900`, colour table and tile editor | `$00745E`, `$00AB28` | same |
| Processor load meter | `$00CC36` | `$00CA02` |
| P2 C cuts a wait short | `$00C574` | `$00C504` |
| Skips a test of the player's byte 8 | `$0320B2` | `$032176` |
| Debug menu, its table | `$012FE6`, `$0131E4` | `$012CAE`, `$012EAC` |
| Start code of the development board | `$0073A2`, `$00AC88` | same |
| Routines that turn debug flags on and off | `$0132BC` | `$012F84` |
| Monitor of the development board, memory test | `$000480`, `$000200` | same |
| Faded palettes; pictures of text tiles | `$01693C`; `$016B26`, `$0276A4` | `$016604`; `$0167EE`, `$0274D6` |
| Object moved with the pad of player 2 | `$02AFEC` | `$02AE1C` |

## Objects that no stage uses

The same as in the [MVS program](../../docs/debug_switches.md): the 1UP item, a dark beast, a large wheel and a round pedestal are in the object table and in no list of
a stage. Read in the data of this program (I), seen in MAME on the MVS program only.

Unused sounds, pictures and maps are the same as in the MVS version, at the same addresses: [sound.md](../../docs/sound.md) and
[unused_data.md](../../docs/unused_data.md). The three tunes of the opening story are played normally by this program.

# Menus, scenes and codes of the AES program

Genuine features: a player reaches them. The hidden ones are in [debug_switches.md](debug_switches.md).

Same menus as [in the MVS program](../../docs/menus.md). One scene more is played:

- **Opening story** (`$02005C`, called at `$00C0AE`): after Start and HOW TO PLAY, in Japanese or English by the country code. Seen in MAME (C).
  The MVS program holds the same scene and never calls it: it is [hidden there](../../docs/debug_switches.md).

Codes that a player can enter: none found. This program has the same tests of the pads as the MVS one ([codes.md](../../docs/codes.md)): their code is
identical apart from the addresses, and `make -C aes hidden` gives no candidate that the MVS program does not have.

# Tunes of the sound ROM

Written by `tools/music_text.py` (`make music`) from the M1 ROM. The driver keeps its music as text, one string of letters per channel;
no note is copied here. The sizes are in bytes. `$02` is the jingle of the NEO-GEO logo, asked for by the system ROM.

| Code | Address | Channels used | FM | ADPCM-A | ADPCM-B |
|---|---|---|---:|---:|---:|
| `$02` | `$0524` | FM 4 | 318 | 0 | 0 |
| `$04` | `$0678` | FM 4, A 3, B | 130 | 82 | 29 |
| `$05` | `$0774` | FM 4, A 4, B | 1654 | 552 | 208 |
| `$06` | `$10ED` | FM 4, A 1 | 111 | 10 | 0 |
| `$07` | `$1171` | FM 4 | 109 | 0 | 0 |
| `$08` | `$11E9` | FM 4, A 4, B | 971 | 636 | 226 |
| `$0F` | `$192E` | FM 1 | 1 | 0 | 0 |
| `$10` | `$1939` | FM 4, A 4, B | 1238 | 258 | 109 |
| `$11` | `$1F89` | FM 3, A 4, B | 168 | 173 | 59 |
| `$12` | `$2124` | FM 4, A 4, B | 1191 | 642 | 95 |
| `$13` | `$28B7` | FM 4, A 5, B | 933 | 578 | 263 |
| `$14` | `$2FE2` | FM 1, A 5, B | 14 | 92 | 12 |
| `$15` | `$3063` | FM 4, A 3 | 280 | 126 | 0 |
| `$16` | `$3202` | FM 4, A 4 | 558 | 464 | 0 |
| `$18` | `$360D` | FM 4, A 4, B | 2122 | 1096 | 368 |
| `$19` | `$441A` | FM 4, A 4, B | 800 | 354 | 283 |
| `$1A` | `$49C2` | FM 3, B | 82 | 0 | 22 |
| `$1B` | `$4A35` | FM 4, A 3, B | 464 | 24 | 59 |
| `$1C` | `$4C63` | FM 4, A 4, B | 1533 | 608 | 272 |

Codes with an empty tune (they silence the music): `$09`, `$0A`, `$0B`, `$0C`, `$0D`, `$0E`, `$17`, `$1D`, `$1E`, `$1F`.

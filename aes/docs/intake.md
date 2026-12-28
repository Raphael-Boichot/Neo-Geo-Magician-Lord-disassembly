# Intake of Magician Lord

Written by `tools/intake.py`. SHA-1 of every input: `roms.sha1` (`make roms-check`). The dumps match the list of MAME (W).

## Cartridge (MAME `maglordh`)

| ROM | Size | SHA-1 |
|---|---|---|
| `005-p1.p1` | 512 KB | `43f234b0f89b72b4c6050c40d9daa5c4e96b94ce` |
| `005-s1.s1` | 128 KB | `db0dba0a7dced6c9ca929c5abda491b05d84199c` |
| `005-m1.m1` | 256 KB | `4f3e500093d61585048767dbd9fa09b3911a05d6` |
| `005-v11.v11` | 512 KB | `a8ff4270e7705e263d25ff0b301f503bccea7e59` |
| `005-v21.v21` | 512 KB | `2c16985102e3585e08622d8c54ac5c60425b9ff8` |
| `005-v22.v22` | 512 KB | `61b66a9decbbd1f500a8c186615e7fd077c6861e` |
| `005-c1.c1` | 512 KB | `3c32a0edbbddb694495b510c13979c44b83de8bc` |
| `005-c2.c2` | 512 KB | `cec97e1ff7f91158040c629ba75742db82c4ae5e` |
| `005-c3.c3` | 512 KB | `478bfafca21f5a1338808251a06ab405e6a9e65f` |
| `005-c4.c4` | 512 KB | `4c05f3dc25777a87578ce09a6cefb3a4cebf3266` |
| `005-c5.c5` | 512 KB | `7fa47f4a765948813ebf366168275dcc3c42e951` |
| `005-c6.c6` | 512 KB | `e6ad2843947d35d8e913d2666f87946c1ba7944f` |

- Header: NGH `$0005`, backup RAM at `$100000`, soft DIPs Japan `$007096`, USA `$007096`, Europe `$007096`.
- Entries: USER $007000, PLAYER_START $007078, DEMO_END $007084, COIN_SOUND $007086.
- The program is used up to `$07FE41`, then filled with `$FF`.
- Sound driver: Operation System Program for Music & Effective Sound Ver. 1.2 (c) Copyright ALPHA DENSHI Co., Ltd. 1990 / February / 18 by M.Chiba <^_^>.

## To check

- the sound driver is not "Ver 3.0 by MAKOTO": since kit version 8 the tools read it, from the root folder (same ROM in both versions)

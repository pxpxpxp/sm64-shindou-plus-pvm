# Super Mario 64: Shindou Plus v3.3 · PVM 240p HUD Toggle

A standalone BPS patch for the clean **Super Mario 64 (USA)** big-endian 8 MiB ROM, targeting 8 MiB RDRAM (Expansion Pak) and 4:3 CRT display. No ROM is included. The 240p PVM version and 480i H480 E06 are distinct branches. See [the changelog versus stock](CHANGES.md).

## Install

Apply [the BPS](patches/SM64_Shindou_Plus_v3_3_PVM_240p_HUD_Toggle.bps) directly to your own clean US ROM. Do not patch an existing Shindou Plus or HUDless build. Keep the original and back up saves.

| File | Checksum |
| --- | --- |
| Clean US ROM SHA-1 | `9bef1128717f958171a4afac3ed78ee2bb4e86ce` |
| BPS SHA-256 | `56d3a0cbb77b5ff721fc9ea7323d4d5dabaf7421993f899f3ffc1eae9d0f27f0` |
| Patched ROM SHA-256 | `8b913c23c7efe9e7fb4d2461ef60c6a232ca58b83e97a18652bf5f9ea888fe3d` |

## Optional H480 E06 branch: 640 × 480i

[Download H480 E06 HQ HUD Toggle](patches/SM64_H480_E06_LRZ_HQ_480i_HUD_Toggle.bps). Apply this instead of the 240p BPS to the same clean USA ROM. This is **480i, not 480p**. It retains native rumble, opening skip, L+R+Z save/return, and the independent HUD overlay. It does not include the v3.3 badge or its custom performance and rumble profiles. Experimental; no physical hardware validation claimed.

- BPS SHA-256: `22b5776deef37d4f8369441f8b899d0def1bc3d40d1eb79fbcc234186bab003e`
- Patched ROM SHA-256: `e22422258dbc2eff5d02f48c32701990394e0aeae98544fe363f67c62ef1dad8`

## Controls (v3.3 PVM)

- The gameplay HUD starts hidden. Hold **Z** and tap **D-pad Left** to show or hide it.
- With the HUD hidden, taking damage shows only the power meter for about three seconds. Further damage restarts the timer.
- While paused, hold **L + R** and tap **D-pad Right** to cycle Authentic, Enhanced, and Strong rumble.
- The base PVM build retains the Shortcut Fix Test1 repair for paused **L + R + Z** save and return.

## Validation and source

The exact standalone BPS reproduces the target SHA-256. Previous Mupen64Plus validation exercised hide/show/hide, meter appearance after damage, and the rumble selector. Physical MiSTer/PVM timing and rumble strength are not verified by the emulator.

`source/` contains the recovered HUD overlay, loader and BPS tooling, not full original game source. The build driver expects a verified v3.3 Shortcut Fix Test1 parent and external GNU MIPS binutils at its configured toolchain path. It is not a clean-ROM rebuild of the original v3.3 game tree.

[Shindou Plus upstream](https://github.com/pxpxpxp/sm64-shindou-plus). Unofficial fan project; Super Mario 64 © Nintendo.

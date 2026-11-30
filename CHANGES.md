# What changes from clean Super Mario 64 (USA)

This is the feature-level changelog for the standalone 640×240 PVM HUD Toggle BPS, compared with the clean US big-endian ROM (SHA-1 `9bef1128717f958171a4afac3ed78ee2bb4e86ce`). The H480 E06 variant is a separate patch and does not inherit the complete v3.3 feature set.

| Area | Shindou Plus v3.3 PVM HUD Toggle | Evidence |
| --- | --- | --- |
| Video | H2X gives 640 horizontal samples with 240-line progressive output (stock: 320×240p), at the same 4:3 display aspect. Targets Expansion Pak / 8 MiB. | Emulator VI register trace and exact target |
| Title | Sharp, point-sampled Rumble Pak badge on the Mario-face front screen. A 120-star title indicator is inherited. | Badge captured; indicator recovered from v3.3 history |
| Rumble | Shindou-style Rumble Pak support and NSME03 MiSTer auto-rumble identifier. Authentic, Enhanced and Strong profiles; while paused, hold L+R and tap D-pad Right. | Selector captured and identifier documented; physical vibration not measured |
| Options | Original or Smooth Camera; modern-controller dead-zone adjustments; Original, Balanced or Maximum performance modes; optional frame meter. | Profiles, camera and meter captured; dead-zone behavior documented, not separately measured in the reel |
| Flow | Opening sequence and Princess dialogue skips. | Intro captured; Princess skip documented in recovered build history |
| Gameplay | Selected Shindou gameplay fixes; backward long jumps intentionally retained. | Recovered v3.3 history; no claim of complete individual fix list or BLJ re-test |
| Save & return | Paused L+R+Z saves and returns to the front screen. The project repair clears the stale pause state that could leave the game on a black screen. | Shortcut captured; EEPROM persistence verified separately in parent test |
| HUD | Hidden by default. Hold Z and tap D-pad Left to toggle once per press. When hidden, only the power meter returns on damage, for 180 NTSC video intervals (about three seconds) after the most recent damage. | Overlay source; hide/show/hide and power-on-damage captured. Reel does not independently time an isolated hit |
| Base preservation | The v3.3 PVM patch is not a merge of E06 or a complete game-source rebuild. | Exact patch hash and archived parent checks |

The original v3.3 source tree is incomplete. This lists every feature confirmed in the recovered build notes or patch evidence, not invented names for undocumented low-level Shindou routines. No full-game playthrough or physical PVM/MiSTer validation is claimed. See [Capture evidence](SHOWCASE_EVIDENCE.md).

## Alternate H480 E06 HQ patch

The alternate branch changes the stock picture to a native 640×480 interlaced raster on an 8 MiB setup. It retains E06's native rumble and opening skip, adds the recovered L+R+Z return and HUD visibility toggle with damage-only power meter, and does not carry the complete PVM v3.3 feature list. In particular, the v3.3 title badge and custom performance and rumble profiles are not included. The same clean USA ROM is the BPS input. Do not stack patches.

### H480 E06 renderer and fixes, compared with stock

- **Renderer and UI:** 640×480 color and depth buffers, larger Mario-head and credits viewports, and scaling of UI texture rectangles, scissor and fill from the original 320×240 coordinate space. NTSC interlace uses alternating field origins.
- **Memory and compilation:** Separates depth storage from thread/audio buffers. Selected math, collision and render modules are built with the IDO optimizer set to `-O2`.
- **Controller and rumble:** Native US rumble, NSME03 loader marker, motor-detection locking and cancellation, cached/retried commands, absent-controller handling, and a zero-interval guard.
- **Collision safety:** Guards collision pool bounds and rejects null or out-of-range moving-object collision input.
- **Play flow:** Skips the opening and adds paused L+R+Z save-and-return. The HUD output starts hidden; Z + D-pad Left toggles it, with the timed damage-only meter from the overlay.

These details come from the recovered E06 history and source; the fresh 480i run verified output, HUD changes and pause, not every underlying fix. E06 does not include the v3.3 Smooth Camera, Princess dialogue skip or 120-star title indicator.

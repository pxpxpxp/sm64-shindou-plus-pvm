# Exact-ROM showcase verification

* Original clean USA 8,388,608-byte big-endian ROM SHA-1: `9bef1128717f958171a4afac3ed78ee2bb4e86ce`; SHA-256 `17ce077343c6133f8c9f2d6d6d9a4ab62c8cd2aa57c40aea1f490b4c8bb21d91`.
* Patch: `SM64_Shindou_Plus_v3_3_PVM_240p_HUD_Toggle.bps`, SHA-256 `56d3a0cbb77b5ff721fc9ea7323d4d5dabaf7421993f899f3ffc1eae9d0f27f0`.
* Exact candidate SHA-256 `8b913c23c7efe9e7fb4d2461ef60c6a232ca58b83e97a18652bf5f9ea888fe3d`. BPS source/target/patch CRCs and N64 CIC6102 verification passed. Archived HUD source compiled with MIPS binutils against proven Shortcut Fix target `bd03a84dbd9371ed0f5dab1d9af27415cbffeac53d882bb55daf2561e34330fb` and emitted a byte-identical BPS.

Software capture: Mupen64Plus 2.6, cxd4 RSP, angrylion-rdp-plus software VI/RDP; ROMs never included. New, disposable save directories. Stock Video Interface (VI) framebuffer width 320 (X scale 0x200); exact patch 640 (X scale 0x400); both status 0x13016 (progressive) and Y scale 0x400 in gameplay. Angrylion raster output is sampled at 640 × 240 and presented as normal 4:3. We used no emulator cheat or memory write to show these actions; read-only instrumentation confirmed health decreased while swimming underwater.

Exact target preview shows the sharp title badge, opening skip, initial hidden HUD then show/hide, underwater power-only meter, pause profile switching, meter setting and repaired L+R+Z return. Timing code uses 180 VI counts and resets on further damage. The underwater clip does not independently measure expiration after an isolated hit. 120-star display, other Shindou fixes, dead-zone options and retained backward long jumps are documented inherited features, not reproduced in every case in this short video. Physical rumble, PVM timing and performance are not measured. MP4 is silent and uses actual game frames with text overlays.

## Static Castle Grounds comparison

stock frame 4200 raw PPM SHA-256 `cf8fb0fc32307cc70a060f3ac123e272dc77d7ae08c097e376abfc2048a8703e`; patch frame 1140 raw PPM SHA-256 `8eca9f372dd9cdda547bd36eac9cf32a9b67bd9773f196aa8640570f24b57a4d`. Stock VI width register is 0x140 (320); its X scale is 0x200. The exact patch is 0x280 (640), X scale 0x400. Both report VI status 0x13016 (interlace bit clear) and Y scale 0x400. Angrylion emits the captured raster at 640×240 for both; the page images double each row (640×480) for 4:3 web presentation without removing horizontal samples. Castle Grounds screenshots use nearby but different camera poses. The star in the hero is an illustration, not game footage.

### Alternate H480 E06 HQ still

Frame 1200, Castle Grounds, exact H480 E06 HQ HUD Toggle target SHA-256 `e22422258dbc2eff5d02f48c32701990394e0aeae98544fe363f67c62ef1dad8`. Mupen64Plus/Angrylion output was 640×480, VI status `0x13046` (serrate/interlace bit set) and VSync `0x20c`. The width register `0x500` is the two-line interlaced stride, not a 1280-pixel active raster. Raw PPM SHA-256 `193f5c03bd028aaddce436d9c19e1b1e225792b99b7134ae2b461ddc717c04ca`. This is a separate 480i capture, not an enlarged 240p image.

On the separate 480i target, real controller inputs toggled hidden → shown → hidden in Castle Grounds frames 1200, 1220 and 1400; pause was visible at frame 1600. The BPS was independently reproduced byte-for-byte by reassembling the archived HUD source against its verified E06 LRZ Rumble parent. This run did not test physical rumble or isolated damage expiry.

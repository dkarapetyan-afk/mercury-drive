# Mercury Drive

[![CI](https://github.com/dkarapetyan-afk/mercury-drive/actions/workflows/ci.yml/badge.svg)](https://github.com/dkarapetyan-afk/mercury-drive/actions/workflows/ci.yml)

Mercury Drive is a multi-system **Sega Genesis / Mega Drive**, **Sega CD / Mega-CD**, **Sega 32X**, and **Sega Saturn** emulator written in Mercury. One Mercury codebase ([src/mercury_drive.m](src/mercury_drive.m)) compiles to both a freestanding native shared library (`native/libmercurydrive.so`) and a freestanding WebAssembly module (`web/drive.wasm`) with identical cycle, video, and audio output. Ten original games showcase Genesis cartridges, bootable Sega CD ISO9660 disc images, Dual Hitachi SH-2 32X ROMs, and Dual SH-2 + VDP1/VDP2 + 68EC000/SCSP Sega Saturn disc images.

## Play in a browser

Open **web/mercury-drive.html**, choose any of the ten bundled titles across Genesis, Sega CD, 32X, or Saturn, and click **Play**. The single offline HTML file embeds the WebAssembly emulator core, all ten binaries/disc images, cartridge posters, and the Canvas and Web Audio frontend. Audio starts after a button press. **Open ROM / ISO / 32X** accepts local `.bin`/`.md`/`.gen`, `.iso`, and `.32x` images up to 4 MiB, and **Download ROM** saves the exact bytes of the selected title.

| Game | System | Objective | Controls |
|---|---|---|---|
| **Apex Circuit** | Genesis | Complete 12 clean passes before three collisions on a per-scanline-curved bridge. | Left/right steer. X or Up accelerates. Down brakes. |
| **Ember Relay** | Genesis | Destroy 12 sentries and drones across moving rail platforms with directional/spread fire. | Left/right move. Z or Up jumps. Hold X to fire, C for spread. |
| **Prism Vault** | Genesis | Break all 48 blocks with three balls; paddle impact offsets control return angle. | Left/right move. X or Z serves. |
| **Solaris Trench** | Sega CD | Thread camera-banked geometric trench panels beneath an orbital sun and destroy 12 interceptors; showcases ISO9660 boot, ASIC Stamp/Trace affine scaling, and Ricoh RF5C164 8-channel stereo PCM. | Arrow keys fly. Hold X/Z or C to fire. |
| **Chrono Rift** | Sega CD | Pilot around an affine Mode-7 geometric portal matrix rendered by the Sega CD ASIC rotation engine and defeat 12 chrono drones. | Arrow keys pilot. Hold X/Z or C to fire. |
| **Virtua Spire** | Sega 32X | Dual SH-2 3D canyon flight using 256-color Packed Pixel mode, Overwrite Image layer, 3D shaded gates & monoliths, SH-2 Hardware Divider perspective, and stereo PWM audio. | Arrow keys bank. Z boosts. X or C fires lasers. |
| **Helios 32K** | Sega 32X | Starfighter battle rendered in 32,768-color Direct Color BGR555 (1,879 simultaneous RGB colors observed) with Hardware Auto-Fill, animated chromosphere Line Table wave (`Y=188..223`), ringed planet, and Bit-15 Priority Mixing over Genesis stars; destroy 12 solar dreadnoughts. | Arrow keys maneuver. Hold X/Z/C for photon beam. |
| **Radiant Wing** | Sega Saturn | Arena shooter using Dual SH-2, SMPC `SSHON`/`SNDON`/`INTBACK`, CD-Block ISO9660 DMA, VDP2 `RBG0` full-screen affine rotation & zoom + `NBG0` HUD + `NBG1` backdrop, VDP1 Gouraud shading / Mesh shield / 50% Half-Transparency / 16bpp quads, and 68EC000 SCSP stereo PCM; destroy 12 crystal dreadnoughts. | Arrow keys fly. Hold X/Z/C for laser. |
| **Panzer Orbit** | Sega Saturn | 3D rail shooter using VDP2 `BKTA` gradient, `NBG1` mountains, `RBG0` per-scanline `KAst` 3D perspective floor, SCU DMA Ch0 -> VDP1 3D distorted arches/cruisers + checkerboard Mesh ground shadow + Half-Transparent Plasma Lance, SH-2 Hardware Divider projection, and SCSP PCM; defeat 12 imperial cruisers. | Arrow keys bank. Hold X/Z/C for plasma lance. |
| **Knockout Circuit** | Sega Saturn | *Super Punch-Out!!*-style championship boxing featuring VDP2 `CCCTL` (`$25F80100`) 50% Half-Transparent rear-view player boxer & gloves blended over VDP1 articulated 16bpp champions and the `RBG0` (`KAst`) perspective ring mat, `NBG1` stadium crowd/ropes, `NBG0` stamina/KO/Super HUD, and 68EC000 SCSP PCM; dodge tells and counter three champions for 12 knockdowns. | ←/→ sidestep. ↓/↑ duck / high guard. Z body blow, X head hook, C Super Uppercut. |

Enter sends **Start** (replaying a finished run), P pauses/resumes, **Reset** restarts the active title, and three green HUD pips track remaining lives. Touch buttons and standard gamepads work out of the box.

The 30-second capture in **media/mercury-drive-gameplay.mp4** shows three seconds of gameplay and stereo audio from each of the ten titles.

## Implementation

| Component | Implementation |
|---|---|
| Core bus & auto-detection | Auto-detects hardware mode at load: Genesis cartridges (`0`), `SEGADISCSYSTEM` / `SEGA MEGA-CD` disc images (`1`), `SEGA 32X` / `MARS` headers (`2`), and `SEGA SEGASATURN` disc images (`3`). Parameterized Dual 68000 (Main/Sub/Sound CPU) and Z80 interpreters share scalar memory primitives compiled without `libc`. |
| Genesis VDP & sound | NTSC 224-line VDP (256/320 px widths, Plane A/B, Window, linked sprite table, whole/row/per-line H-scroll, V-scroll, DMA) paired with 3-tone + noise SN76489 PSG and 6-channel 4-operator YM2612 FM + DAC mixed into 800 stereo samples per frame at 48 kHz. |
| Sega CD / Mega-CD | Dual 68000 execution across 512 KB PRG-RAM banking, 2M / 1M Word-RAM flipping, Gate Array Comm Command/Status mailboxes, ISO9660 Sector 18 PVD/file boot & CDC DMA, ASIC Stamp/Trace affine rotation & scaling engine (`$FF8058..$FF8066`), and Ricoh RF5C164 8-channel 8-bit sign-magnitude stereo PCM (`$FF0001..$FF3FFF`). |
| Sega 32X | Dual Hitachi SH-2 RISC interpreters (Master + Slave, `SDRAM $06000000`, `VBR` IRQs, lock-step Comm Ports), 32/64-bit Hardware Divider (`$FFFFFF00`), SuperVDP compositor across Mode 1 Packed Pixel (with Overwrite Image `$24020000`), Mode 2 Direct Color RGB555, and Mode 3 RLE, Hardware Auto-Fill, per-line Table offsets, Bit-15 Priority Mixing, and stereo PWM audio (`$20004030..$20004038`). |
| Sega Saturn | Isolated `HwMode=3` subsystem: `IP.BIN` & ISO9660 `CD001` Sector 18 boot into Work RAM High (`$06004000`), Dual SH-2 Master + Slave with on-chip FRT/DMAC/Divider, dedicated MC68EC000 sound CPU, SMPC (`MSHON`/`SSHON`/`SSHOFF`/`SNDON`/`SNDOFF`/`INTBACK`), CD-Block ISO9660 Lookup & DMA (`$25890000`), SCU 3-channel DMA & VBlank/HBlank IRQs (`$25FE0000`), VDP1 16-word command rasterizer (Normal/Scaled/Distorted Quads, Polygons, Polylines, Lines, Gouraud BGR555 ramps, Mesh, 50% Half-Transparency, Shadow), VDP2 multi-plane compositor (`BKTA`, `NBG1`, `RBG0` affine & per-scanline `KAst` 3D projection, `CCCTL` sprite half-transparency over VDP2, VDP1 FB, `NBG0` HUD), and SCSP 32-slot 16-bit/8-bit PCM synthesizer (`$25A00000`, `$25B00000`) at 48 kHz. |
| Host & WebAssembly | The Mercury compiler emits high-level C (`src/generated/mercury_drive.c`) over `scalar_runtime.h`. `src/appliance.c` exports the flat scalar arena so native GCC/Clang and freestanding Zig `wasm32` produce bit-identical frames and PCM streams. |
| Homebrew Showcase | Original Motorola 68000, Z80, and Hitachi SH-2 assembly sources in `games/` paired with deterministic tile/palette/stamp/texture/PCM generators in `games/art.py`. |

Compatibility is verified on the ten included showcase titles plus dedicated hardware calibration ROMs/ISOs and four Nameless Algorithm Genesis graphics tests. Commercial Genesis, Sega CD, 32X, and Saturn retail libraries are out of scope and have not been tested; unimplemented instructions halt cleanly with CPU tag, opcode, and program counter diagnostics.

## Source and builds

- **src/mercury_drive.m**: Full Genesis, Sega CD, Sega 32X, and Sega Saturn emulator written in Mercury.
- **src/generated/mercury_drive.c** & **src/appliance.c**: Compiler-generated C procedures and freestanding host memory interface (`0x230000` scalar cells).
- **games/**: `kernel.s`, `apex.s`, `relay.s`, `prism.s` (Genesis); `cd_sub.s`, `cd_main.s`, `solaris.s`, `chrono.s` (Sega CD); `x32_68k.s`, `spire_sh2.s`, `helios_sh2.s` (Sega 32X); `sat_snd68k.s`, `radiant_sh2.s`, `panzer_sh2.s`, `knockout_sh2.s` (Sega Saturn); and `art.py`.
- **roms/**: `apex.bin`, `relay.bin`, `prism.bin`, `solaris.iso`, `chrono.iso`, `spire.32x`, `helios.32x`, `radiant.iso`, `panzer.iso`, and `knockout.iso`.
- **web/mercury-drive.html**: Offline single-file WebAssembly player (`web/index.template.html` + `web/drive.wasm`).
- **tools/**: `build_roms.py`, `build_core.py`, `pack_web.py`, `play.py` (SDL2 desktop runner), `machine.py`, and `capture_demo.py`.

Tested with Mercury 22.01.8 (`hlc.gc`), GNU `m68k-linux-gnu-` binutils, GNU `sh4-linux-gnu-` binutils (for big-endian SH-2 `-m2 -big`), Zig 0.14.1, GCC/Clang, Python 3.12, NumPy, and Pillow. Rebuild everything from source with:

```sh
python3 -m pip install numpy pillow
python3 tools/build_roms.py
python3 tools/build_core.py --refresh --native --wasm
python3 tools/pack_web.py
```

Place `mmc`, `zig`, a C compiler, `m68k-linux-gnu-*`, and `sh4-linux-gnu-*` on `PATH` (or override via `M68K_PREFIX`, `SH_PREFIX`, `ZIG`, `CC`, `MERCURY_STDLIB_DIR`). Omit `--refresh` to compile the checked-in generated C without installing Mercury. Run any title natively on desktop with `python3 tools/play.py roms/spire.32x`.

## Verification

| Check | Measured result |
|---|---|
| Genesis Plus GX pixel & state parity | 240 frames per cartridge (`apex`, `relay`, `prism`): all **51,609,600** Genesis 3-bit RGB pixels and all RAM state snapshots matched with **0** mismatches (**tests/results.json**). |
| Genesis PSG & YM2612 audio calibration | Mercury measured **440.387 Hz** (PSG) and **440.098 / 523.418 Hz** (L/R FM) vs Genesis Plus GX **440.386 Hz** and **440.138 / 523.449 Hz**. |
| Sega CD hardware (`verify_expansions.py`) | `solaris.iso` and `chrono.iso` boot via ISO9660 `CD001` PVD in Mode `1`, mutate Word-RAM with ASIC rotation/scaling across 90/90 unique frames, and synthesize RF5C164 PCM. An isolated RF5C164 + ASIC probe measured **439.601 Hz** (left) / **522.805 Hz** (right), `896.74` stereo difference RMS, and active 45° rotated Stamp output (**tests/expansion-results.json**). |
| Sega 32X hardware (`verify_expansions.py`) | `spire.32x` verified Packed Pixel Mode `1`, Overwrite Image, framebuffer flipping, and SH-2 divider (`44` peak colors, `59` unique frames in 150 steps). `helios.32x` verified Direct Color Mode `2`, Auto-Fill, animated Line Table distortion, Bit-15 Priority Mixing over Genesis stars, and **1,879** simultaneous RGB colors. An isolated 32X probe verified RLE Mode `3` split rendering, 32/64-bit Hardware Divider (`-176 rem 2`, `(1<<32)//100000 = 42949`), and stereo PWM FFT **440.011 Hz** (left) / **523.257 Hz** (right). |
| Sega Saturn hardware (`verify_expansions.py`) | `radiant.iso`, `panzer.iso`, and `knockout.iso` boot via ISO9660 `CD001` PVD in Mode `3`, enable SMPC `SSHON`/`SNDON`, flip VDP1 framebuffers (`421`, `154`, and `109` peak colors in 150 frames; `150/150` unique frames; VDP2 `CCCTL` sprite half-transparency verified on `knockout`), and synthesize SCSP stereo PCM. An isolated Saturn probe verified Slave SH-2 handshake (`SLV1`), VDP1 50% Half-Transparency alpha blending, and SCSP 16-bit PCM FFT **440.088 Hz** (left) / **523.191 Hz** (right) with `2,460.6` stereo difference RMS. |
| Native, WASM & stock `hlc.gc` parity | 180 full RGBA video frames and 48 kHz PCM buffers matched byte-for-byte across the freestanding native build, `web/drive.wasm`, and the unmodified stock Mercury `hlc.gc` runtime for **all 10 games** (**tests/stock-runtime-results.json**). |
| Controller-only full playthroughs | Automated controller inputs cleared (`score=12`, or `48` for `prism`) and lost (`0` lives) all 10 games, then pressed Start to restore 3 lives and 0 score (**tests/playthrough-results.json**). |
| Offline Chromium WebAssembly check | Exercises all 10 cartridges/discs, `.bin`/`.iso`/`.32x` uploads & downloads, Canvas rendering, Web Audio stereo buffers, keyboard movement, and multi-touch controls with zero network requests (**tests/browser.py**, verified in GitHub Actions CI). |

Reproduce locally:

```sh
python3 tests/verify.py --reference /path/to/genesis_plus_gx_libretro.so
python3 tests/verify_expansions.py
python3 tests/stock_runtime.py --stdlib /usr/lib/mercury
python3 tests/playthrough.py --reference /path/to/genesis_plus_gx_libretro.so
python3 tests/browser.py --chromium /path/to/chromium
python3 tools/capture_demo.py media/mercury-drive-gameplay.mp4
```

On every push and pull request, [.github/workflows/ci.yml](.github/workflows/ci.yml) rebuilds all 10 games, the Mercury C output, GCC/Clang/Zig native & WebAssembly builds, and the offline HTML bundle from scratch and runs all verification suites including Chromium.

## Hardware and reference material

- [Sega Genesis Software Manual](https://nemesis.hacking-cult.org/MegaDrive/Documentation/GenesisSoftwareManual.pdf)
- [Plutiedev VDP / sprite / PSG / YM2612 reference](https://www.plutiedev.com/vdp-registers)
- [Sega CD & 32X technical documentation (Plutiedev / Sonic Retro)](https://www.plutiedev.com/)
- [Mercury language and compiler backends](https://mercurylang.org/about/backends.html)
- [Genesis Plus GX](https://github.com/ekeeke/Genesis-Plus-GX)

## License

Released under the [MIT License](LICENSE).

# Mercury Drive

[![CI](https://github.com/dkarapetyan-afk/mercury-drive/actions/workflows/ci.yml/badge.svg)](https://github.com/dkarapetyan-afk/mercury-drive/actions/workflows/ci.yml)

Mercury Drive is a Sega Genesis / Mega Drive emulator written in Mercury. The three included games are original cartridge programs. Their Motorola 68000 code updates the Genesis video and sound chips, and their Z80 code runs from sound RAM. The same ROM files are playable in Genesis Plus GX.

## Play in a browser

Open **web/mercury-drive.html**, choose a cartridge, and click **Play**. The single HTML file contains the WebAssembly module, three ROMs, cartridge thumbnails, and the Canvas and Web Audio frontend. It works from a local file with networking disabled. Audio starts after a button press. **Open ROM** accepts raw external cartridges up to 4 MiB. **Download ROM** saves the exact bytes of the selected cartridge.

| Game | Objective | Controls |
|---|---|---|
| **Apex Circuit** | Complete 12 clean passes before three collisions. The bridge curves independently on each scanline. Roadside chevrons and rival cars follow the same perspective projection. Driving on the shoulder reduces speed. | Left/right steer. X or Up accelerates. Down brakes. |
| **Ember Relay** | Destroy 12 sentries and drones on an elevated rail line. Jump over incoming fire or onto the moving platforms. A spread shot fires a horizontal and an ascending projectile when two slots are available. | Left/right move. Z or Up jumps. Hold X for automatic fire. Hold C for spread fire. |
| **Prism Vault** | Break all 48 blocks with three balls. Contact near the edge of the paddle produces a steeper horizontal return. | Left/right move. X or Z serves. The cartridge also serves automatically after a short delay. |

Enter sends **Start**, which replays a finished game. P pauses or resumes. The page includes touch controls and standard gamepad input. On a standard gamepad the D-pad moves, the bottom face button maps to Genesis B, the left face button to A, the right face button to C, and the menu button to Start. Gamepad exposure depends on the browser. **Reset** restarts the selected ROM at any time. The three green pips in the cartridge HUD show the remaining lives.

The 24-second capture in **media/mercury-drive-gameplay.mp4** shows eight seconds from each cartridge with its own synthesized audio.

## Implementation

| Component | Implementation |
|---|---|
| CPU and bus | The Mercury module fetches instructions from the cartridge reset vector, decodes 68000 addressing modes, updates registers and flags, and dispatches accesses to ROM, work RAM, controllers, video and sound. The Z80 interpreter has separate registers, little-endian memory accesses, sound RAM, and a banked bus window. |
| Video | NTSC, 224 visible lines, 256- or 320-pixel active width. Each line is rendered from pattern data, CRAM, the A and B plane maps, the window, the linked sprite table, priorities and flips. The implementation supports whole-screen, tile-row and per-line horizontal scrolling, whole-plane vertical scrolling, sprite-count and sprite-pixel budgets, and 68000-to-VDP DMA. |
| Sound | Three PSG tone counters, noise shift register, volume control, six four-operator FM channels, eight FM routings, key events, stereo routing and the PCM DAC. The core produces 800 stereo frames per 60 Hz video frame at 48 kHz. The games configure the FM instruments from the 68000. A cartridge-resident Z80 routine consumes a mailbox and programs an additional PSG voice. |
| Host interfaces | Foreign primitives provide scalar storage access, cartridge bytes, and a sine table. The Mercury compiler emits high-level C. The native shared object and WebAssembly module are built from the same generated procedures. The browser copies the core's RGBA pixels to Canvas and schedules its signed stereo samples with Web Audio. |
| Cartridges | GNU 68000 assembly, an annotated Z80 driver, and deterministic Python generation of 4-bit tiles, sprite patterns, color palettes, scrolling tables and note data. All game art and music were created for these cartridges. |

Compatibility is measured on the three included cartridges. Instruction timing and FM envelopes are approximate. Some 68000 instructions, Z80 prefixed instructions, VDP DMA fill/copy, mid-scanline effects, interlace, shadow/highlight, per-column vertical scrolling, and YM timer/LFO functions are incomplete or absent. PAL timing, cartridge coprocessors, bank-switching mappers, Sega CD and 32X are outside this release. An unsupported decoded instruction can stop a cartridge with a CPU and program-counter diagnostic. Commercial-library compatibility and physical console operation have not been established.

## Source and builds

- **src/mercury_drive.m** contains the emulation logic. **src/generated/mercury_drive.c** is the Mercury compiler output with the scalar runtime interface. **src/appliance.c** contains the host memory and buffer interface.
- **games/kernel.s** contains cartridge startup, input, sprite output, the audio driver and the Z80 program. **games/apex.s**, **games/relay.s** and **games/prism.s** contain the three games. **games/art.py** generates all the cartridge graphics.
- **roms/** contains the three ready-to-load binaries. **web/drive.wasm** is the standalone WebAssembly module. **web/index.template.html** is the human-readable frontend source.
- **native/libmercurydrive.so** is a prebuilt Linux x86-64 library. The desktop launcher uses SDL2, Python 3 and NumPy. Run `python3 tools/play.py roms/relay.bin` from the project directory. Escape exits.

The build was tested with Mercury 22.01.8, GNU m68k binutils 2.44, Zig 0.14.1, Python 3, NumPy and Pillow. The delivered browser appliance requires none of the build dependencies. From the project directory, rebuild with the following commands.

```sh
python3 -m pip install numpy pillow
python3 tools/build_roms.py
python3 tools/build_core.py --refresh --native --wasm
python3 tools/pack_web.py
```

Place `mmc`, `zig`, a native C compiler and the GNU `m68k-linux-gnu-` tools on PATH. Set `M68K_PREFIX`, `ZIG`, `CC` or `MERCURY_STDLIB_DIR` for a non-default installation. Omit `--refresh` to build the checked-in Mercury compiler output without installing Mercury. The freestanding runtime implements the six integer operations and scalar types used in the generated module. The compiler-generated procedures handle the machine logic on both targets.

## Verification

The independent comparison uses an external Genesis Plus GX libretro core. Its binary hash and all recorded results are in **tests/**. The external core and third-party test ROMs are obtained separately.

| Test | Recorded result |
|---|---|
| Three cartridges against Genesis Plus GX | 240 consecutive gameplay frames per cartridge after startup. All 51,609,600 pixel comparisons matched after conversion to Genesis 3-bit-per-channel RGB. The selected game-state words matched on every frame. |
| Audio | Independent test cartridges isolated a PSG tone and separate left/right FM notes. The Mercury measurements were 440.387 Hz for PSG, 440.098 Hz for left FM and 523.418 Hz for right FM. The reference measurements were 440.386, 440.138, and 523.449 Hz. Gameplay samples were also checked for nonzero output and stereo separation. These tests measure pitch and routing. |
| Native, WebAssembly and stock Mercury runtime | 180 frames per cartridge. The full RGBA buffers and stereo PCM buffers matched byte for byte across the three builds. |
| Full playthroughs | Controller-only scripts cleared and lost all three games, then pressed Start and verified that both emulators restored three lives and zero score. |
| Browser | Chromium opened the standalone `file:` URL offline. Canvas animation, actual Web Audio stereo buffers, keyboard movement, two simultaneous touch buttons, pause, reset, local ROM loading, and downloads were checked. No network requests were observed. |
| External homebrew | Four unmodified Nameless Algorithm graphics ROMs ran for 300 frames. All 3,920 yellow text pixels in the Hello demo matched the reference. Full frames differed on raster palette timing and animation phase. See **tests/external-results.json**. |

To reproduce the principal checks, supply a local path to a Genesis Plus GX libretro shared object. Node.js is used for the native/WASM hash comparison. Browser testing also requires Playwright and a Chromium executable. The stock-runtime test requires the Mercury development libraries and the generated build directory from `--refresh`.

```sh
python3 tests/verify.py --reference /path/to/genesis_plus_gx_libretro.so
python3 tests/playthrough.py --reference /path/to/genesis_plus_gx_libretro.so
python3 tests/stock_runtime.py --stdlib /usr/lib/mercury
python3 tests/browser.py --chromium /path/to/chromium
python3 tools/capture_demo.py gameplay.mp4
```

The optional capture command requires FFmpeg. It records the actual framebuffer and PCM output, with a fixed playback gain and short fades at the cuts between games.

On every push and pull request, [.github/workflows/ci.yml](.github/workflows/ci.yml) automatically rebuilds all ROMs, the Mercury C output, the native and WebAssembly cores (under GCC, Clang, and Zig), and the single-file browser bundle from scratch and runs the verification suites.

## Hardware and reference material

- [Sega Genesis Software Manual](https://nemesis.hacking-cult.org/MegaDrive/Documentation/GenesisSoftwareManual.pdf)
- [Plutiedev VDP register reference](https://www.plutiedev.com/vdp-registers), [sprite format](https://plutiedev.com/sprites), [PSG](https://www.plutiedev.com/psg), and [YM2612 registers](https://www.plutiedev.com/ym2612-registers)
- [Mercury language and compiler](https://mercurylang.org/) and [compiler backends](https://mercurylang.org/about/backends.html)
- [Genesis Plus GX](https://github.com/ekeeke/Genesis-Plus-GX)
- [Nameless Algorithm homebrew test programs, pinned revision](https://github.com/namalgo/genesis/tree/a9b503d3f85d7ceb723a938c977fe57d90e04427)

## License

Released under the [MIT License](LICENSE).

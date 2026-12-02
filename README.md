# NEXTOS TITAN LOADER

**Experimental R36S launcher and Android-compatibility research — evaluation preview**

NEXTOS TITAN LOADER is an experimental SDL2 interface for the R36S (Rockchip RK3326). It presents separate profiles for the official online versions of Clash Royale and Brawl Stars while keeping game launch disabled until a compatible Android runtime is actually available.

> **Important:** This repository is not a playable Android port. It does not run either official game. The runtime adapter deliberately blocks launch rather than pretending that an APK has started.

## Visual previews

These are static 640×480 SVG mockups based on the launcher layout. They are included to show the proposed interface; they are **not screenshots captured from a running binary**, photographs of a physical R36S, or proof of operation on the handheld.

![NEXTOS game selection UI mockup](assets/screenshots/01-home.svg)

![Clash Royale details UI mockup](assets/screenshots/02-clash-royale-details.svg)

## Project target

| Item | Target |
|---|---|
| Handheld | R36S |
| SoC | Rockchip RK3326 |
| OS family | ArkOS4Clone / NextOS-style Linux |
| Userspace | ARMHF hard-float |
| Launcher UI | SDL2 |
| Controller input | SDL GameController |
| Display layout | 640×480 |

## What is included

- Native SDL2 launcher source with home, game-details and settings screens.
- Separate JSON profiles for the two games and controller layouts.
- A runtime adapter that blocks launch while Android ART/runtime is missing.
- Read-only R36S diagnostic script.
- ARMHF cross-compilation script and Makefile.
- Architecture, status and compatibility notes.
- Static UI mockups in SVG format.

## Current status

| Component | Status |
|---|---|
| Launcher source | Prototype written |
| D-pad / A / B navigation | Implemented in source; physical-device test pending |
| Game profiles | Initial profiles included |
| Runtime adapter | Blocks launch safely |
| Android ART / framework | Missing |
| Complete Bionic compatibility | Not available |
| EGL/GLES integration on R36S | Not validated |
| Virtual touch injection | Not implemented |
| Official Clash Royale / Brawl Stars execution | Not supported |
| Physical R36S validation | Pending |

The existing TitanRuntime material in the private development history is a partial loader/JNI research prototype, not a complete ART virtual machine or Android framework. It must not be represented as an Android runtime.

## Build prerequisites

A Linux ARMHF cross-toolchain and SDL2 development files are required. The provided script expects:

- `arm-linux-gnueabihf-gcc`
- `pkg-config`
- SDL2 headers and ARMHF libraries

Run from the repository root:

```sh
sh tools/build-launcher-armhf.sh
```

The result is written to `build/nextos-titan-loader`. A successful compile only verifies the launcher binary; it does not prove APK compatibility or operation on the handheld.

## Device diagnostics

The diagnostic script only reads system information and writes a report file:

```sh
sh tools/diagnose-r36s.sh
```

## Safety and project policy

- No game APK, XAPK, APKM or proprietary game asset is included.
- The project does not patch game binaries, bypass authentication, defeat anti-cheat or manipulate game memory.
- Launch remains disabled until the required runtime and device tests pass.
- Do not install experimental binaries over a working SD-card setup without a separate, recoverable test card.

## Repository map

```text
assets/screenshots/  Static SVG UI mockups
config/profiles/     Game, runtime and controller JSON profiles
docs/                Architecture, status and roadmap
src/launcher/        SDL2 launcher source
tools/               Build and read-only diagnostic scripts
Makefile             ARMHF build entry point
```

## License and permissions

This is **not an open-source license**. The repository is public for inspection and limited, unmodified evaluation/testing only. Modification, derivative works, redistribution, sublicensing and commercial use require prior written permission from the copyright holder. See [LICENSE](LICENSE).

GitHub's public hosting makes the contents visible and technically allows platform operations such as cloning or forking. Visibility does not grant permission to modify or redistribute the project outside the limited license.

## Disclaimer

Clash Royale and Brawl Stars are referenced only to identify compatibility targets. NEXTOS TITAN LOADER is an independent, unofficial project and is not affiliated with, endorsed by or sponsored by Supercell.

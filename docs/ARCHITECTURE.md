# Architecture

## Layers

1. **SDL2 launcher** — renders the menu and receives physical game-controller input.
2. **Game profiles** — store target identifiers, runtime state and controller mapping metadata.
3. **Runtime adapter** — checks whether a compatible Android runtime is present and blocks launch when it is not.
4. **Future Android runtime** — would need a real ART/class-loader path, Bionic compatibility, Android framework services, graphics, audio, network and input integration.

## Failure-safe rule

The launcher must never report success when a required runtime component is absent. The current adapter returns the explicit blocked code `78`.

## Current boundary

SDL2 draws the launcher UI; it does not execute APKs. An Android APK is not a Linux ARMHF executable. A compatible Android platform environment must exist before the official application can be launched.

## Device constraints

Target device: R36S / RK3326 / ARMHF. GPU and kernel interfaces must be measured on the actual firmware. Do not assume that Android graphics APIs, drivers or services exist just because the Linux launcher can draw a menu.

## Security constraints

No APK patching, authentication bypass, anti-cheat bypass or game-memory tampering is part of the project. All game execution must use the unmodified official application and supported services.

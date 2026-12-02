# Roadmap

## Phase 1 — Launcher foundation
- [x] SDL2 home, details and settings screens in source.
- [x] Game and controller profile files.
- [x] Explicit blocked launch state.
- [ ] Successful reproducible ARMHF build.
- [ ] Physical R36S controller and display test.

## Phase 2 — Device compatibility investigation
- [ ] Capture read-only kernel, userspace, memory, GPU and library diagnostics.
- [ ] Confirm ABI, GLIBC and SDL2 runtime compatibility.
- [ ] Document available graphics, input, audio and network interfaces.

## Phase 3 — Android runtime feasibility
- [ ] Select a viable Android runtime architecture for the device.
- [ ] Implement and test real Bionic/NDK compatibility.
- [ ] Integrate ART and a real class loader.
- [ ] Provide the Android framework services required by the application.
- [ ] Implement a validated EGL/GLES path.
- [ ] Integrate audio and lifecycle services.

## Phase 4 — Official app validation
- [ ] Audit the exact official APK version and native ABI.
- [ ] Validate loading of real dependencies in correct order.
- [ ] Test with the unmodified official app on the physical R36S.
- [ ] Validate network/login, graphics, sound and controls.
- [ ] Enable Launch only after repeatable end-to-end tests.

## Release gate

No playable-port or compatibility claim is allowed until the official unmodified app has launched and operated on the target handheld in a repeatable test.

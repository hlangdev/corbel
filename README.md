# Corbel

[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD_3--Clause-green.svg)](LICENSE)

> **Experimental:** Corbel is early, experimental software. APIs, bytecode layouts, and GPU backends are still evolving and should not be treated as production-ready.

Graphics and compute API written in `@[nogc]` **H**. Includes a fixed-size command tape (`CRBL`), a checked shader bytecode (`Corbel IR`), a software rasterizer (`corbel-sw`), and a Linux `amdgpu` RDNA 3 (`gfx1100`) backend (`corbel-amdgpu`).

Corbel does not link against `libvulkan`, `libGL`, `libdrm`, `glslc`, or Mesa. On Linux it opens `/dev/dri/renderD128` directly as a regular unprivileged DRM client and leaves installed drivers and Vulkan ICD configs alone.

## Overview

- **Command tape (`CRBL`):** Fixed-size `@[repr(C)]` commands checked in one linear pass before running, sealed with a 32-byte BLAKE3-256 digest.
- **Handles:** Buffers, textures, and pipelines use `(slot, generation)` handles and `(offset, len)` byte bounds instead of descriptor pools or global state.
- **Pass list:** Each pass lists the slots it reads and writes so RAW/WAR/WAW sync points and draw, dispatch, and VRAM limits can be checked in order.
- **Shader bytecode (`Corbel IR`):** Checked in one pass for types, register bounds, balanced loops, finite step limits, and a 32-byte BLAKE3-256 digest.
- **Backends:** `corbel-sw` renders on the CPU with Pineda edge functions, a z-buffer, and Cook-Torrance shading (no `libm`). `corbel-amdgpu` talks to `amdgpu_drm.h` ioctls, builds allowlisted GFX11 PM4 Type-3 packets, and encodes wave32 `gfx1100` instructions.

See [DESIGN.md](DESIGN.md) for the prior-art notes behind each subsystem.

## Build & Test

Requires the **H** toolchain (`hlc`), and optionally **HV** (`hvc`) for `hv-verify`.

```sh
make test
make hv-verify
make probe-amdgpu
```

`make hv-verify` runs the sandboxed HV verifier (`tools/corbel_verify.hlv`, `--policy=strict`) against valid and tampered `.cbir`/`.crbl` fixtures and compiles the `HVGM` frame-budget policy (`tools/corbel_guest_gate.hlv`).

`make probe-amdgpu` is read-only by default. Pass `--submit` to test a PM4 `NOP` + `COPY_DATA` write into a fresh GTT buffer.

## License

BSD 3-Clause. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt).

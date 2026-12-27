# Corbel

[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD_3--Clause-green.svg)](LICENSE)

Clean-room, `@[nogc]` graphics and compute API written in **H**, with a proof-carrying shader IR (`Corbel IR`), a linear capability-scoped command tape (`CRBL`), a deterministic software rasterizer (`corbel-sw`), and a direct Linux `amdgpu` RDNA 3 (`gfx1100`) render-node backend (`corbel-amdgpu`).

Corbel has zero link-time dependency on `libvulkan`, `libGL`, `libdrm`, `glslc`, or Mesa. On Linux it opens `/dev/dri/renderD128` as an ordinary unprivileged DRM client descriptor without modifying installed graphics drivers or Vulkan ICD configuration.

## Design Highlights

- **Linear command tape (`CRBL`):** Fixed-size `@[repr(C)]` command records verified in one linear pass before execution, carrying a BLAKE3 integrity prefix.
- **Generation-checked flat slot addressing:** Resources are referenced by `(slot_id, generation)` and byte-bounded slices instead of descriptor pools or global mutable state.
- **Order-preserving pass list:** Explicit read/write declarations per pass with deterministic hazard ordering and budget caps.
- **Proof-carrying `Corbel IR`:** Single-pass `@[nogc]` verifier enforcing type checks, register bounds, finite loop-fuel limits, slice-bounded loads/stores, and BLAKE3 digest pinning.
- **Clean-room backends:** Deterministic pure-H software rasterizer and compute executor (`corbel-sw`), plus direct Linux `amdgpu` UAPI/PM4/RDNA 3 wave32 emitter (`corbel-amdgpu`).

See [DESIGN.md](DESIGN.md) for the clean-room and prior-art documentation of every non-trivial algorithm.

## Build & Test

Requires the **H** toolchain (`hlc`).

```sh
make test
make probe-amdgpu
```

## License

Licensed under the BSD 3-Clause License. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt).

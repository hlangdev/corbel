# Changelog

All notable changes to Corbel are documented in this file.

## [Unreleased]

### Added
- Expanded RDNA 3 (`gfx1100`) lowering in `src/amdgpu/isa_rdna3.hln`: multi-buffer address bindings (`buf0..buf3` via `s[4:5]..s[10:11]`), push parameters (`s12`), float/unsigned comparisons, `select`, `div`, `clamp`, `abs`, `neg`, `f2u`/`u2f`, bitcasts, and bounded structured loops (`s16..s19`, depth 0..3).
- Added `build_corbel_compute_ib` in `src/amdgpu/backend_amdgpu.hln` to build allowlisted GFX11 `SET_SH_REG` + `DISPATCH_DIRECT` command buffers with `pad_to_8dw` and `verify_pm4_ib`.
- Added runtime frame-budget checks in `src/hv_gate.hln` matching `corbel_guest_gate.hvgm` (`<= 4096` draws, `<= 256` dispatches, `<= 16384` MiB VRAM).
- Added `.github/workflows/ci.yml` to run `make test` and build `corbel-amdgpu-probe`.

### Changed
- Added `wrap` sampling mode and multi-buffer `buf0`/`buf1` dispatch binding in `src/backend_sw.hln`.
- Expanded `tests/rdna3_isa_test.hln` to 40 checks covering the new encodings, `build_corbel_compute_ib`, multi-buffer/loop/param lowering, and `hv_gate` budget limits.

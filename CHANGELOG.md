# Changelog

All notable changes to Corbel are documented in this file.

## [Unreleased]

### Added
- Added backwards-compatible Corbel IR opcodes `ir_exp2_f` (54), `ir_log2_f` (55), `ir_sample_hdr` (56), `ir_load_hdr_i` (57), and `ir_store_hdr_i` (58) in `src/ir.hln`, `src/ir_verify.hln`, and `src/backend_sw.hln` (`SwHdrImage2D` / `hdr_texs` with signed-clamped integer fetch, Williams bilinear or nearest sampling, and compute-only bounds-checked HDR store), raised `CorbelIrBuilder` capacity to 1024 instructions / 128 constants, added `llvm-mc-19`-verified `gfx1100` lowering for `v_exp_f32` (`0x7E204B11`) and `v_log_f32` (`0x7E204F11`) in `src/amdgpu/isa_rdna3.hln`, and expanded unit tests (`tests/corbel_ir_test.hln` 650 checks, `tests/rdna3_isa_test.hln` 62 checks, `tests/sw_raster_test.hln` 97 checks).
- Added clean-room `@[nogc]` texture utilities in `src/tex_format.hln` (exported from `src/lib.hln`) with `tests/tex_format_test.hln` (66,156 checks covering all 65,536 IEEE 754 binary16 codepoints): IEEE 754-2008 binary16 <-> binary32 round-to-nearest-even conversion, IEC 61966-2-1 sRGB <-> linear transfer (zero libm), Porter-Duff (1984) premultiplied `over` compositing, and Williams (1983) 2x2 box-filter mipmap downsampling with odd-dimension handling.
- Added 4-buffer (`buf0..buf3`) compute dispatch binding (`push_dispatch_4buf`, `bind_dispatch_bufs`), textbook Blinn-Phong (1977) and Cook-Torrance (1982) BRDF helpers (Trowbridge-Reitz 1975 NDF, Smith 1967 G, Schlick 1994 Fresnel, Helmholtz-reciprocal and NaN-safe), `1/w` perspective-correct barycentric interpolation helpers, and bilinear `RGBA32F` texture sampling (clamp/repeat/mirror) in `src/backend_sw.hln` with tests in `tests/sw_raster_test.hln` (90 checks).
- Added `@[nogc]` constant-propagation and folding pass (`fold_corbel_ir_constants`) in `src/ir.hln` with conservative loop-kill invalidation and BLAKE3-256 re-sealing.
- Added `rdna3_max_buf_slots`, `enc_s_waitcnt_vscnt0`, and `enc_v_fract_f32` in `src/amdgpu/isa_rdna3.hln`.

### Fixed
- Fixed `.github/workflows/ci.yml` to create `build/` before linking `build/corbel-amdgpu-probe`.
- Fixed `.github/workflows/ci.yml` HTTP 403 by downloading `h-0.5.4-linux-x86_64.tar.gz` directly from GitHub Releases with SHA-256 verification.
- Hardened `src/ir_verify.hln` to check stage IO and constant-pool counts, reject non-finite IEEE 754 constants (`NaN`, `±Inf`), disallow `ir_store_out_f` in compute shaders, and reject trailing instructions after `ir_end`.
- Fixed `src/amdgpu/isa_rdna3.hln` to propagate `em.emit*` return errors (preventing truncated output without `s_endpgm`), fix 64-bit buffer-index carry overflow (`va >> 30`), emit `s_waitcnt_vscnt null, 0` after `global_store_b32`, implement `ir_load_const_u_hi` and `ir_fract_f` lowering, and validate `s_load_b32`/`s_load_b64` alignment, `off24`, `ir_load_in_u` slot, `ir_max_params`, `rdna3_max_buf_slots`, and loop branch offsets (58/58 encodings cross-checked against `llvm-mc-19` and `llvm-mc-22`).
- Expanded `tests/corbel_ir_test.hln` (42 checks) and `tests/rdna3_isa_test.hln` (58 checks).

- Expanded RDNA 3 (`gfx1100`) lowering in `src/amdgpu/isa_rdna3.hln`: multi-buffer address bindings (`buf0..buf3` via `s[4:5]..s[10:11]`), push parameters (`s12`), float/unsigned comparisons, `select`, `div`, `clamp`, `abs`, `neg`, `f2u`/`u2f`, bitcasts, and bounded structured loops (`s16..s19`, depth 0..3).
- Added `build_corbel_compute_ib` in `src/amdgpu/backend_amdgpu.hln` to build allowlisted GFX11 `SET_SH_REG` + `DISPATCH_DIRECT` command buffers with `pad_to_8dw` and `verify_pm4_ib`.
- Added runtime frame-budget checks in `src/hv_gate.hln` matching `corbel_guest_gate.hvgm` (`<= 4096` draws, `<= 256` dispatches, `<= 16384` MiB VRAM).
- Added `.github/workflows/ci.yml` to run `make test` and build `corbel-amdgpu-probe`.

### Changed
- Added `wrap` sampling mode and multi-buffer `buf0`/`buf1` dispatch binding in `src/backend_sw.hln`.
- Expanded `tests/rdna3_isa_test.hln` to 40 checks covering the new encodings, `build_corbel_compute_ib`, multi-buffer/loop/param lowering, and `hv_gate` budget limits.

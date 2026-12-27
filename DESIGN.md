# Corbel Clean-Room Design & Prior-Art Basis

Corbel is designed from first principles to avoid actively patented graphics, shader, compression, upscaling, frame-generation, and vendor driver techniques. No proprietary SDK headers, driver source, or patented algorithms are copied, ported, or derived from.

Notice: Engineering clean-room design minimizes IP exposure, but does not constitute legal advice or a formal Freedom-to-Operate guarantee without review by patent counsel.

## Subsystem Prior-Art & Clean-Room Record

| Subsystem | Basis / Novel Clean-Room Method | Explicitly Avoided |
| :--- | :--- | :--- |
| **Command tape (`CRBL`)** | Original flat immutable fixed-size command stream verified in one O(N) pass with generation-checked handles and BLAKE3 framing. | Vulkan render-pass/subpass/descriptor-set graphs, OpenGL global state machines, vendor descriptor-heap layouts. |
| **Slot addressing** | Flat `(slot_id: U32, gen: U32)` handle table with byte-bounded `(offset, len)` slices checked prior to execution. | Multi-tier descriptor pools and proprietary bindless descriptor-heap layouts. |
| **Pass scheduler** | Simple order-preserving pass list with explicit declared read/write resource masks and sequential barrier insertion. | Speculative TBDR/HSR micro-architectures and patented transient tile-aliasing heuristics. |
| **Shader IR (`Corbel IR`)** | Original fixed-width SSA/register bytecode with a single-pass `@[nogc]` verifier checking finite loop-fuel caps, register bounds, slice bounds, and BLAKE3 digest pinning. | GLSL/HLSL/SPIR-V trademarks and opaque external shader compilers. |
| **Texture formats** | Uncompressed linear/sRGB `RGBA8`, `RGBA16F`, `RG11B10F`, `R32F`. Optional future format: original fixed-rate 4x4 min/max delta codec (`CTC1`). | BC6H/BC7 (BPTC), ASTC. |
| **Software rasterizer (`corbel-sw`)** | Classic published prior art: Pineda half-space edge functions (1988), perspective-correct barycentric interpolation, depth buffer (Catmull, 1974), Blinn-Phong (1977), and Cook-Torrance microfacet BRDF (1982). | Proprietary upscalers/frame-gen/denoisers (DLSS, FSR, XeSS), VRS, mesh-shader amplification patents, patented BVH compression. |
| **Direct GPU driver (`corbel-amdgpu`)** | Public Linux kernel UAPI (`amdgpu_drm.h` ioctls on unprivileged `/dev/dri/renderD128`) and publicly documented AMD RDNA 3 (`gfx1100`) ISA / PM4 Type-3 packet encodings. | `libvulkan`, `libGL`, `libdrm`, Mesa/RADV modifications, proprietary vendor drivers or ICD hooks. |
| **Cryptographic integrity** | Public-domain / CC0 / Apache-2.0 BLAKE3-256 specification (O'Connor, Aumasson, Neves, Wilcox-O'Hearn, 2020). | — |

## Hardware Safety Boundaries

- Corbel opens `/dev/dri/renderD128` strictly as an ordinary unprivileged DRM client descriptor and never modifies `/usr/share/vulkan/icd.d`, system shared libraries, kernel modules, `LD_LIBRARY_PATH`, `LD_PRELOAD`, or Steam/Proton configurations.
- Every `amdgpu` command submission checks `AMDGPU_CTX_OP_QUERY_STATE` and uses bounded `syncobj` wait timeouts.
- PM4 packet generation enforces an explicit Type-3 opcode and register allowlist before `DRM_IOCTL_AMDGPU_CS`.

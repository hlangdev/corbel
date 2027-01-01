# Contributing to Corbel

This repository is `hlangdev/corbel`.

## Build

You need `hlc` (the H compiler), and optionally `hvc` (the HV compiler) for `make hv-verify`.

```bash
make test
make hv-verify
make probe-amdgpu
```

`make test` runs the H test suite. `make hv-verify` runs the sandboxed HV verifier (`tools/corbel_verify.hlv`, `--policy=strict`) and compiles the `HVGM` frame-budget policy (`tools/corbel_guest_gate.hlv`). `make probe-amdgpu` is read-only by default; pass `--submit` to submit a PM4 `NOP` + `COPY_DATA` test into a fresh GTT buffer.

## Prior art & licensing

All contributions to **Corbel** (`hlangdev/corbel`) are submitted under the [BSD 3-Clause License](LICENSE). By opening a pull request, you confirm your changes are original work (or properly attributed permissive-licensed code) that you have the right to submit under the BSD 3-Clause License.

Keep dependencies strictly OSI-permissive (Apache-2.0, MIT, BSD-2/3-Clause, ISC, Zlib, Unlicense). Do not include GPL, AGPL, proprietary, or non-commercial code.

Keep changes original. Do not add actively patented graphics, shader, compression, upscaling, or driver techniques, and do not use vendor trademarks in public API names. Document the prior-art or first-principles basis of non-trivial algorithms in [DESIGN.md](DESIGN.md) or [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). Do not modify system Vulkan, Mesa, or kernel driver configurations.

## Pull requests

All pull request commits must carry a GitHub-verified commit signature (SSH or GPG).

Say what changed and which of those commands you ran. Keep the change to the files that task needs. Do not add personal names, home paths, or machine names. Email addresses are okay if you are comfortable with having them in the repo forever (otherwise use a noreply address).

Commit messages should say why the change was made, in a sentence or two.

Be nice and respectful.

## Development note

Coding assistants are used for parts of this project; changes are reviewed and tested by humans.

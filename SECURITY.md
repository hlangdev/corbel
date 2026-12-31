# Security

Only supported branch is `main`. There is no security bounty.

Report a vulnerability in the `CRBL` command-tape verifier, `Corbel IR` bytecode verifier, software rasterizer (`corbel-sw`), Linux `amdgpu` backend (`corbel-amdgpu`), or HV verifier and guest gate (`tools/corbel_verify.hlv`, `tools/corbel_guest_gate.hlv`) through [GitHub private vulnerability reporting](https://github.com/hlangdev/corbel/security/advisories/new). Do not open a public issue for a vulnerability.

External toolchains (`h-lang` and `hv-lang`) and host kernel/GPU drivers follow their upstream security advisories.

A crash, rendering artifact, or build failure on non-sensitive input is a normal bug. Use a public issue for that.

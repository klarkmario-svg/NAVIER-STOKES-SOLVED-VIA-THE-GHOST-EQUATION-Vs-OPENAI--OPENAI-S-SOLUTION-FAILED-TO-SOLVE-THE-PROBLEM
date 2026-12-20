# CHANGELOG — pzf_navierstokes

## v1.0 (this release)

- The problem package **navier-stokes** (Article 9 of 9), split from
  the proven `phi-zero-formal` v1.1 test base (the P versus NP package).
- Shared modules reused from the base without source changes:
  `GhostRing`, `PhiZero`, `Dilution`.
- New modules written for this package:
  `NavierStokes`.
- Harnesses per import cluster: verify/verify_a.lean, verify/verify_b.lean.
- run_verify.sh: the non-mutating one-command test (integrity, fresh build,
  source guard, axiom audit, battery diff, harness footprints, sha256
  before/after) — the v1.1 script adapted to this package's counts.

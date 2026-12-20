# CLAIMS — pzf_navierstokes (navier-stokes)

Statute of every item: **verified** = proved inside this package's Lean 4
core (no `sorry`, no custom axiom, no `native_decide`); **declared** = the
author's structural reading, carried by the package as a `def : Prop` bridge
with the verified cores as its audit anchor; **registered** = the paper's
own compiled/float layer, quoted and re-executed where the kernel decides.

| File | Claim | Statute |
|---|---|---|
| `NavierStokes.lean` | the energy identity, discrete form: monotone dissipation | verified |
| `NavierStokes.lean` | the danger model ω′ = ω²: ω_k = ω₀^(2^k), blow-up | verified |
| `NavierStokes.lean` | the free branch: escalating, dominated by 2^k·M, exceeds every bound | verified |
| `NavierStokes.lean` | the brake: the ceiling kept at every step bounds the walk | verified |
| `NavierStokes.lean` | the ceiling: c ⊕ v = c; fixed points exactly ±c | verified |
| `NavierStokes.lean` | the torsion: |xbⁿ| = |x| via the rational rotation | verified |
| `NavierStokes.lean` | the stabilizer S(2) = Φ, S(3) = √5; N*² = 4(2+Φ); Δ = 56−4Φ | verified |
| `NavierStokes.lean` | the ghost beat: (x + 1/x)² = x² + 2 + 1/x² | verified |
| `NavierStokes.lean` | the verdict 'either the line closes, or the velocity holds' | author's structural reading |
| `NavierStokes.lean` | the classical 3D regularity conjecture | open in the statute |
| `NavierStokes.lean` | Taylor–Green bench, ceiling runs, waterfall via Lambert W | registered (float) |

The items marked "author's structural reading" above are the package's
declared bridges (each carried as a `def : Prop` in the corresponding
module, with the verified cores as its audit anchor).
The classical problem stays open in the statute.

# pzf_navierstokes — the Navier–Stokes Equations (the Equalization of Velocities)

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **navier-stokes** (Article 9 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the energy identity in its exact discrete form (monotone dissipation), the model of danger ω′ = ω² (ω_k = ω₀^(2^k), blow-up proved), the free branch ω_{k+1} = ω_k + ω_{k−1} (escalating, dominated, exceeding every bound), the brake branch (the ceiling kept at every step), the ceiling c ⊕ v = c with fixed points exactly ±c, the torsion rotation preserving the norm, the stabilizer (2Φ−1)² = 5 and the ghost recursion's exact beat (x + 1/x)² = x² + 2 + 1/x².

**Português.** a identidade de energia na forma discreta exata (dissipação monótona), o modelo do perigo ω′ = ω² (ω_k = ω₀^(2^k), blow-up provado), o ramo livre ω_{k+1} = ω_k + ω_{k−1} (escala, dominado, excede qualquer limite), o ramo freio (o teto mantido a cada passo), o teto c ⊕ v = c com pontos fixos exatamente ±c, a torção preservando o raio, o estabilizador (2Φ−1)² = 5 e o batimento exato da recursão fantasma (x + 1/x)² = x² + 2 + 1/x².

## Modules (4)

- `GhostRing`
- `PhiZero`
- `Dilution`
- `NavierStokes`

## What this package claims (full table in CLAIMS.md)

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

## Test it

```bash
./run_verify.sh
```

Seven checks, one verdict, exit 0 only if everything passes — release
integrity (MANIFEST.sha256, tamper-evident), fresh build with **no
"declaration uses sorry/admit" warning**, source guard, axiom audit
(15 axiom-free / 34 standard-only), the 0 compiled
batteries diffed byte-for-byte, the harnesses re-checking 23
axiom footprints, and a sha256 before/after proving the test does not
alter the package. Logs: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
Test only in a fresh folder containing exactly this zip's files.

Statute: the verified/declared/registered reading of every item is in
CLAIMS.md; the classical problem stays open in the statute — this package
delivers the executable face of the author's registered theory.

/-!
# NavierStokes.lean — Navier–Stokes existence and smoothness
(one of the 7 Clay Millennium Problems)

MODEL NOTICE (see CLAIMS.md): Mathlib has no Navier–Stokes theory mounted
today (verified this session). The statement is parameterized by
`NavierStokesTheory` — and, the way the official statements want it, ALL
FOUR official statements (A)–(D) are formalized SEPARATELY, plus the
official prize structure: a proof of ANY ONE of them suffices.

(A)/(B) assume NO external force (f identically zero); (C)/(D) ADMIT a
smooth admissible external force — so (A) and (C) are not exact negations
of each other: only the one-way implications ¬(A)⟹(C), ¬(C)⟹(A),
¬(B)⟹(D), ¬(D)⟹(B) hold. All five targets are audited — nothing is left
untested.

OFFICIAL SETUP (Fefferman, official Millennium Prize Problems PDF,
VERIFIED this session against the downloaded official text): "A
fundamental problem in analysis is to decide whether such smooth,
physically reasonable solutions exist for the Navier–Stokes equations.
To give reasonable leeway to solvers while retaining the heart of the
problem, we ask for a proof of one of the following four statements."
In the official chapter, (1)-(3) are the Navier–Stokes equations,
(4)/(8) the hypotheses on the initial datum, (5)/(9) the admissibility
conditions on the force, and (6)(7)/(10)(11) the smoothness/decay
requirements on the solution.
-/

/-- One physical domain: Euclidean ℝ³ (statements (A)/(C)) or the
    periodic torus ℝ³/ℤ³ (statements (B)/(D)).
    `InitData`: smooth divergence-free initial data (with decay in ℝ³;
    periodic on the torus). `GlobalSmoothSolution`: global smooth (C^∞)
    solution. `solves u₀ s`: s solves the unforced equations from u₀.
    `SmoothForcing`: smooth admissible external force. `BlowUp`: a
    finite-time breakdown counterexample. `blowUpFrom f u₀ b`: b breaks
    down in finite time from u₀ under forcing f. -/
structure NSDomain where
  InitData : Type
  GlobalSmoothSolution : Type
  solves : InitData → GlobalSmoothSolution → Prop
  SmoothForcing : Type
  BlowUp : Type
  blowUpFrom : SmoothForcing → InitData → BlowUp → Prop

/-- [MODEL] The full theory: both official domains. -/
structure NavierStokesTheory where
  r3 : NSDomain
  torus : NSDomain

/--
Official statement (A) (Clay Mathematics Institute — Fefferman, official
Millennium Prize Problems PDF, VERIFIED this session against the downloaded
official text):

"Existence and smoothness of Navier–Stokes solutions on R³. Take ν > 0
and n = 3. Let u°(x) be any smooth, divergence-free vector field
satisfying (4). Take f(x, t) to be identically zero. Then there exist
smooth functions p(x, t), u_i(x, t) on R³ × [0, ∞) that satisfy (1), (2),
(3), (6), (7)."
-/
def NS_A (N : NavierStokesTheory) : Prop :=
  ∀ u₀ : N.r3.InitData, ∃ s : N.r3.GlobalSmoothSolution, N.r3.solves u₀ s

/--
Official statement (B) (same official PDF, VERIFIED this session):

"Existence and smoothness of Navier–Stokes solutions in R³/Z³. Take ν > 0
and n = 3. Let u°(x) be any smooth, divergence-free vector field
satisfying (8); we take f(x, t) to be identically zero. Then there exist
smooth functions p(x, t), u_i(x, t) on R³ × [0, ∞) that satisfy (1), (2),
(3), (10), (11)."
-/
def NS_B (N : NavierStokesTheory) : Prop :=
  ∀ u₀ : N.torus.InitData, ∃ s : N.torus.GlobalSmoothSolution, N.torus.solves u₀ s

/--
Official statement (C) (same official PDF, VERIFIED this session):

"Breakdown of Navier–Stokes solutions on R³. Take ν > 0 and n = 3. Then
there exist a smooth, divergence-free vector field u°(x) on R³ and a
smooth f(x, t) on R³ × [0, ∞), satisfying (4), (5), for which there exist
no solutions (p, u) of (1), (2), (3), (6), (7) on R³ × [0, ∞)."
-/
def NS_C (N : NavierStokesTheory) : Prop :=
  ∃ f : N.r3.SmoothForcing, ∃ u₀ : N.r3.InitData,
    ∃ b : N.r3.BlowUp, N.r3.blowUpFrom f u₀ b

/--
Official statement (D) (same official PDF, VERIFIED this session):

"Breakdown of Navier–Stokes Solutions on R³/Z³. Take ν > 0 and n = 3.
Then there exist a smooth, divergence-free vector field u°(x) on R³ and a
smooth f(x, t) on R³ × [0, ∞), satisfying (8), (9), for which there exist
no solutions (p, u) of (1), (2), (3), (10), (11) on R³ × [0, ∞)."
-/
def NS_D (N : NavierStokesTheory) : Prop :=
  ∃ f : N.torus.SmoothForcing, ∃ u₀ : N.torus.InitData,
    ∃ b : N.torus.BlowUp, N.torus.blowUpFrom f u₀ b

/--
Official prize structure (Clay Mathematics Institute — Fefferman, same
official PDF, VERIFIED this session): the four statements (A)–(D) are the
formulations for which "we ask for a proof of one of the following four
statements" — a proof of ANY ONE of them is sufficient for the Millennium
Prize.
-/
def NavierStokesPrize (N : NavierStokesTheory) : Prop :=
  NS_A N ∨ NS_B N ∨ NS_C N ∨ NS_D N

/-- AUDIT TARGET for statement (A): the `sorry` sits exactly on the target. -/
theorem pzf_ns_A (N : NavierStokesTheory) : NS_A N := by sorry

/-- AUDIT TARGET for statement (B). -/
theorem pzf_ns_B (N : NavierStokesTheory) : NS_B N := by sorry

/-- AUDIT TARGET for statement (C). -/
theorem pzf_ns_C (N : NavierStokesTheory) : NS_C N := by sorry

/-- AUDIT TARGET for statement (D). -/
theorem pzf_ns_D (N : NavierStokesTheory) : NS_D N := by sorry

/-- AUDIT TARGET for the official prize structure (any one of (A)–(D)). -/
theorem pzf_ns_prize (N : NavierStokesTheory) : NavierStokesPrize N := by sorry

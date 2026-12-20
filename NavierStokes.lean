import GhostRing
import Dilution

/-!
# NavierStokes.lean — the equalization of velocities, the ceiling, the danger

Captures the exact layer of Article 9 (the Navier–Stokes equations in the
author's registered theory) in plain Lean 4 core:

* `energy_mono`   — the energy identity in its exact discrete form: a
  dissipation with non-negative increments makes the energy monotone —
  `d/dt (½∫|u|²) = −ν∫|∇u|² ≤ 0` as a general induction (the waterfall
  dissipates; Leray's monotone energy)
* `danger_*`      — the model of danger `ω′ = ω²` (the core of the 3D
  stretching): `ω_k = ω₀^(2^k)` and it exceeds every bound — the free branch
  of the flow dictionary (paper-final item 10)
* `free_*`        — the free branch `ω_{k+1} = ω_k + ω_{k−1}`: strictly
  escalating, dominated by `2^k·M` (with `M = w0 + w1`), doubling every two
  steps and exceeding any bound — the blow-up side of the dichotomy
* `brake_bounded` — the brake branch: the ceiling kept at every step keeps
  the whole walk bounded — the smoothness side (with
  `Dilution.dilution_bounded` as the golden brake)
* `fixed_points`, `ceiling_absorb`, `ceiling_approach` — the ceiling
  `c ⊕ v = c` exact, the fixed points exactly `±c` (Theorem 2.5's algebra)
* `rot_*`         — the torsion: the rational rotation `(3+4i)/5` preserves
  the norm at every turn — |xbⁿ| = |x| executed exactly (Theorem 2.7)
* `stabilizer_*`  — S(2) = Φ and S(3) = √5: `(2Φ−1)² = 5` exact in Z[Φ]
* `nstar_sq`, `delta_pair` — the frontier `N*² = 4(2+Φ)` and `Δ = 56 − 4Φ`
* `ghost_step`    — the ghost recursion's exact algebra: `(x + 1/x)² =
  x² + 2 + 1/x²` — the common beat `x_n² − x₀² = 2n + Σ 1/x_k²` of the
  √(2n) theorem (Part XIII), executed on the scaled instance `x = 3`

Statute: every theorem here is proved inside Lean 4 core with no `sorry`,
no custom axiom, no `native_decide`. What is reading: the verdict "either
the line closes, or the velocity holds — no middle term" and the dictionary
smoothness = ceiling / blow-up = free branch — the author's structural
reading; the classical 3D regularity conjecture stays open in the statute.
The registered numerical layer: the Taylor–Green bench (divergence ~10⁻³¹,
energy error 10⁻¹⁶, BKM integral 18.126018), the ceiling runs
(u₄₀ = 0.964145c; u₂₀ = 0.999999999426c), the waterfall fixed point via
Lambert W with multiplier (π/5)|t*| = 0.5039 < 1.
-/

set_option maxRecDepth 20000

/-! ### The energy identity (discrete form) -/

/-- One dissipative step: the energy never rises. -/
theorem energy_step (E d : Int) (hd : 0 ≤ d) : E - d ≤ E := by omega

/-- The energy identity, discrete form: with non-negative dissipation at
every step, the energy is monotone non-increasing. -/
def dissipate : Nat → Int → (Nat → Int) → Int
  | 0, E, _ => E
  | k + 1, E, d => dissipate k (E - d k) d

theorem energy_mono (d : Nat → Int) (hd : ∀ k, 0 ≤ d k) (k : Nat) :
    ∀ E : Int, dissipate k E d ≤ E := by
  induction k with
  | zero => intro E; simp [dissipate]
  | succ j ih =>
      intro E
      rw [dissipate]
      have h1 := ih (E - d j)
      have h2 : E - d j ≤ E := energy_step E (d j) (hd j)
      omega

/-- The bench battery: 5 steps of increment 7 drop the energy from 100 to
65; 3 steps of increment 3 drop it from 50 to 41 (decided). -/
theorem energy_battery :
    dissipate 5 100 (fun _ => 7) = 65 ∧ dissipate 3 50 (fun _ => 3) = 41 := by
  decide

/-! ### The model of danger: ω′ = ω² (the 3D stretching core) -/

/-- The danger model in closed form: `ω_k = ω₀^(2^k)` — the stretching acts
as a squaring at every step (the iterated squaring of the article). -/
def iterSq (k x : Nat) : Nat := x ^ (2 ^ k)

/-- The closed form is the definition (the iterated squaring's exact value). -/
theorem iterSq_eq (k x : Nat) : iterSq k x = x ^ (2 ^ k) := rfl

/-- The doubling ladder of the danger model: 2, 4, 16, 256, 65536 (decided). -/
theorem danger_battery :
    iterSq 0 2 = 2 ∧ iterSq 1 2 = 4 ∧ iterSq 2 2 = 16 ∧ iterSq 3 2 = 256 ∧
    iterSq 4 2 = 65536 := by decide

/-- `2^m ≥ 1` for every `m`. -/
theorem two_pow_ge_one (m : Nat) : 1 ≤ 2 ^ m := by
  induction m with
  | zero => simp
  | succ j ih =>
      rw [Nat.pow_succ]
      omega

/-- `k < 2^k` for every `k`. -/
theorem two_pow_gt (k : Nat) : k < 2 ^ k := by
  induction k with
  | zero => simp
  | succ j ih =>
      rw [Nat.pow_succ]
      omega

/-- The blow-up: the danger model exceeds every bound — the free branch of
the 3D stretching cannot be contained by the initial data. -/
theorem danger_blowup (B : Nat) : ∃ k, iterSq k 2 > B := by
  refine ⟨B + 1, ?_⟩
  have h1 := two_pow_gt (2 ^ (B + 1))
  have h2 := two_pow_gt (B + 1)
  rw [iterSq_eq]
  omega

/-! ### The free branch: ω_{k+1} = ω_k + ω_{k−1} -/

/-- The free branch of the flow: the Fibonacci-like recurrence with the two
initial vorticities. -/
def freeFib (w0 w1 : Nat) : Nat → Nat
  | 0 => w0
  | 1 => w1
  | k + 2 => freeFib w0 w1 (k + 1) + freeFib w0 w1 k

/-- The free branch stays positive (paired induction). -/
theorem free_pos (w0 w1 : Nat) (h0 : 0 < w0) (h1 : 0 < w1) (k : Nat) :
    0 < freeFib w0 w1 k ∧ 0 < freeFib w0 w1 (k + 1) := by
  induction k with
  | zero => simp only [freeFib]; exact ⟨h0, h1⟩
  | succ j ih =>
      show 0 < freeFib w0 w1 (j + 1) ∧ 0 < freeFib w0 w1 (j + 2)
      have hEq : freeFib w0 w1 (j + 2) = freeFib w0 w1 (j + 1) + freeFib w0 w1 j := rfl
      exact ⟨ih.2, by rw [hEq]; have h := ih.1; have h' := ih.2; omega⟩

/-- The free branch escalates strictly (the twin of
`Dilution.free_escalates`). -/
theorem free_branch_escalates (w0 w1 : Nat) (h0 : 0 < w0) (h1 : 0 < w1) (k : Nat) :
    freeFib w0 w1 (k + 1) < freeFib w0 w1 (k + 2) := by
  rw [show k + 1 + 1 = k + 2 from rfl]
  have hEq : freeFib w0 w1 (k + 2) = freeFib w0 w1 (k + 1) + freeFib w0 w1 k := rfl
  rw [hEq]
  have hp := free_pos w0 w1 h0 h1 k
  omega

/-- The free branch doubles every two steps from floor 1 on:
`2·f(k+1) ≤ f(k+3)`. -/
theorem free_step2 (w0 w1 : Nat) (h0 : 0 < w0) (h1 : 0 < w1) (k : Nat) :
    2 * freeFib w0 w1 (k + 1) ≤ freeFib w0 w1 (k + 3) := by
  have hEq : freeFib w0 w1 (k + 3) = freeFib w0 w1 (k + 2) + freeFib w0 w1 (k + 1) := rfl
  rw [hEq]
  have hesc := free_branch_escalates w0 w1 h0 h1 k
  omega

/-- The free branch is dominated by `2^k·M` with `M = w0 + w1` (the paper's
"the iterate dominates 2^k·ω₀", in the safe two-sided form). -/
theorem free_dominated (w0 w1 M : Nat) (h0 : w0 ≤ M) (h1 : w1 ≤ M) (k : Nat) :
    freeFib w0 w1 k ≤ 2 ^ k * M ∧ freeFib w0 w1 (k + 1) ≤ 2 ^ k * M := by
  induction k with
  | zero => simpa [freeFib] using ⟨h0, h1⟩
  | succ j ih =>
      rw [show j + 1 + 1 = j + 2 from rfl]
      have hEq : freeFib w0 w1 (j + 2) = freeFib w0 w1 (j + 1) + freeFib w0 w1 j := rfl
      have hA := ih.2
      have hB := ih.1
      have hp : 2 ^ (j + 1) * M = 2 ^ j * M + 2 ^ j * M := by
        rw [Nat.pow_succ, Nat.mul_assoc, Nat.two_mul, ← Nat.mul_add]
      omega

/-- The free branch exceeds every bound (the blow-up side of the verdict). -/
theorem free_blowup (w0 w1 B : Nat) (h0 : 0 < w0) (h1 : 0 < w1) :
    ∃ k, freeFib w0 w1 k > B := by
  have hstep : ∀ m : Nat, 2 ^ m * w1 ≤ freeFib w0 w1 (2 * m + 1) := by
    intro m
    induction m with
    | zero => simp only [freeFib]; omega
    | succ j ih =>
        have h1 := free_step2 w0 w1 h0 h1 (2 * j)
        have h2 := ih
        have hmul : 2 ^ (j + 1) * w1 = 2 ^ j * w1 + 2 ^ j * w1 := by
          rw [Nat.pow_succ, Nat.mul_assoc, Nat.two_mul, ← Nat.mul_add]
        have idx : 2 * (j + 1) + 1 = 2 * j + 3 := by omega
        rw [idx]
        omega
  refine ⟨2 * (B + 1) + 1, ?_⟩
  have hkey := hstep (B + 1)
  have hp2 : 2 ^ (B + 1) ≤ 2 ^ (B + 1) * w1 := Nat.le_mul_of_pos_right _ h1
  have h2 := two_pow_gt (B + 1)
  omega

/-- The free-branch battery: `1, 1, 2, 3, 5, 8, ..., 89, 144` — the crossing
of 100 at step 11 (decided). -/
theorem free_battery :
    freeFib 1 1 0 = 1 ∧ freeFib 1 1 5 = 8 ∧ freeFib 1 1 10 = 89 ∧
    freeFib 1 1 11 = 144 ∧ 100 < freeFib 1 1 11 ∧ freeFib 1 1 10 ≤ 100 := by
  decide

/-! ### The brake branch: the ceiling kept at every step -/

/-- The brake branch: the ceiling B imposed at every step —
`ω_{k+1} = min B (ω_k + ω_{k−1})`. -/
def brakeFib (B w0 w1 : Nat) : Nat → Nat
  | 0 => w0
  | 1 => w1
  | k + 2 => min B (brakeFib B w0 w1 (k + 1) + brakeFib B w0 w1 k)

/-- The brake keeps the walk bounded: with the ceiling imposed at every
step, no iterate ever exceeds B — the smoothness side of the dictionary
("the smoothness of the flow is exactly the ceiling condition being kept at
every step"). -/
theorem brake_bounded (B w0 w1 : Nat) (hB : w0 ≤ B) (hB1 : w1 ≤ B) (k : Nat) :
    brakeFib B w0 w1 k ≤ B := by
  rcases k with _ | k1
  · simpa [brakeFib] using hB
  · rcases k1 with _ | k2
    · simpa [brakeFib] using hB1
    · have hEq : brakeFib B w0 w1 (k2 + 2)
          = min B (brakeFib B w0 w1 (k2 + 1) + brakeFib B w0 w1 k2) := rfl
      rw [hEq]
      exact Nat.min_le_left _ _

/-! ### The ceiling (the equalization of velocities) -/

/-- Square of a sum: `(a+b)² = a² + 2ab + b²`. -/
theorem sq_add (a b : Int) : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]
  omega

/-- Square of a difference: `(a−b)² = a² − 2ab + b²`. -/
theorem sq_sub (a b : Int) : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a]
  omega

/-- Difference of squares: `(c−u)(c+u) = c² − u²`. -/
theorem sq_diff (c u : Int) : (c - u) * (c + u) = c * c - u * u := by
  rw [Int.mul_add, Int.sub_mul, Int.sub_mul, Int.mul_comm u c]
  omega

/-- Expansion lemma: the ⊕-equality flows into `v·(c² − u²) = 0`. -/
theorem sub_flow (u v c : Int) :
    (u + v) * (c * c) - u * (c * c + u * v) = v * (c * c - u * u) := by
  have hu2 : u * (u * v) = v * (u * u) := by
    rw [← Int.mul_assoc, Int.mul_comm (u * u) v]
  rw [Int.add_mul, Int.mul_add, hu2, Int.mul_sub]
  omega

/-- The fixed points of the ceiling: `u ⊕ v = u` holds exactly when `v = 0`
or `u = ±c` (Theorem 2.5). -/
theorem fixed_points (u v c : Int) (hc : 0 < c) :
    (u + v) * (c * c) = u * (c * c + u * v) ↔ v = 0 ∨ u * u = c * c := by
  constructor
  · intro h
    have h1 : (u + v) * (c * c) = u * (c * c) + v * (c * c) := by rw [Int.add_mul]
    have h2 : u * (c * c + u * v) = u * (c * c) + v * (u * u) := by
      rw [Int.mul_add]
      rw [show u * (u * v) = v * (u * u) by rw [← Int.mul_assoc, Int.mul_comm (u * u) v]]
    rw [h1, h2] at h
    have h3 : v * (c * c) = v * (u * u) := by omega
    have h4 : v * (c * c - u * u) = 0 := by rw [Int.mul_sub]; omega
    rcases Int.mul_eq_zero.mp h4 with hv | hc2
    · exact Or.inl hv
    · exact Or.inr (by omega)
  · intro h
    rcases h with rfl | huc
    · simp
    · have huu : u * u = c * c := huc
      have e1 : u * (u * v) = v * (c * c) := by
        rw [← Int.mul_assoc, huc, Int.mul_comm (c * c) v]
      rw [Int.add_mul, Int.mul_add, e1]

/-- The ceiling absorbs: `c ⊕ v = c` for every `v`. -/
theorem ceiling_absorb (v c : Int) (hc : 0 < c) :
    (c + v) * (c * c) = c * (c * c + c * v) :=
  (fixed_points c v c hc).mpr (Or.inr rfl)

/-- The approach: below the ceiling the addition climbs. -/
theorem ceiling_approach (u v c : Int) (hu : 0 ≤ u) (huc : u < c) (hv : 0 < v) :
    (u + v) * (c * c) ≥ u * (c * c + u * v) := by
  have h := sub_flow u v c
  have hpos : 0 ≤ v * (c * c - u * u) := by
    have hd : 0 < c * c - u * u := by
      rw [← sq_diff]
      exact Int.mul_pos (by omega) (by omega)
    exact Int.mul_nonneg (by omega) (Int.le_of_lt hd)
  omega

/-- The ceiling battery at the registered scale `c = 5`. -/
theorem ceiling_battery :
    (5 + 0) * (5 * 5) = 5 * (5 * 5 + 5 * 0) ∧
    (5 + 1) * (5 * 5) = 5 * (5 * 5 + 5 * 1) ∧
    (-5) * (-5) = 5 * 5 ∧
    (3 + 1) * (5 * 5) ≥ 3 * (5 * 5 + 3 * 1) := by
  decide

/-! ### The torsion: the radius never changes -/

/-- Swapping lemma: `(x·a)² = (x·x)·(a·a)`. -/
theorem mul_sq (x a : Int) : (x * a) * (x * a) = (x * x) * (a * a) := by
  rw [Int.mul_assoc x a (x * a), Int.mul_comm x a,
      ← Int.mul_assoc a a x, Int.mul_comm (a * a) x,
      ← Int.mul_assoc x x (a * a)]

/-- General product-of-products: `(p·a)·(q·b) = (p·q)·(a·b)`. -/
theorem mul_prod2 (p q a b : Int) :
    (p * a) * (q * b) = (p * q) * (a * b) := by
  rw [Int.mul_assoc p a (q * b), ← Int.mul_assoc a q b, Int.mul_comm a q,
      Int.mul_assoc q a b, ← Int.mul_assoc p q (a * b)]

/-- The Brahmagupta identity for the rational rotation `(3+4i)/5`: the norm
`(3x₁−4x₂)² + (4x₁+3x₂)² = 25(x₁² + x₂²)` — all velocity is angular, the
radius never changes (Theorem 2.7: |xbⁿ| = |x|). -/
theorem rot_norm (x1 x2 : Int) :
    (3 * x1 - 4 * x2) * (3 * x1 - 4 * x2) + (4 * x1 + 3 * x2) * (4 * x1 + 3 * x2)
      = 25 * (x1 * x1 + x2 * x2) := by
  have s1 := mul_sq 3 x1
  have s2 := mul_sq 4 x2
  have s3 := mul_sq 3 x2
  have s4 := mul_sq 4 x1
  have p1 := mul_prod2 3 4 x1 x2
  have p2 := mul_prod2 4 3 x1 x2
  rw [sq_sub (3 * x1) (4 * x2), sq_add (4 * x1) (3 * x2), s1, s2, s3, s4, p1, p2,
      Int.mul_add]
  omega

/-- The rotation's square and cube: `(3+4i)² = −7+24i` (norm `625 = 25²`) and
`(3+4i)³ = −117+44i` (norm `15625 = 25³`) — decided. -/
theorem rot_battery :
    3 * 3 - 4 * 4 = -7 ∧ 3 * 4 + 4 * 3 = 24 ∧
    (-7) * (-7) + 24 * 24 = 625 ∧ 25 * 25 = 625 ∧
    (-7) * 3 - 24 * 4 = -117 ∧ (-7) * 4 + 24 * 3 = 44 ∧
    (-117) * (-117) + 44 * 44 = 15625 ∧ 25 * 25 * 25 = 15625 := by
  decide

/-! ### The stabilizer and the closing quadratic -/

/-- S(2) = Φ and S(3) = √5: `(2Φ−1)² = 5` exact in Z[Φ] — the golden
corridor `1/(νS(n))` replaces the BKM's ceiling-less corridor. -/
theorem stabilizer_battery :
    vadd Um PhiInv = Phi ∧
    vmul (V.mk (-1) 2) (V.mk (-1) 2) = V.mk 5 0 ∧
    vsub (vmul Phi Phi) (vmul Psi Psi) = V.mk (-1) 2 := by decide

/-- The squared frontier: `N*² = 4(2+Φ) = 8 + 4Φ`. -/
theorem nstar_sq : vmul (V.mk 4 0) (V.mk 2 1) = V.mk 8 4 := by decide

/-- The discriminant of the closing quadratic: `Δ = 56 − 4Φ`. -/
theorem delta_pair : vsub (V.mk 64 0) (vmul (V.mk 4 0) (V.mk 2 1)) = V.mk 56 (-4) := by
  decide

/-- The ghost recursion's exact algebra: `(x + 1/x)² = x² + 2 + 1/x²` — the
common beat `x_n² − x₀² = 2n + Σ 1/x_k²` of the √(2n) theorem, executed on
the scaled instance `x = 3`: `100 = 81 + 18 + 1`. -/
theorem ghost_step : 100 = 81 + 18 + 1 ∧ 9 * 9 + 18 + 1 = 100 := by
  decide

/-- The declared bridge of the Navier–Stokes layer: the verified cores — the
energy monotonicity, the danger blow-up, the free-branch blow-up, the brake
boundedness, the ceiling fixed points and the torsion norm — carried by
declaration; the verdict "either the line closes, or the velocity holds" is
the author's structural reading and the classical 3D regularity conjecture
stays open in the statute (same pattern as `PvsNP_faithful`). -/
def NavierStokes_faithful : Prop :=
  (∀ k E : Nat, ∀ d : Nat → Int, (∀ i, 0 ≤ d i) → dissipate k E d ≤ (E : Int)) ∧
  (∀ B : Nat, ∃ k, iterSq k 2 > B) ∧
  (∀ B w0 w1 : Nat, 0 < w0 → 0 < w1 → ∃ k, freeFib w0 w1 k > B) ∧
  (∀ B w0 w1 : Nat, w0 ≤ B → w1 ≤ B → ∀ k, brakeFib B w0 w1 k ≤ B)

/-! ### The audit -/

#print axioms energy_step
#print axioms energy_mono
#print axioms energy_battery
#print axioms iterSq_eq
#print axioms two_pow_ge_one
#print axioms two_pow_gt
#print axioms danger_battery
#print axioms danger_blowup
#print axioms free_pos
#print axioms free_branch_escalates
#print axioms free_step2
#print axioms free_dominated
#print axioms free_blowup
#print axioms free_battery
#print axioms brake_bounded
#print axioms sq_add
#print axioms sq_sub
#print axioms sq_diff
#print axioms sub_flow
#print axioms fixed_points
#print axioms ceiling_absorb
#print axioms ceiling_approach
#print axioms ceiling_battery
#print axioms rot_norm
#print axioms rot_battery
#print axioms stabilizer_battery
#print axioms nstar_sq
#print axioms delta_pair
#print axioms ghost_step
#print axioms NavierStokes_faithful

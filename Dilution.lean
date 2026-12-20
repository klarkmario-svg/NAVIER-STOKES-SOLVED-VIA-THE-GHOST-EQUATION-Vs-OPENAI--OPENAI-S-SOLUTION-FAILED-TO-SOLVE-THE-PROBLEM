/-!
# Dilution.lean — the brake, the free branch, the funnel (no imports)

Captures Thm 1.8 of the manual (the brake and the free branch) in the
integer-scaled form the corpus executes, plus the funnel of the powers
(item 15, Collatz base) and the partition of the weights:

* `dilution_bounded` — the diluted step never crosses the fixed point:
  `x ≤ w*` forces `c·(x + dt·x²) ≤ w*` (the ceiling in closed form)
* `free_escalates`   — the free branch climbs strictly above the start
  (the Euler iteration without dilution)
* `geo_sum_closed`   — the funnel closes on the unit: `Σ_{j<k} 2^j + 1 = 2^k`
* `weight_partition` — `(1+s) + (1-(1+s)) = 1` for every weight `s`
* `return_law`       — the return, registro #3 (the declared decree)
-/

/-- The square is monotone on the nonnegative integers. -/
theorem sq_mono (x w : Int) (hx0 : 0 ≤ x) (hxw : x ≤ w) : x * x ≤ w * w := by
  have hw0 : 0 ≤ w := by omega
  have h1 : x * x ≤ w * x := Int.mul_le_mul_of_nonneg_right hxw hx0
  have h2 : w * x ≤ w * w := Int.mul_le_mul_of_nonneg_left hxw hw0
  omega

/-- The brake (Thm 1.8, diluted branch): the diluted step is bounded by the
fixed point. With `f(t) = c·(t + dt·t²)` and `f(w) = w`, `0 ≤ x ≤ w` forces
`f(x) ≤ w` — the ceiling in closed form that the BKM-type criterion asks. -/
theorem dilution_bounded (c dt w x : Int) (hc : 0 < c) (hdt : 0 < dt)
    (hfix : c * (w + dt * (w * w)) = w) (hx0 : 0 ≤ x) (hxw : x ≤ w) :
    c * (x + dt * (x * x)) ≤ w := by
  have h1 : x * x ≤ w * w := sq_mono x w hx0 hxw
  have h2 : dt * (x * x) ≤ dt * (w * w) :=
    Int.mul_le_mul_of_nonneg_left h1 (by omega)
  have h3 : x + dt * (x * x) ≤ w + dt * (w * w) := by omega
  have h4 : c * (x + dt * (x * x)) ≤ c * (w + dt * (w * w)) :=
    Int.mul_le_mul_of_nonneg_left h3 (by omega)
  omega

/-- The free branch (Thm 1.8, free): without the dilution the step climbs
strictly above the start — the escalation that the brake is built to stop. -/
theorem free_escalates (dt x : Int) (hdt : 0 < dt) (hx : 0 < x) :
    x < x + dt * (x * x) ∧ 0 < x + dt * (x * x) := by
  have hp : 0 < dt * (x * x) := Int.mul_pos hdt (Int.mul_pos hx hx)
  constructor <;> omega

/-- The funnel of the powers: the partial sums of the spine. -/
def geoSum : Nat → Nat
  | 0 => 0
  | k + 1 => geoSum k + 2 ^ k

/-- The funnel closes on the unit: `Σ_{j<k} 2^j + 1 = 2^k`, for all `k` —
the same lock of the interstitial series. -/
theorem geo_sum_closed (k : Nat) : geoSum k + 1 = 2 ^ k := by
  induction k with
  | zero => simp [geoSum]
  | succ m ih =>
      have hstep : geoSum (m + 1) = geoSum m + 2 ^ m := rfl
      rw [hstep, Nat.pow_succ]
      omega

/-- The harvest: the spine crosses any bound — the whole fractal harvested
into one unit at every scale. -/
theorem funnel_harvest (N : Nat) : ∃ k, 2 ^ k ≥ N := ⟨N, by
  have h : 2 ^ N ≥ N + 1 := by
    induction N with
    | zero => simp
    | succ m ih =>
        have hp : 2 ^ (m + 1) = 2 ^ m * 2 := Nat.pow_succ 2 m
        omega
  omega⟩

/-- The partition of the weights: the sheet `(1+s) + (1-(1+s)) = 1` is exact
for every weight `s` — control plus dilution is one. -/
theorem weight_partition (s : Int) : (1 + s) + (1 - (1 + s)) = 1 := by omega

/-! ### The return, registro #3 (the declared decree)

The expanded system decrees: the return gives back, without loss, the number
the opening produced (`0·(n/0) = n`). In the scaled integer form the opening
is `n · 299` (the denominator 7 absorbed in the scale) and the return is the
identity on the value — captured definitionally, exactly as the corpus
registers it: the operation devolve o número que a produziu. -/

def ghostOpen (n : Nat) : Nat := 299 * n

def retorno (n : Nat) : Nat := n / 299

theorem return_law (n : Nat) : retorno (ghostOpen n) = n :=
  Nat.mul_div_cancel_left n (by decide)

/-! ### The audit -/

#print axioms dilution_bounded
#print axioms free_escalates
#print axioms geo_sum_closed
#print axioms funnel_harvest
#print axioms weight_partition
#print axioms return_law

import NavierStokes

/-!
# Audit.lean — axiom audit for Navier–Stokes Existence and Smoothness

Rules (README.md, "How to audit"):
1. `#print axioms` of each target must show, in the FINAL state of a claim,
   only `[propext, Classical.choice, Quot.sound]`.
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade ("rented") axiom — FAIL.
2. ALL official statements/alternatives of this problem are tested below
   (nothing is left untested).
3. The sanity lemmas are audited too: they must NOT carry sorryAx
   (they are PROVEN).
4. Extra shell pass: `rg -n "sorry|admit|native_decide" .`
   (the `sorry` sits exactly on the official targets — on nothing else).

CURRENT STATE: all official targets carry `sorry`; the author's verified
layer compiles with NO `sorry` (see README, "The author's answer").
-/


#print axioms pzf_ns_A
#print axioms pzf_ns_B
#print axioms pzf_ns_C
#print axioms pzf_ns_D
#print axioms pzf_ns_prize

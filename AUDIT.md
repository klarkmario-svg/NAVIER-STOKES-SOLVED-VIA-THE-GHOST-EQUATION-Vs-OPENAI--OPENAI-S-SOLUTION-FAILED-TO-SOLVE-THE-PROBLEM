# AUDIT — pzf_navierstokes (fresh build, this folder, Lean 4.14.0 core)

- modules built: 4 — Build completed successfully
- axiom audit: **15 declarations axiom-free / 34 standard-only**
  (`[propext, Classical.choice, Quot.sound]`) — zero `sorryAx`
- compiled batteries: 0 (diffed byte-for-byte by run_verify.sh)
- harness footprints: 12 axiom-free / 11 standard-only
  (23 re-checked declarations across 2 clusters)
- release integrity: MANIFEST.sha256 over all theory/test files
- source guard: no `sorry`, no `admit`, no own `axiom`, no `native_decide`

## Verbatim axiom listing (the fresh build log)

```
info: ././././PhiZero.lean:117:0: 'torre_congela' does not depend on any axioms
info: ././././PhiZero.lean:118:0: 'medir_um_e_medir_todos' does not depend on any axioms
info: ././././PhiZero.lean:119:0: 'modo_iguala_decider_e_verificador' does not depend on any axioms
info: ././././PhiZero.lean:120:0: 'damping' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:92:0: 'dilution_bounded' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:93:0: 'free_escalates' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:94:0: 'geo_sum_closed' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:95:0: 'funnel_harvest' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:96:0: 'weight_partition' depends on axioms: [propext, Quot.sound]
info: ././././Dilution.lean:97:0: 'return_law' depends on axioms: [propext]
info: ././././GhostRing.lean:435:0: 'ghost_open' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:436:0: 'sq_eq_five_mul_self' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:437:0: 'mul_eq_zero' depends on axioms: [propext]
info: ././././GhostRing.lean:438:0: 'phi_pow' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:439:0: 'golden_damping_pair' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:440:0: 'twelve_products' does not depend on any axioms
info: ././././GhostRing.lean:441:0: 'quad_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:442:0: 'quad_roots' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:443:0: 'unique_positive' depends on axioms: [propext]
info: ././././NavierStokes.lean:366:0: 'energy_step' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:367:0: 'energy_mono' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:368:0: 'energy_battery' does not depend on any axioms
info: ././././NavierStokes.lean:369:0: 'iterSq_eq' does not depend on any axioms
info: ././././NavierStokes.lean:370:0: 'two_pow_ge_one' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:371:0: 'two_pow_gt' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:372:0: 'danger_battery' does not depend on any axioms
info: ././././NavierStokes.lean:373:0: 'danger_blowup' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:374:0: 'free_pos' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:375:0: 'free_branch_escalates' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:376:0: 'free_step2' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:377:0: 'free_dominated' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././NavierStokes.lean:378:0: 'free_blowup' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:379:0: 'free_battery' does not depend on any axioms
info: ././././NavierStokes.lean:380:0: 'brake_bounded' depends on axioms: [propext]
info: ././././NavierStokes.lean:381:0: 'sq_add' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:382:0: 'sq_sub' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:383:0: 'sq_diff' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:384:0: 'sub_flow' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:385:0: 'fixed_points' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:386:0: 'ceiling_absorb' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:387:0: 'ceiling_approach' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:388:0: 'ceiling_battery' does not depend on any axioms
info: ././././NavierStokes.lean:389:0: 'rot_norm' depends on axioms: [propext, Quot.sound]
info: ././././NavierStokes.lean:390:0: 'rot_battery' does not depend on any axioms
info: ././././NavierStokes.lean:391:0: 'stabilizer_battery' does not depend on any axioms
info: ././././NavierStokes.lean:392:0: 'nstar_sq' does not depend on any axioms
info: ././././NavierStokes.lean:393:0: 'delta_pair' does not depend on any axioms
info: ././././NavierStokes.lean:394:0: 'ghost_step' does not depend on any axioms
info: ././././NavierStokes.lean:395:0: 'NavierStokes_faithful' does not depend on any axioms
```

## Compiled batteries (registered results)



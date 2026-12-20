import Lake
open Lake DSL

package «pzf_navierstokes» where
  leanOptions := #[]

@[default_target]
lean_lib «PZF» where
  roots := #[`GhostRing, `PhiZero, `Dilution, `NavierStokes]

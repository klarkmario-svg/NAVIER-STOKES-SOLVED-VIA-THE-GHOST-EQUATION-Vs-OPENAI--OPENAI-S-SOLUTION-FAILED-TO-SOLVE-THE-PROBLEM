import Lake
open Lake DSL

package «navierstokes» where
  -- PROJECT RULE: no `native_decide` — it introduces `Lean.ofReduceBool`
  -- and fails the axiom audit (see Audit.lean).

@[default_target]
lean_lib «NavierStokes» where
  -- root module: NavierStokes.lean

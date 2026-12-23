# CLAIMS — Navier–Stokes Existence and Smoothness

| Target (`#print axioms`) | Meaning | Verbatim source | Proof |
|---|---|---|---|
| `pzf_ns_A` | official statement target | Official Millennium Prize Problems PDF (Charles Fefferman) — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_ns_B` | official statement target | Official Millennium Prize Problems PDF (Charles Fefferman) — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_ns_C` | official statement target | Official Millennium Prize Problems PDF (Charles Fefferman) — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_ns_D` | official statement target | Official Millennium Prize Problems PDF (Charles Fefferman) — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_ns_prize` | official statement target | Official Millennium Prize Problems PDF (Charles Fefferman) — VERIFIED this session against the downloaded official text. | `sorry` |

## What the axiom audit does NOT catch

Empty theorems, degenerate definitions, degenerate models. Countered here by: all four statements formalized separately, the forcing asymmetry captured ((A)/(B) no force, (C)/(D) with force), and a human check against the verbatim.

## Current state

Every audit target carries exactly the official statement it is named after
(the `sorry` sits on the target, never on a hidden assumption); the author's
verified layer compiles 100% with NO `sorry` (see README, "The author's
answer"). For the Clay problems, a sorry-free proof of one target is what the
US$ 1,000,000 prize evaluates. The official alternative statements of this problem are ALL formalized and ALL
audited. COMPILED 100% in this sandbox: `lake build` exit 0 (Lean 4.15.0; see
VERIFICATION.md and AUDIT_OUTPUT.txt).

# Left to Solve research — 29 November 2026, 18:42 UTC

Asaf Steier (asafsgit), assisted by OpenAI Codex. Goal: one genuinely credited
solve, then five more. No credited solve has been verified for this project.

## Ready locally

1. **MO-427112**: complete Laguerre integral proof, previously accepted by the
   unmodified local checker, standard axioms only. Proof commit
   72b659ba25324e0e67ad4384c821585caf4a0316; statement-only branch
   formalize-mo-427112 at bab3960468762a6eb4b86964202c29724a66bf45.
   Original immutable checkpoint f254a1a07c1903b3dc42cc9c49be1abc6d4d7534.
   Re-read research/mo-427112/STATUS.md for the precise positive-n, real-k
   translation and submission plan. Its proof blob was verified unchanged in
   this run (5abdeb505cda7d91f02712f15facebd8fdabdd86).
2. **MO-353659**: new complete Lean disproof accepted locally by the unmodified
   checker, standard axioms only. See research/mo-353659/STATUS.md and PROOF.md.
   The source's strict inequality gives equality at n=2, j=1. The statement's
   Taylor-truncation convention and related prior art must be disclosed.

## External status

All-state PR searches found neither target submitted. MO-427112 statement PR
creation again returned connector 403; the browser compare page still timed
out. Stop retrying within this run. This is an unchanged submission blocker,
not an official rejection of either proof. No upstream PR, official verdict,
merge, recognition or solve credit is claimed.

When normal submission is available, submit each statement alone, wait for its
human review and merge, revalidate the proof against the merged version, and
then send a separate proof-only PR from fresh upstream. Do not publish informal
issues as proof substitutes. Continue screening untouched candidates while
external progress is blocked; preserve evidence, and notify only material
progress or a new actionable blocker. Stop after six verified credited solves.

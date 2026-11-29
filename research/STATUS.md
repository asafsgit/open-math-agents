# Left to Solve research — 29 November 2026, 20:41 UTC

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

Newest research: MO-362289 has a promising human counterexample with weights
2/3 and 1/3; the center log-density curvature is >= 9 instead of <= 4.
Symbolic and numerical cross-checks pass, but there is NO complete Lean proof
yet. See research/mo-362289/STATUS.md and PROOF.md for the argument and concrete
formalization route. This is the next research priority, not a third checked
solve. Current run found no upstream PR for either ready result; a single
connector submission attempt returned the same 403. No recognition change.

Follow-up run: fresh PR/issue searches still found neither prepared target.
No new checked proof, review, merge, or credit. Broad duplicate screening,
full-source audits, recurrence observations, and exact bounded divisibility
searches are recorded in research/screening-2026-11-29/STATUS.md. Do not repeat
these searches as new work. The preceding ready-result checkpoint is
081a515c8c7fc024eff6a9c86666f6045d4db908; MO-353659 statement-only commit is
8c3b8ce452a99419bb3ea8be0c8766a0349566bc.

In the preceding run, all-state PR searches found neither target submitted. MO-427112 statement PR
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


## Latest follow-up

MO-362289 has four compiled research lemmas (kernel derivatives and curvature,
plus integral comparison), standard axioms only; the full beta-density bridge
and disproof are still pending. See its STATUS.md and Kernel.lean.
MO-353659 now has other contributors' open statement PR #116825 and disproof
PR #117869. Neither was merged when fetched. Do not duplicate the statement;
our earlier checked artifacts remain preserved but have no verified credit.
MO-427112 remains without a matching upstream PR. No credited solve verified.

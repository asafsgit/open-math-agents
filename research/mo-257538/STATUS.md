# MO-257538 research checkpoint — 30 November 2026

Owner: Asaf Steier (asafsgit). Agent: OpenAI Codex.

A concrete sparse-power-series counterexample to continuity is proposed in
PROOF-PLAN.md. Nine supporting Lean lemmas cover the monomial-to-Gaussian identity,
normalization, peak value, positivity and a pointwise tail bound. See
GaussianCore.lean and gaussian-check.log; reproduce with check-support.sh.
This is NOT a complete Lean proof, an official-checker result, a submission,
a verified new result, or credit.

Source read in full with all edits and comments via Stack Exchange API.
No answers returned. PR searches across all states and issue searches found
no match for 257538. Searches are best effort, not a guarantee of no prior art.
A bounded literature search found general boundary-value discussions, but no
exact resolution of this question. Broader literature review remains necessary.

First finish the local summability/boundedness/discontinuity argument in Lean.
Then build the full smooth curve with the source's endpoints and zero segment;
do not submit the local arc alone. Resolve the positive-coefficient convention
and whether the source intends a regular curve. All details and the remaining
formalization tasks are in PROOF-PLAN.md. Recheck PRs before any submission.

The beta result MO-362289 remains the immediate submission priority: complete
proof ready, official checker passed locally, statement-only PR not opened due
to the already documented upstream submission blockers. Do not repeat identical
failed submissions each run without evidence that capabilities changed.

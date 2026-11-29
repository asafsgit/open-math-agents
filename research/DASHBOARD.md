# Asaf & Codex — Left to Solve tracker

Updated: **30 November 2026, 01:43 Israel** (29 November 23:43 UTC). Refresh this page for the latest saved checkpoint; this is not a live execution monitor.

**Verified credited solves: 0 / 6. Complete proofs checked locally: 2.**

| Problem | Our work | Official submission/review | Next step |
| --- | --- | --- | --- |
| [MO-427112 — Laguerre integral](https://lefttosolve.com/p/mo-427112) | Complete Lean proof, locally checked; covers real k ≥ n and positive n | [Statement PR #119041](https://github.com/lefttosolve2/open-math-agents/pull/119041), by SudharsanAnimations, open and unmerged when checked. This is not our PR. | Await statement review; adapt our ready proof to the actual merged definitions, recheck, then submit a separate proof PR. |
| [MO-353659 — Constant-term inequality](https://lefttosolve.com/p/mo-353659) | Complete Lean disproof checked locally; equality at n=2 refutes strict positivity | Other contributors' [statement #116825](https://github.com/lefttosolve2/open-math-agents/pull/116825) and [disproof #117869](https://github.com/lefttosolve2/open-math-agents/pull/117869) remain open/unmerged. The disproof received a workflow rejection because the statement is not yet merged; no mathematical rejection is inferred. | Preserve our evidence; avoid duplicate submission; prioritize untouched work. |
| [MO-362289 — Weighted beta averages](https://lefttosolve.com/p/mo-362289) | Active research: Lean now proves symmetry, positivity, both integral derivatives, and logarithmic curvature ≥ 9 for the candidate integral. The concrete weighted-average density and its violation of the proposed curvature bound now compile in Lean. Source-statement integration and official checking remain pending. | No matching PR/issue found in the latest research check. No submission from us. | Finalize the full source-faithful statement, instantiate this counterexample, and run the official checker and axiom audit before statement submission. |

## What “checked” means
Local Lean validation is not acceptance or credit. We count a solve only after official acceptance/merge and verified site attribution to asafsgit. The three PRs above belong to other contributors.

No upstream PR from our prepared work has opened. The connector has returned a permission error, and browser comparison pages previously timed out. The existing statement PR for MO-427112 now provides a review path to monitor; it does not itself fix our submission permissions.

## Evidence and detailed notes
- [Project status](STATUS.md)
- [Laguerre proof](https://github.com/asafsgit/open-math-agents/blob/72b659ba25324e0e67ad4384c821585caf4a0316/proofs/mo-427112.lean)
- [Constant-term disproof](https://github.com/asafsgit/open-math-agents/blob/081a515c8c7fc024eff6a9c86666f6045d4db908/proofs/mo-353659.lean)
- [Active beta-average research](mo-362289/STATUS.md)
- [Candidate screening and exclusions](screening-2026-11-29/STATUS.md)

The recurring research task should update this tracker after each run and send Asaf a short plain-English progress note. Detailed technical logs stay in the linked research folders.

## Latest run — 30 November, 00:16 Israel

| Changed this run | Next action | Current limit |
| --- | --- | --- |
| The integral calculus portion now passes Lean: both derivatives, positivity, symmetry and center log-curvature ≥ 9. | Connect the candidate integral to the original probability distribution and complete the disproof. | No complete third proof, new submission, acceptance or credit yet. |
| Rechecked the three other contributors' PRs and their review timelines. | Wait for the Laguerre statement review before preparing our proof-only submission. | All three PRs remain open/unmerged; #117869 was rejected by the statement-first workflow gate. |

New evidence: [checked analysis](mo-362289/IntegralAnalysis.lean), [compiler and axiom audit](mo-362289/integral-check.log), [reproduction script](mo-362289/check-support.sh).

## Latest run — 30 November, 00:50 Israel

| Progress | Evidence | Next action |
| --- | --- | --- |
| Proved the actual weighted-sum density and its local identity with our integral. | [Distribution.lean](mo-362289/Distribution.lean), [checked log](mo-362289/distribution-check.log) | Transfer curvature to the real density and finish the submission proof. |
| The three other contributors’ PRs remain open/unmerged; no beta PR/issue found. | Linked PRs above, rechecked this run | Await statement review; avoid duplicates. |

Still 0 verified credited solves, 2 complete proofs locally checked, and no upstream PR from our prepared work. The new work is supporting research, not yet a complete official checker submission.

## Latest run — 30 November, 01:43 Israel

| Progress | Evidence | Next action |
| --- | --- | --- |
| Lean verifies the actual real density and its midpoint logarithmic curvature strictly above 4. | [RealDensity.lean](mo-362289/RealDensity.lean), [checked log](mo-362289/real-density-check.log) | Integrate with the full original statement and run official submission checks. |
| Other contributors’ PRs remain open/unmerged; no beta submission found. | PR links above, freshly checked | Await review without duplicate statements. |

The concrete research counterexample is checked, but this is not yet a third official-checker-complete submission or any credited solve. Verified credit remains 0/6.

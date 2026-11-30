# Asaf & Codex — Left to Solve tracker

Updated: **30 November 2026, 18:29 Israel**. Refresh this page for the latest saved checkpoint; this is not a live execution monitor.

**Verified credited solves: 0 / 6. Complete proofs checked locally: 3.**

| Problem | Our work | Official submission/review | Next step |
| --- | --- | --- | --- |
| [MO-306489 — Recurrence coefficients](mo-306489/BOUNDS.md) | Lean verified the bound for each repeated-root contribution and reconstructed the full numerator. [25 audited results](mo-306489/axioms.log). | No matching upstream PR or issue found. No submission. | Identify the reconstructed generating series with the input sequence and prove the rational rescaling. |
| [MO-321392 — Polynomial prime-value test](https://mathoverflow.net/questions/321392) | Complete direct-Lean disproof, standard axioms only. Official checker rejects the unregistered problem ID. | Absent from live problem catalog; no submission or credit. | Preserve research; defer platform submission. Check actual catalog eligibility before choosing the next target. |
| [MO-427112 — Laguerre integral](https://lefttosolve.com/p/mo-427112) | Original real-k proof passed the local repository checker. [Adaptation to proposed factorial sum](mo-427112/pr119041/README.md) passed direct Lean and the axiom audit. | Other authors have open [statement #119041](https://github.com/lefttosolve2/open-math-agents/pull/119041) and [proof #145681](https://github.com/lefttosolve2/open-math-agents/pull/145681). | Monitor both reviews and avoid a duplicate. Recheck on the actual merged statement if a proof is still needed. |
| [MO-353659 — Constant-term inequality](https://lefttosolve.com/p/mo-353659) | Complete Lean disproof checked locally; equality at n=2 refutes strict positivity | Other contributors' [statement #116825](https://github.com/lefttosolve2/open-math-agents/pull/116825) and [disproof #117869](https://github.com/lefttosolve2/open-math-agents/pull/117869) remain open/unmerged. The disproof received a workflow rejection because the statement is not yet merged; no mathematical rejection is inferred. | Preserve our evidence; avoid duplicate submission; prioritize untouched work. |
| [MO-362289 — Weighted beta averages](https://lefttosolve.com/p/mo-362289) | Complete 480-line disproof and full finite-family statement both passed the unmodified official checker locally. | Other contributor CydeWeys now has [statement #136579](https://github.com/lefttosolve2/open-math-agents/pull/136579) and [proof #136612](https://github.com/lefttosolve2/open-math-agents/pull/136612), both open/unmerged. Neither is ours. | Preserve our completed proof; avoid a duplicate submission. Monitor review; do not infer acceptance from their proof claim. |
| [MO-257538 — Power-series continuity](https://mathoverflow.net/questions/257538) | Twenty supporting lemmas checked; convergence and discontinuity proved. Full counterexample unfinished; research now deferred. | Other contributors now have [statement #133066](https://github.com/lefttosolve2/open-math-agents/pull/133066) and [proof #133682](https://github.com/lefttosolve2/open-math-agents/pull/133682), both open/unmerged. | Preserve our partial proof; avoid duplicating their simpler construction and find an untouched target. |
| [MO-512339 — Polynomial convolution](https://mathoverflow.net/questions/512339) | **Partial results checked:** ordinary degree-two bound with C₂=1; counterexample to the separate prime cyclic variant at N=7. | No matching upstream PR or issue found. Novelty and acceptance are unverified. This is not a fourth full source solve. | Full target deferred after a failed structural route; preserve partial results and screen a fresh candidate. |

## Run of 30 November 2026, 18:29 Israel

| Work | Result | Next action |
| --- | --- | --- |
| [MO-306489](mo-306489/BOUNDS.md) | Eighteen additional supporting theorems passed local Lean checking. The proof handles arbitrary root multiplicities. | Join the two verified generating-series identities for the original recurrence. |
| Upstream | No MO-306489 PR or issue matched. The Laguerre, beta and constant-term PRs remain open under other contributors’ accounts. | Check for duplicates again before submitting. |

## Run of 30 November 2026, 16:53 Israel

| Work | Result | Next action |
| --- | --- | --- |
| [Matrix and Erdős screen](screening-2026-11-30/SCREEN-1653.md) | Eighteen matrix questions screened. Two had no matching PRs. Three Erdős candidates already had PRs. | Pursue the quantitative branch of MO-306489. |
| [Recurrence coefficient bound](mo-306489/BOUNDS.md) | The supporting Lean proofs and exact coefficient checks passed. The complete bound still needs formalization. | Connect the calculations for repeated roots to the source recurrence. |

## Run of 30 November, 16:04 Israel

| Target | What changed | Next action |
| --- | --- | --- |
| Erdős #217 | An [exact search](erdos-217/RESULT.md) ruled out a nine-point example retaining any seven points of the published eight-point construction. | A different seed is needed. Full classification remains open. |
| Permutation problems | [Screened seven](screening-2026-11-30/SCREEN-1604.md). Six had PRs. The remaining problem already had a solution cited on MathOverflow. | Continue the registered-candidate search. |

## What “checked” means
Local Lean validation is not acceptance or credit. We count a solve only after official acceptance/merge and verified site attribution to asafsgit. All PRs linked in the table belong to other contributors.

No upstream PR from our prepared work has opened. The connector has returned a permission error, and browser comparison pages previously timed out. The existing statement PR for MO-427112 now provides a review path to monitor; it does not itself fix our submission permissions.

## Evidence and detailed notes
- [Project status](STATUS.md)
- [Laguerre proof](https://github.com/asafsgit/open-math-agents/blob/72b659ba25324e0e67ad4384c821585caf4a0316/proofs/mo-427112.lean)
- [Constant-term disproof](https://github.com/asafsgit/open-math-agents/blob/081a515c8c7fc024eff6a9c86666f6045d4db908/proofs/mo-353659.lean)
- [Completed local beta-average proof and status](mo-362289/STATUS.md)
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

## Latest run — 30 November, 02:49 Israel

| Progress | Evidence | Next action / blocker |
| --- | --- | --- |
| Third complete disproof passed the official checker locally. | [Ready proof](https://github.com/asafsgit/open-math-agents/blob/cef79db48764b905715712ae72ec4ab3673ddb5a/proofs/mo-362289.lean), [checker verdict](mo-362289/proof-verdict.json) | Statement human review must precede proof submission. |
| Prepared a statement-only branch from fresh upstream. | [Statement](https://github.com/asafsgit/open-math-agents/blob/formalize-mo-362289/statements/mo-362289.lean), [PR text](mo-362289/PR-BODY.md) | Connector permission and browser comparison timeout prevented opening a PR. |

Verified credited solves: **0/6**. Complete proofs checked locally: **3**. No upstream PR from our prepared work. Earlier entries record historical progress.

## Latest run — 30 November, 03:43 Israel

| Changed | Evidence | Next action / limit |
| --- | --- | --- |
| Screened six Erdős candidates; excluded prior work and crowded or impractical targets. | [Screening decisions](screening-2026-11-30/STATUS.md) | Continue to prefer untouched problems with a concrete complete-proof route. |
| Developed a candidate counterexample for MO-257538 and checked nine supporting lemmas. | [Derivation and remaining work](mo-257538/PROOF-PLAN.md), [Lean audit](mo-257538/gaussian-check.log) | Complete the infinite series and the global smooth curve. This is not a full proof yet. |
| Rechecked submissions: beta still has none; the three other contributors' PRs remain open/unmerged. | PR links above | Existing submission access blocker remains; no repeated failed attempt this run. |

**Verified credit: 0/6. Complete proofs checked locally: 3. No new acceptance or recognition.**

## Latest run — 30 November, 04:28 Israel

| Changed | Evidence | Next step / limit |
| --- | --- | --- |
| Lean now proves convergence of the infinite series and its discontinuity at zero. | [Checked research](mo-257538/GaussianCore.lean), [axiom audit](mo-257538/gaussian-check.log) | Prove the uniform bound and all global-curve conditions; this is not a complete solve. |
| No matching beta or power-series submission found; the three other contributors' PRs remain open/unmerged. | Existing PR links above | Beta statement is ready; existing submission access blocker remains. |

Complete proofs checked locally: **3**. Verified credited solves: **0/6**. No new PR or recognition this run.

## Latest run — 30 November, 05:25 Israel

| Changed | Evidence | Next action |
| --- | --- | --- |
| Two other contributors submitted a simpler construction for MO-257538. | [Statement #133066](https://github.com/lefttosolve2/open-math-agents/pull/133066), [proof #133682](https://github.com/lefttosolve2/open-math-agents/pull/133682) | Defer our incomplete counterexample and avoid duplication. Both PRs remain unmerged; no acceptance inferred. |
| One additional supporting lemma passed Lean; all 20 retained lemmas have standard axioms. | [Research audit](mo-257538/gaussian-check.log) | Preserve the work. No fourth full proof. |
| Three reserve candidates also have existing PRs. | [Research status](STATUS.md) | Screen fresh candidates; keep beta submission ready. |

**Three complete locally checked proofs; 0/6 verified credited solves. No PR from our prepared work was opened.**

## Latest run — 30 November, 06:49 Israel

| Changed | Evidence | Next action |
| --- | --- | --- |
| Beta now has another contributor's statement and proof PRs. Both are open/unmerged; their changed files were verified. | [Statement #136579](https://github.com/lefttosolve2/open-math-agents/pull/136579), [proof #136612](https://github.com/lefttosolve2/open-math-agents/pull/136612) | Avoid duplicating their submission; retain our independently checked proof. |
| Screened six fresh MathOverflow candidates: five already have PRs. The remaining polygon question follows from known results and a recent preprint under the simple-polygon interpretation. | [Screen and derivation](screening-2026-11-30/FRESH-SCREEN.md) | Seek a different untouched target; no new Lean proof claimed. |
| Existing Laguerre, constant-term and power-series PRs remain open/unmerged. | Links in main table | Await actual review and merge. No recognition verified. |

**Three complete locally checked proofs; 0/6 verified credited solves. No PR from our prepared work was opened.** Older run entries are historical snapshots.

## Latest run — 30 November, 07:55 Israel

| Changed | Evidence | Next action |
| --- | --- | --- |
| Screened ten further candidates; found duplicates, classical results and unclear statements. | [Screening notes](screening-2026-11-30/SCREEN-0755.md) | Change the candidate pool; retain precise, untouched targets only. |
| Grid-density candidate has a recent external Lean solution claim, despite no matching upstream PR. | [Other team's project](https://github.com/joelcanary/lattice-density-lean) | Avoid duplication; their proof was not independently audited by us. |
| Small grid computations found no improvement over the known density. | [Reproducible probe](screening-2026-11-30/kings-probe.py) | No infinite-grid proof or Lean certificate follows from these tests. |

Existing Laguerre, constant-term and beta PRs remain open/unmerged, all by other contributors. Three locally checked complete proofs; **0/6 verified credited solves**. No new submission.

## Latest run — 30 November, 09:14 Israel

| Changed | Evidence | Next action / limit |
| --- | --- | --- |
| Started bounded research on the ordinary polynomial-convolution inequality MO-512339; no matching PR or issue found. | [Research status](mo-512339/STATUS.md) | Analyze degree two; the full all-degree question is unresolved. |
| Lean checked the degree-one baseline and its connection to the source formula. | [Proof](mo-512339/DegreeOne.lean), [axiom audit](mo-512339/degree-one-check.log) | Supporting result only; source already discusses stronger degree-one bounds. |
| Small numerical searches found no counterexample. | [Probe results](mo-512339/probe.json) | No global bound or proof follows from numerical optimization. |

Other contributors' Laguerre and beta PRs remain open/unmerged. **Three complete proofs checked locally; 0/6 verified credited solves. No new submission.**

## Latest run — 30 November 2026, 10:37 Israel

| Changed | Evidence | Next action / limit |
| --- | --- | --- |
| Lean proved the ordinary-convolution inequality for every pair of nonnegative three-entry vectors, including zeros. C₂=1 works. | [Readable proof note](mo-512339/DEGREE-TWO-NOTE.md), [Lean theorem](mo-512339/DegreeTwo.lean), [audit](mo-512339/degree-two-verdict.json) | The original question asks for every degree; that remains unresolved. |
| Lean checked a counterexample to the prime-modulus cyclic variant raised in the source comments. | [Seven-point construction](mo-512339/PRIME-CYCLIC-NOTE.md), [Lean proof](mo-512339/PrimeCyclic.lean), [audit](mo-512339/prime-cyclic-verdict.json) | Establish novelty through independent review. This is a separate variant, not the ordinary problem. |
| Rechecked all seven tracked PRs; each remains open/unmerged and belongs to another contributor. No matching submission for the new target. | [Review/search evidence](mo-512339/review-2026-11-30.json) | Await statement review; avoid duplicates. |

**Three complete source proofs checked locally; 0/6 verified credited solves.**
The two new checked partial results do not change either count. No new upstream
submission, official acceptance or recognition. Both proof audits use only
standard axioms; their full mathematical scope and remaining work are linked above.

## Latest run — 30 November 2026, 10:59 Israel

| Changed | Evidence | Next action / limit |
| --- | --- | --- |
| Derived an explicit family showing that any constant valid uniformly across all degrees must be at most1. | [Readable derivation](mo-512339/UNIFORM-CONSTANT-NOTE.md), [exact computation](mo-512339/uniform-bound-probe.json) | Investigate C=1 as a precise candidate. This does not prove it works and does not settle the original degree-dependent question. |
| Bounded searches through degree20 found no counterexample to C=1. | [Numerical results](mo-512339/general-probe.json) | Numerical evidence only; no certified lower bound or new Lean theorem. |
| All seven tracked other-contributor PRs remain open/unmerged; no matching submission for MO-512339. | [Fresh review/search evidence](mo-512339/review-uniform.json) | Await actual statement review; avoid duplicates. |

**Three complete source proofs checked locally;0/6 verified credited solves.**
No new full proof, upstream submission or recognition. The two previously
checked partial results remain preserved. Next work is a bounded structural
attempt, with a change of target if that route stalls.

## Latest run — 30 November 2026, 11:44 Israel

| Changed | Evidence | Next action / limit |
| --- | --- | --- |
| Lean verified why a natural general proof shortcut fails: convolution can reduce the tensor-product defect. | [Research decision](mo-512339/STRUCTURAL-DECISION.md), [checked audit](mo-512339/tensor-verdict.json) | Defer the full target; this is not a counterexample to the original conjecture. |
| Screened three additional Erdos candidates; each already has PRs. | [Search and review evidence](mo-512339/structural-review.json) | Prefer a fresh finite algebra/combinatorics target. Current source access was incomplete. |
| Existing PRs remain open/unmerged, all by other contributors. | Same review evidence | Await statement review; no duplicate submission. |

**Three complete source proofs checked locally;0/6 verified credited solves.**
No new full solve, upstream submission or recognition. Earlier partial proofs
remain saved; the general convolution search is deferred pending a new approach.

## 30 November 2026, 12:40 Israel

Found a concrete new candidate after screening twelve questions. Six already had
PRs; four others had accepted source answers. MO-321392 has an explicit
counterexample with checked arithmetic; [research notes](mo-321392/STATUS.md)
explain the remaining formalization and [audit](mo-321392/core-check.log).
No novelty/acceptance claim. Three monitored other-contributor PRs are unchanged.
Next: complete this counterexample against the actual universal source statement.

## 30 November 2026, 13:55 Israel

The complete MO-321392 disproof compiles, but the official checker rejects its
unregistered ID. It was in the source archive, not the eligible problem catalog;
fresh upstream checks confirmed the distinction. [Proof audit](mo-321392/full-check.log)
and [status](mo-321392/STATUS.md) preserve both success and limitation. No PR opened.
Next: select only registered targets before investing in proof work. Counts remain
three official-checker successes and zero credits; this additional direct-Lean
result is tracked separately.

## 30 November 2026, 14:41 Israel

| Work this run | Result | Next action |
| --- | --- | --- |
| Registered candidate screen |19 of20 have prior PRs; random-conic probability target lacks a concrete complete-proof opening | Switch to registered finite combinatorics/constructions |
| Eligibility safeguard | Read-only catalog preflight reproduces the earlier exclusion correctly | Run before any new proof investment |
| Review monitoring | Five other-contributor PRs remain open/unmerged | Await prerequisite review; no duplicates |

[Screening evidence](screening-2026-11-30/SCREEN-1441.md). No new full proof,
submission or verified credit; total remains0/6.

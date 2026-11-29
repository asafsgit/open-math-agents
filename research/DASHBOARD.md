# Asaf & Codex — Left to Solve tracker

Updated: 29 November 2026. Refresh this page for the latest saved checkpoint; this is not a live execution monitor.

**Verified credited solves: 0 / 6. Complete proofs checked locally: 2.**

| Problem | Our work | Official submission/review | Next step |
| --- | --- | --- | --- |
| [MO-427112 — Laguerre integral](https://lefttosolve.com/p/mo-427112) | Complete Lean proof, locally checked; covers real k ≥ n and positive n | [Statement PR #119041](https://github.com/lefttosolve2/open-math-agents/pull/119041), by SudharsanAnimations, open and unmerged when checked. This is not our PR. | Await statement review; adapt our ready proof to the actual merged definitions, recheck, then submit a separate proof PR. |
| [MO-353659 — Constant-term inequality](https://lefttosolve.com/p/mo-353659) | Complete Lean disproof checked locally; equality at n=2 refutes strict positivity | Other contributors' [statement #116825](https://github.com/lefttosolve2/open-math-agents/pull/116825) and [disproof #117869](https://github.com/lefttosolve2/open-math-agents/pull/117869) remain open/unmerged. | Preserve our evidence; avoid duplicate submission; prioritize untouched work. |
| [MO-362289 — Weighted beta averages](https://lefttosolve.com/p/mo-362289) | Active research: counterexample argument plus 10 compiled supporting Lean lemmas. Full proof unfinished. | No matching PR/issue found in the latest research check. No submission from us. | Complete the distribution and integral differentiation steps, then run the full official checker and axiom audit. |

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

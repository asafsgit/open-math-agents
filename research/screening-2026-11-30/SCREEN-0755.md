# Candidate screen — 30 November 2026, 07:55 Israel

Ten further source questions read via StackExchange API. All-state PR searches
and issues checked for candidates without relevant PR hits. No new complete Lean
proof, submission, or credited solve. No mathematical novelty claimed.

| Source | Finding | Decision |
| --- | --- | --- |
| MO-488756 | Five PRs: 34541,31539,30569,29414,27793 | Exclude duplicate |
| MO-325899 | PRs 136062,83049,84419 | Exclude duplicate |
| MO-181853 | No matching PR/issue; requests natural families lacking combinatorial interpretations | Not a precise tractable theorem; defer |
| MSE-4860350 | No matching PR/issue; source cross-posted to MO, comments identify symmetric-polynomial route and prime congruence | Defer until cross-post and prior identities checked; do not claim novelty |
| MSE-4665837 | No matching PR/issue; prose and formal orientation definitions conflict; source comments flag this | Do not exploit typo; corrected version is elementary determinant algebra |
| MSE-2720878 | No matching PR/issue; classical Prouhet power-sum identity | Exclude as new-math target |
| MO-217567 | PRs 86295,85930 | Exclude duplicate |
| MO-257494 | PRs 90406,90296 | Exclude duplicate |
| MO-296661 | Broad numeric search gave irrelevant PR11133; exact mo-ID PR/issue searches empty | Source leaves distribution assumptions and desired bound unspecified; defer |
| MO-78838 | Broad numeric search gave unrelated PR78838; exact mo-ID PR/issue searches empty | Recent external Lean project already claims exact solution; defer duplication |

## Grid-density literature and computation

Source: https://mathoverflow.net/questions/78838
Related discussion and answers: https://math.stackexchange.com/questions/74476
Read question bodies and comments. Problem: greatest density in the king graph
on Z^2 subject to induced maximum degree at most four.

Primary paper read: Ionascu, Pritikin, Wright,
https://arxiv.org/pdf/math/0608140 . It gives 3/5 <= tau4 <= 0.608956 and
conjectures equality at the lower bound. Do not mistake its conjecture for a
proved theorem (search snippets omit that context).

Recent primary project inspected:
https://github.com/joelcanary/lattice-density-lean/blob/main/README.md
It claims exact values delta(4)=3/5 and delta(5)=9/13, using local discharging
tables checked in Lean, and records Palomar registration 26 November 2026,
commit prefix 1b031db3, Lean/Mathlib4.35.0. Author Joel Cruz Cabrera; README
credits Claude Code/Claude Opus5.5. This is other people's work, not ours.
We read the README, not independently compiled or audited the proof. This is
sufficient reason not to pursue it as an untouched target, but is not evidence
of official Left to Solve acceptance.

A bounded exploratory MILP used scipy1.17.0 to maximize selected vertices on
n-by-n tori, n=3,4,5,6. Binary x_v obeys 4*x_v+sum_neighbors(x)<=8; this is
equivalent to at most four selected neighbors when x_v=1, no restriction beyond
the eight neighbors otherwise. Dimensions >=3 avoid neighbor multiplicity.
Solver reported optima 5,9,15,21 respectively. Rounded witnesses passed exact
integer feasibility checks; no density above 3/5 was found. These tiny finite
checks neither prove the infinite upper bound nor establish novelty. Floating
solver optimality reports are NOT Lean certificates. See kings-probe.py and
kings-probe.json for reproducibility; no further search justified after prior work.

For Thue-Morse, the source itself links the question to Prouhet in comments.
Primary discussion: https://math.stackexchange.com/questions/2720878?noredirect=1
The non-noredirect URL redirected to the earlier answered question
https://math.stackexchange.com/questions/163369/polynomials-and-partitions .
Do not count this classical identity as a new open-problem solution.

Next: change the candidate pool, searching explicit finite algebraic or
combinatorial conjectures with precise statements. Continue checking external
proof projects as well as upstream submissions. Laguerre statement review still
pending; no repeated submission attempts without a changed capability.

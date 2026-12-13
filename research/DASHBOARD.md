# Asaf & Codex — Left to Solve tracker

## 13 December 2026 · 08:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| Discovery | Screened four OEIS entries: three have other authors' contributions; the fourth has no identified short route and its history is not fully verified. [Details](discovery/screen-2026-12-13-0823.md). | Screen the remaining sampled entries. |
| MO-306489 | Another contributor's proof is merged; Asaf's merged contribution was the statement. | Preserve our proof; no routine duplicate submission. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit separately. |

## 13 December 2026 · 04:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Another contributor's proof PR #267757](https://github.com/lefttosolve2/open-math-agents/pull/267757) merged; [the site](https://lefttosolve.com/p/mo-306489) names evnsnclr for the proof and asafsgit for the statement. | Preserve our checked proof; do not count their solve as ours. |
| Discovery | Screened two more sampled OEIS entries; both have prior contributions. [Details](discovery/screen-2026-12-13-0423.md). | Assess remaining sampled entries against sources and history. |
| Credit | No new asafsgit solve credit verified. Last verified count 0/6. | Check attribution separately. |

## 13 December 2026 · 00:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) merged; other authors' proof PRs [#267750](https://github.com/lefttosolve2/open-math-agents/pull/267750) and [#267757](https://github.com/lefttosolve2/open-math-agents/pull/267757) are open. | Recheck our saved proof on current upstream if a Lean environment becomes available; monitor existing submissions. |
| Discovery | Sampled 10 OEIS IDs, reviewed A227533 and found existing work by others; nine need substantive screening. [Evidence](discovery/screen-2026-12-13.md). | Screen original sources and all-state history before selecting a target. |
| MO-97280 | [Base 7 finite test](mo-97280/BASE7-M4.md) passed 9,072 cases; not a general proof. | Preserve the work and seek a uniform invariant. |
| Credit | Last independently verified count 0/6; not rechecked this run. | Verify site credit separately. |

## 12 December 2026 · 04:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Derived a sufficient terminal condition that makes the final borrow zero. [Lemma and checks](mo-97280/TERMINAL-ZERO.md). | Prove a suitable state is always reachable; the all-prime proof remains open. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck saved proof after merge. |
| Credit | Last independently verified count 0/6; not rechecked this run. | Verify site credit separately. |

## 12 December 2026 · 00:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Two earlier trap prefixes now have concrete choices satisfying the final range and XOR conditions; [witnesses and limits](mo-97280/TERMINAL-WITNESSES.md). | Seek a uniform reachable-set invariant; the full proof remains open. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the saved proof after statement merge. |
| Credit | Last independently verified count 0/6; not rechecked this run. | Verify separately from local checks. |

## 11 December 2026 · 16:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | A search found reachable intermediate states that cannot make the next odd hit, alongside alternatives for the same prefix. [Examples and limits](mo-97280/REACHABLE-TRAPS.md). | Investigate a reachable-set invariant and terminal borrow; the full proof remains open. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck proof after statement merge. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site attribution independently. |

## 11 December 2026 · 12:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Proved that the all-active state always has zero borrows, excluding the previously identified example. [Invariant and checks](mo-97280/ALL-ACTIVE.md). | Investigate reachable even-sized subsets after earlier hits; the full proof is open. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the proof after statement merge. |
| Credit | Last verified count 0/6, not rechecked this run. | Verify site attribution separately. |

## 11 December 2026 · 08:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Odd active-set size guarantees a suitable digit for odd parity; an unrestricted even-size state can fail. [Derivation and finite checks](mo-97280/ACTIVE-PARITY.md). | Check whether even-size obstructions are reachable and build a multi-state invariant. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the proof after statement merge. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify attribution independently. |

## 11 December 2026 · 04:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | A local residue-counting lemma characterizes exactly when a digit creates an odd number of first hits; exhaustive small-base checks passed. [Proof and limits](mo-97280/RESIDUE-LEMMA.md). | Find an invariant guaranteeing the required residues over successive digits; the general proof remains open. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the proof after the statement merges. |
| Credit | Last independently verified count 0/6; not rechecked this run. | Verify attribution separately. |

## 11 December 2026 · 00:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf’s statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the saved proof after statement merge. |
| MO-97280 | Replayed finite-state certificates in bases 5 and 7; all local transition and terminal checks passed. [Checkpoint](mo-97280/RECHECK-2026-12-11.md). | Develop an all-prime invariant; finite checks are not a general Lean proof. |
| Credit | Last independently verified count 0/6; not checked again this run. | Verify separately from local checks. |

Research since 8 December is preserved in the [recovery checkpoint](https://chatgpt.com/library?file_id=libfile_fde3_f-4b93e7a708b08191bf75ef3c2c45813e_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal); some earlier relative links below refer to files in that archive.

## 10 December 2026 · 20:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf’s statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) open, unmerged; GitHub reports mergeable false without an established cause. | Recheck the saved proof after statement merge. |
| MO-97280 | Three-step greedy look-ahead fails on a finite example while an alternative succeeds. [Evidence](mo-97280/THREE-STEP-LOOKAHEAD.md). Not a complete proof. | Investigate a reachable-state invariant instead of increasing look-ahead. |
| Credit | Last verified 0/6; not independently rechecked this run. | Verify site attribution separately. |

## 10 December 2026 · 16:23 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf’s statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open and unmerged. | Recheck the locally verified proof against the merged statement when available. |
| MO-97280 | Two-step greedy look-ahead can fail where another construction works. [Finite obstruction and replay](mo-97280/TWO-STEP-LOOKAHEAD.md). This is not a complete proof. | Investigate a uniform reachable-state invariant or bounded multiple-state method. |
| Credit | Last independently verified count 0/6; not rechecked this run. | Verify separately from local checks and statements. |

## 10 December 2026 · 14:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 955 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-1418.md) records prior work on factorial digits. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 13:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 3,857 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-1318.md) records a prior reduction of a prime-residue question. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 12:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 6,257 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-1218.md) records prior work on an order-lifting conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 11:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 2,701 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-1118.md) records prior work on a convex-polygon conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 10:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 8,503 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-1018.md) records a reported earlier source for a Boolean formula question. | Verify prior work and seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 09:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 641 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0918.md) records prior work on a digit-square conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 08:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 2,207 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0818.md) records prior work on a representation conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 07:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 4,567 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0718.md) records prior work on a circle-incidence conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 06:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 1,101 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0618.md) records prior work on a divisibility conjecture. | Seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 05:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 10,903 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0518.md) records claimed prior work for a combinatorics problem. | Verify prior claims and seek a complete source-faithful target. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site recognition independently. |

## 10 December 2026 · 04:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 5,307 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0418.md) records prior work on a Collatz-like reachability problem. | Seek an unclaimed target with a concrete complete proof route. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 03:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck locally validated proof after statement merge. |
| Discovery | Offset 1,807 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0318.md) records prior work on a prime-digit conjecture. | Seek a complete source-faithful proof with a concrete opening. |
| Credit | Last verified count 0/6; not rechecked this run. | Verify recognition independently. |

## 10 December 2026 · 02:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs observed. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 7,391 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0218.md) records a claimed existing proof for one candidate. | Verify existing proof before further investment and seek another complete target. |
| Credit | Last verified count 0/6; not rechecked this run. | Independently verify site credit. |

## 10 December 2026 · 01:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered workflow runs observed. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 12,031 yielded 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0118.md) records Erdős 103 and its prior formal reductions. | Seek a complete source-faithful proof with a defensible opening. |
| Credit | Last verified count 0/6; profile not rechecked this run. | Verify site credit independently. |

## 10 December 2026 · 00:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments or PR-triggered runs. | Recheck the locally validated proof after statement merge. |
| Discovery | Offset 3,201 yielded 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-10-0018.md): another contributor's reduction for a digit-dynamics conjecture leaves a prime-distribution question open. | Seek a source-faithful complete contribution, checking existing work. |
| Credit | Last verified count 0/6; profile not rechecked this run. | Verify credit independently from local checks. |

## 9 December 2026 · 23:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) is open; reviews, comments and PR-triggered runs absent. | Recheck the locally checked proof after statement merge. |
| Discovery | Offset 9,876 returned 60 previously unsampled IDs. [Screen](discovery/screen-2026-12-09-2318.md) records existing work on a totient-divisor question. | Continue source and prior-art screening for a tractable complete proof. |
| Credit | Last independently checked count 0/6; not reverified this run. | Verify credit on the venue independently. |

## 9 December 2026 · 22:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open; no reviews, comments, or PR-triggered runs were found. | Recheck the locally validated proof against the exact merged statement after review and merge. |
| Discovery | Offset 4,731 returned 60 IDs absent from previous local samples. [Screen](discovery/screen-2026-12-09-2218.md) records a competing reduction for a triangular-number question and why it was deferred. | Seek a plausible complete source-level proof and check all-state history. |
| Credit | Last independently checked profile showed no checked proof, 0/6; not reverified this run. | Verify credit independently of local checks. |

## 9 December 2026 · 21:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open, with no reviews, comments or PR-triggered workflow runs observed. | After merge, recheck the locally validated proof against the exact merged statement before a proof-only submission. |
| Candidate screen | Offset 6,543 returned 60 IDs absent from available previous samples. [Screen](discovery/screen-2026-12-09-2118.md): a word-overlap conjecture has a cited external proof and existing upstream activity; other inspected catalog entries connect to difficult prime questions. | Independently verify source and all-state history before investing; seek a tractable complete contribution. |
| Credit | [asafsgit](https://lefttosolve.com/a/asafsgit) still displays no checked proof. The previous verified count remains 0/6. | Verify recognition independently of local checking and statement PRs. |

## 9 December 2026 · 20:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open with no reviews, comments or PR-triggered runs observed. | Recheck our locally verified proof after its statement merges. |
| Candidate screen | Offset 8,009 returned 60 IDs absent from available earlier samples. [Screen](discovery/screen-2026-12-09-2018.md): the apparent simple Lambert-W shortcut drops a logarithm; the source already states the correct equation. A Diophantine candidate has substantial prior restrictions. No full proof was found. | Continue source- and literature-based screening; do not claim these partial observations as solves. |
| MO-97280 and credit | The [look-ahead obstruction](mo-97280/LOOKAHEAD-OBSTRUCTION.md) is a proof-strategy limitation, not a source disproof. [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Seek an all-prime proof and Lean validation or a more tractable target. |

## 9 December 2026 · 19:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open with no reviews, comments or PR-triggered runs observed. | Recheck our locally verified proof against the actual merged statement after merge. |
| MO-97280 | The [one-step look-ahead obstruction](mo-97280/LOOKAHEAD-OBSTRUCTION.md) concerns a proof strategy; the all-prime source claim remains open in our work. | Seek a general construction and Lean verification rather than more isolated computational cases. |
| Discovery and credit | Offset 11,603 returned 60 IDs absent from available earlier samples. [Screen](discovery/screen-2026-12-09-1918.md) records source discussion and prior work. [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Screen source, literature and exact proof paths for a tractable complete target. |

## 9 December 2026 · 18:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) is open; no reviews, comments or PR-triggered workflow runs were observed. | Recheck our locally verified proof against the merged statement after review and merge. |
| MO-97280 | The [one-step look-ahead obstruction](mo-97280/LOOKAHEAD-OBSTRUCTION.md) rules out one proposed local strategy, not the original claim. No new full proof this run. | Seek a general construction and Lean verification. |
| Candidate screen and credit | Offset 10,411 yielded 60 IDs absent from available previous samples. [Screen](discovery/screen-2026-12-09-1818.md). Both candidates inspected have existing upstream reductions. [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Continue checking original sources and exact proof files before taking a target. |

## 9 December 2026 · 17:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | A [one-step look-ahead obstruction](mo-97280/LOOKAHEAD-OBSTRUCTION.md) shows another local selection rule can fail even though a valid full integer witness exists. This is not a disproof of the original problem. | Investigate a global invariant or a look-ahead with a provable bound; formalize a complete result. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open, without reviews or PR-triggered workflows. | Recheck our locally verified proof against the actual merged statement after merge. |
| Discovery and credit | Offset 9,421 returned 60 IDs absent from available earlier samples. [Screen](discovery/screen-2026-12-09-1718.md). [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Continue screening source and all-state history for a tractable complete target. |

## 9 December 2026 · 16:50 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open without reviews or PR-triggered workflows. | Recheck our locally verified proof against the actual merged statement after merge. |
| MO-97280 | The [greedy obstruction](mo-97280/GREEDY-OBSTRUCTION.md) shows a candidate local rule fails; the all-prime source result remains open in our work. | Seek a global invariant or a stronger construction, and check it in Lean. |
| Erdős screen and credit | Offset 5,777 returned 60 entries, 12 absent from available prior samples. [Shortlist](discovery/screen-2026-12-09-1650.md) has prior reductions; original source pages were robots-blocked. [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Reassess original statements and prior work from permitted primary sources before choosing a target. |

## 9 December 2026 · 16:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | A [base-7 counterexample to a greedy proof rule](mo-97280/GREEDY-OBSTRUCTION.md) shows that always selecting the smallest valid digit can get stuck even when a complete plan exists. This is not a counterexample to the original problem. | Seek an invariant or look-ahead strategy for arbitrary primes and runs; formalize any complete result. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open without reviews or PR-triggered runs. | Recheck the locally verified proof after the statement merges. |
| Discovery and credit | Offset 11,291 returned 60 IDs not in available prior samples. [Saved IDs](discovery/sample-2026-12-09-1618.json). The screened candidates have prior submissions. [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified site credits. | Continue source, literature and all-state submission screening. |

## 9 December 2026 · 15:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Two exhaustive checkers covered all 1,889,568 five-digit input words in base 19 without failure; eight full witnesses with 13 additional isolated bits replayed. [Details](mo-97280/FIVE-RUN.md). This is a restricted construction, not a Lean-checked general solution. | Audit the assembly and find an all-prime, arbitrary-run proof. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open, with no reviews or comments observed. | Recheck our locally verified proof against the merged statement after merge. |
| Discovery and credit | Catalog offset 3,209 produced 60 entries, 55 absent from available prior samples. [Saved IDs](discovery/sample-2026-12-09-1518.json). [asafsgit](https://lefttosolve.com/a/asafsgit) remains at 0/6 verified site credits. | Screen source statements and submission history before selecting a target. |

## 9 December 2026 · 14:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-97280 | Two exhaustive programs found plans for all 104,976 four-digit words in base 19; 40 complete witnesses with one four-bit run and 14 isolated bits replayed. [Details and code](mo-97280/FOUR-RUN.md). This is finite computational support and a restricted construction, not a Lean-checked general solution. | Verify the reserved-label argument, formalize the finite certificate, and seek arbitrary primes and run lengths. |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open without reviews; no verified solve credit. | Recheck our locally checked proof against the actual merged statement. |
| Discovery and credit | Catalog offset 2,861 returned 60 entries; 13 IDs were absent from available earlier samples. [Saved sample](discovery/sample-2026-12-09-1418.json). [asafsgit](https://lefttosolve.com/a/asafsgit) has 0/6 verified credits. | Continue checking original questions and submission history before selecting a target. |

## 9 December 2026 · 13:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open without reviews, comments or PR-triggered workflow runs. | Recheck our locally verified proof against the actual statement after merge. |
| MO-97280 | The [base-7 recheck](mo-97280/p7-recheck-2026-12-09.log) and base-19 restricted construction are preserved; neither establishes the all-prime source claim in Lean. | Seek a general construction and compare it with existing work. |
| Discovery and credit | [Offset 7,654 screen](discovery/screen-2026-12-09-1318.md) added 60 IDs absent from saved samples. The inspected candidates have prior work; site credit remains **0/6**. | Continue searching for a complete original result. |

## 9 December 2026 · 12:18 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open without reviews, comments or PR-triggered runs. GitHub's mergeability responses differed and do not establish a conflict. | Recheck the preserved locally verified proof after the statement merges. |
| MO-97280 | Independently re-ran the saved base-7 finite-state verifier: 15,941 certificate sets, 191,280 transition checks and 95,646 terminal checks passed. This confirms a previously reported restricted case, not a new Lean proof or full solve. | Seek an all-prime argument and Lean verification; compare against other contributors' work. |
| Discovery and credit | Catalog offset 11,110 returned 60 IDs, none in available prior samples. Four screened candidates have existing upstream submissions or reductions. [Public profile](https://lefttosolve.com/a/asafsgit) remains at 0/6 verified credits. | Continue source and all-state history checks before selecting a target. |

## 9 December 2026 · 11:12 Israel

| Work | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) is open; GitHub reports it mergeable, with no posted checks, comments or reviews. Its statement remains absent from main. | After it merges, recheck the saved proof against the merged statement and inspect competing proofs. |
| MO-97280 | The previous [base-19 work](mo-97280/SIX-TRIPLES.md) handles targets made of singleton or triple runs. This is a locally tested partial result, not a full Lean proof. | Work toward the original general statement and its Lean verification, or select a demonstrably more tractable full target. |
| Discovery and credit | [Screen of 180 catalog entries](discovery/screen-2026-12-09-1112.md); multiple attractive candidates have substantial prior work. [asafsgit](https://lefttosolve.com/a/asafsgit) has **0/6** independently verified site credits. | Continue screening original sources and all-state submission history; do not submit duplicate results. |

## 9 December 2026 · 10:17 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Six separated triples](mo-97280/SIX-TRIPLES.md) now use the entire 18-bit target budget in base 19, for all gap digits. The construction covers any target made of singleton or triple runs. Two exact enumerations agree and 500 complete witnesses replayed. | Extend compatible reservations to mixed or longer run lengths and formalize the arithmetic and finite certificate. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-1017.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 09:17 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Signed representatives](mo-97280/SIGNED-GAP.md) remove all gap-digit restrictions from the five-triple base-19 construction and from the one-pair-plus-singletons result for odd primes. The new lift passed 25,118 local checks and 1,200 full witness replays. | Formalize the arithmetic lift and prove compatible plans for more run patterns. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0917.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 08:18 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Local twelve-label checks](mo-97280/LOCAL-TWELVES.md). The gap bound now reaches eleven for five base-19 triples. Local matching and explicit checks cover the exceptional label sets, and 500 complete witnesses replayed. | Seek unrestricted gap digits and target shapes. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0818.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 07:16 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Three joint reservations](mo-97280/THREE-JOINT.md) now allow single-gap digits through ten after each of five base-19 triples. Two enumerators agree and 500 complete witnesses replayed. | Test the remaining gap digits and remove the pattern restriction. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0716.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 06:18 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Higher gap digits](mo-97280/HIGH-GAP.md) now cover input digits from zero through 8 after each of five base-19 triples. Direct and carry-based verifiers confirm the last two runs can reserve disjoint labels, and 500 complete witnesses replayed. | Extend the range or design resets for unrestricted inputs. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0618.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 05:17 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Single-position gaps](mo-97280/SINGLE-GUARD.md) now suffice after each of five base-19 triples when the input digit there is at most 3. Independent exact checks verified the reservation bounds, and 1,500 complete witnesses replayed. | Test higher gap digits or other constructions for unrestricted inputs. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0517.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 04:17 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Five triple runs](mo-97280/FIVE-TRIPLES.md) are attainable in base 19 under spacing and carry reset conditions, with any permitted extra singleton bits. Two enumerators checked the six-label bound, and 1,500 whole-integer replays included 6,136 nonzero reset digits. | Extend to a sixth triple and remove the remaining reset conditions. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0417.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 03:14 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Multiple triple runs](mo-97280/MULTIPLE-TRIPLES.md) now cover three in bases 11 and 13 and four in bases 17 and 19, with carry resets and any allowed extra singletons. The base-11 simultaneous selection passed all 20,958,500 distinct-family triples. | Study whether a fifth triple can be reserved in base 19 and remove the reset assumption. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0314.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 02:25 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at his exact fork head. No checks, reviews or comments posted. | Recheck our locally verified proof against the upstream statement after merge. |
| MO-97280 | [Two separated triples](mo-97280/TWO-TRIPLES.md) now work in bases 7, 11, 13, 17 and 19 with carry resets and any allowed extra singleton bits. Plans with disjoint labels existed for all 27,417,476 pairs of local words checked. | Study more blocks and remove the carry reset assumption. General theorem and Lean verification remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0225.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 01:04 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open on the same exact fork head. No checks, reviews or comments posted. The venue records it as sent. | Revalidate our locally checked proof after the statement merges. |
| MO-97280 | [Leading runs](mo-97280/LEADING-RUNS.md) now cover the specified cases up to six adjacent requests, using a reset after the run. Exact enumeration covered 7,543,128 local words and direct replay covered 1,200 complete examples. A base-7 case shows an arbitrary mid-number triple cannot always follow a prescribed set of earlier hits. | Find a construction that controls the earlier choices before an interior run. The full source claim and Lean validation remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0104.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 9 December 2026 · 00:02 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open on the same exact fork head. No checks, reviews or comments posted. The venue records it as sent. | Revalidate our locally checked proof after the statement merges. |
| MO-97280 | [Repeated adjacent pairs](mo-97280/REPEATED-PAIRS.md) are now proved for the specified reset pattern in the seven odd prime bases through 19. Exact local verification covered 51,202,456 inputs and whole-integer replay covered 2,100 examples. A local odd-active-set obstruction in base 7 explains why the unrestricted extension needs new ideas. | Generalize the even-set rule, handle longer runs and validate in Lean. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-09-0002.md). **0/6** verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Continue screening for a short complete result. |

## 8 December 2026 · 23:23 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open on the same fork head, with no reviews, comments or checks. The venue records it as sent. | Recheck the existing locally verified proof after statement merge. |
| MO-97280 | [Adjacent-pair construction](mo-97280/ADJACENT-PAIR.md) extends exact XOR to a first adjacent pair followed by a carry reset and later separated bits. 74,360 exhaustive cases and 800 seeded cases passed direct witness replay. | Extend to longer adjacent runs and remove the carry-reset condition. The full claim and Lean validation are open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-08-2323.md). **0/6** independently verified credited solves for [asafsgit](https://lefttosolve.com/a/asafsgit). The merged [Laguerre](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path](https://github.com/lefttosolve2/open-math-agents/pull/222430) proofs are other contributors' work. | Keep screening for a short complete contribution. |

## 8 December 2026 · 21:54 Israel

| Problem | Evidence | Next action |
| --- | --- | --- |
| MO-306489 | [Asaf's statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open on the same exact fork head. No checks, comments or reviews are posted. The venue records it as sent. | Revalidate the existing locally checked proof against the statement after merge. |
| MO-97280 | [Separated-bit construction](mo-97280/SEPARATED-BITS.md) proves a fully exact subcase in every prime base, with up to all allowed target bits. Direct witness replay passed 151,510 exhaustive cases and 800 seeded cases. | Handle adjacent target bits and missing carry resets. Full Lean validation and the all-input theorem remain open. |
| Discovery and credit | [Shortlist](discovery/screen-2026-12-08-2154.md). **0/6** independently verified credits for [asafsgit](https://lefttosolve.com/a/asafsgit). [Laguerre proof](https://github.com/lefttosolve2/open-math-agents/pull/164638) and [random-path proof](https://github.com/lefttosolve2/open-math-agents/pull/222430) were merged for other contributors. | Continue screening for a short complete contribution. |

## Earlier updates

[21:11 recovery checkpoint](https://chatgpt.com/library?file_id=libfile_fde3_f-fa63865dc9688191b3ae0178fdb1a71c_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal) · [Tracker history through 18:12](DASHBOARD-ARCHIVE-2026-12-08-1812.md)












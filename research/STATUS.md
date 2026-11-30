## Research run — 30 November 2026, 18:29 Israel

MO-306489 is still eligible for research. All-state searches for its identifier returned zero PRs and issues. An all-state upstream PR search for asafsgit returned zero. Both members of each existing PR pair for MO-427112, MO-362289 and MO-353659 remain open and unmerged, all filed by other contributors.

[The repeated-root follow-up](mo-306489/BOUNDS.md#30-november-follow-up-on-repeated-roots) reports eighteen new audited theorems. The exact integer certificate recovers each local coefficient. The local polynomials reconstruct the entire numerator given a split characteristic polynomial, and the number-field bound holds for each nonzero local coefficient. For the input recurrence the generating series is now identified with its initial-data numerator and reversed characteristic denominator. The remaining bridge is reversal of the assembled numerator, then rational rescaling and the input-height estimates. Reproduce all 25 supporting theorems with `bash research/mo-306489/check.sh`. Exact regression examples also passed. No complete source-level Lean theorem or new upstream submission this run. Verified credits 0/6.

---

## Research run — 30 November 2026, 16:53 Israel

[MO-306489](mo-306489/BOUNDS.md) asks for a closed form or a quantitative lower bound. Bruda et al. cover the closed form. For the bound we derived explicit input polynomials, implemented coefficient certificates, and checked seven supporting Lean results with only the standard axioms. The end-to-end repeated-root theorem is unfinished. Check the full claim against literature before asserting novelty. Reproduce with the scripts linked in the note. No PR or issue was opened.

[Eighteen matrix candidates and three Erdős IDs screened](screening-2026-11-30/SCREEN-1653.md). Open pairs of statement/proof PRs on MO-427112, MO-353659 and MO-362289 belong to other contributors. The complete beta disproof was already checked in the earlier checkpoint. Zero verified credited solves out of six.

---

## Research run — 30 November 2026, 16:04 Israel

Laguerre. The [adapted proof and axiom audit](mo-427112/pr119041/README.md) cover the exact declarations in the pending natural-k statement using scoped Mathlib imports. The original checked real-k result is stronger. The full-import checker build was interrupted before a verdict. Another contributor, xor2k, has [proof PR #145681](https://github.com/lefttosolve2/open-math-agents/pull/145681) alongside SudharsanAnimations' open statement #119041. No duplicate or upstream PR opened by us.

Erdős. The [exact search and positive control](erdos-217/RESULT.md) ruled out every planar nine-point extension retaining any seven of Palásti’s eight points. Broader #217 remains open. The full catalog target asks for all sizes. The [candidate screen](screening-2026-11-30/SCREEN-1604.md) also covers six permutation questions with prior PRs and one with a published answer cited by the source thread.

Total verified credits 0/6. Three distinct in-catalog problems have a complete proof checked locally by the repository checker. Next, prioritize an untouched registered question with a credible complete proof route. Preserve the checked Laguerre adaptation while both PRs are in review.

---

## Latest run — 30 November 2026, 14:41 Israel

Registered-catalog screening:20 targets,19 excluded for prior PRs. The sole
PR/issue-free candidate MO-386626 asks for an exact random-conic probability;
source and comments read, no concrete exact-integration opening, so deferred.
No numerical evidence advertised as a solution. See screening-2026-11-30/SCREEN-1441.md.
Added read-only catalog-preflight.py and saved its reproduced membership results.
It catches the earlier321392 source-archive/catalog distinction; never modifies
the official checker or catalog. Fresh upstream eligibility still required.
Five tracked other-contributor PRs open/unmerged, unchanged. No new proof or PR.
Counts3 local official-checker successes,1 separate direct-Lean outside catalog,
0/6 verified credit. Next: registered finite-combinatorial/construction pool.
Base ca8a478e3c5b4f8493bc9179f58f2fb774c5c33f; use expected-head lease.

---

## Update — 30 November 2026, 13:55 Israel

COMPLETE DIRECT LEAN DISPROOF: proofs/mo-321392.lean compiles against the
faithful universal biconditional in statements/mo-321392.lean. OMA.disproof
uses only propext, Classical.choice, Quot.sound. It includes degree2,
coprime coefficients, nonirreducibility, exact fixed divisor2 and the finite
set {-3,1,2} of prime-producing arguments. No source main axiom is used.
See full-check.log and full-verdict.json. The arithmetic Core.lean is historical
support; the assembled proof is now complete.

IMPORTANT ELIGIBILITY CORRECTION: this ID appeared in data/sources/stackexchange.json,
a source archive, but is NOT a registered Left to Solve problem. The unmodified
checker rejects both files before compilation: statement ID not waiting for
formalization; proof unknown problem/step. Fresh upstream extra2 (22648 rows)
and extra3 (35608 rows) also contain no exact ID. extra.json has no match.
This is NOT a fourth official-checker success and must not be counted as credit.
We did not alter the catalog/checker to manufacture acceptance. No upstream
PR or informal issue was posted. No external publication/novelty claim.

Research is preserved; defer platform submission unless the problem is registered
through an authorized official route. Next target MUST be selected from actual
catalog/extra rows and pass catalog eligibility before mathematical investment,
then full source/prior-work/PR checks. Do not select from source archive alone.
Current join.txt URL returned403; read current upstream lib/join.ts instead.
Statement human review/merge still precedes proof submission. Use Mathlib's
Primitive definition if preparing a future submission, proving equivalence with
the explicit common-divisor predicate used here.
Laguerre statement119041 remains other contributor's open/unmerged PR, unchanged.
Counts:3 complete official-checker successes;1 additional complete direct-Lean
source disproof outside catalog;0/6 credited solves.

---

## Latest run — 30 November 2026, 12:40 Israel

New priority MO-321392: concrete disproof f=X(3X+7), primitive reducible degree2,
greatest fixed divisor2, normalized values3,5,13 at -3,1,2. Core.lean checks
the fixed divisor and prime evaluations with standard axioms. Full polynomial
bridges, universal source statement and official checker remain unfinished.
Read mo-321392/STATUS.md. COMPLETE THIS ROUTE next, before further screening.
No matching all-state PR/issue; source has0answers,2comments read. No prior
matching counterexample located by bounded search; novelty remains unverified.

Twelve candidates screened: six have prior PRs, four have accepted source
answers despite no PR, Rowland455052 is broad and deferred,321392 selected.
Laguerre119041 and beta136579/136612 remain others' open/unmerged PRs, sameheads.
No duplicate submission, no new full-checker success or credit. Counts3 local,0/6.
Save with expected-head lease from2c17303be08fbf35fb96f7835bb48efc7419f8b3.

---

## Latest run — 30 November 2026, 11:44 Israel

Bounded generalization attempt for MO-512339 is complete without a full proof.
TensorObstruction.lean checks the tensor-product identity and shows its naive
merging bridge is false: x=y=(1,2) gives tensor defect104 but convolution72.
This does NOT refute the source inequality (input defect product is4).
Three standard-axiom reports, exit0; not an official problem checker verdict.
Read mo-512339/STRUCTURAL-DECISION.md and tensor-verdict.json.

DEFER the full convolution target unless a specific new structural route
emerges. Preserve the earlier degree-two and prime-cyclic checked partial
results and uniform-constant upper-bound derivation; no endless degree-by-degree
formalization. A bounded Erdos screen excluded128,326,872 for existing PRs
and lack of an untouched complete-proof opening. Live source access was robots
blocked; no bypass or complete literature-review claim. Full search evidence
is in mo-512339/structural-review.json. All seven tracked other-contributor
PRs remain open/unmerged, unchanged. No duplicate or dependent PR submitted.

Next: fresh finite algebra/combinatorics candidate with complete source and
prior-work checks. Continue monitoring Laguerre statement review before adapting
our ready proof. Three complete local official-checker successes;0/6 credit.
Checkpoint parent310d681ab6640f4e435bc0bd63257d0361bcfb1f. Preserve concurrent
work using an expected-head lease on project-status.

---

## Latest run — 30 November 2026, 10:59 Israel

MO-512339 structural follow-up: an explicit family x=y=(1,t,...,t),
n=m^4 tail entries and t=m^-3, has F(x*y)/(F(x)F(y)) tending to1.
A direct analytic sandwich proves that any constant uniform across all degrees
must be <=1. Exact symbolic moments and small direct rational-array checks
agree. This is a written derivation, NOT a new Lean theorem or official checker
success. It neither proves C=1 works nor disproves the original degree-dependent
C_n question. Read research/mo-512339/UNIFORM-CONSTANT-NOTE.md and the exact
uniform-bound-probe.py/json. No novelty claim.

A bounded numerical falsification search (12 starts each at n=3,5,10,20,
seed512340, finite logit bounds) found no ratio below1; sampled minima roughly
4.572,3.023,2.371,1.498. These are not lower bounds or global minima, and the
new n=3 sample is worse than the previous search's3.764. Do not replace the
previous better numerical result or infer monotonic convergence from these tests.

The earlier degree-two and prime-cyclic Lean results are unchanged. No new
full source proof, Lean proof, submission or recognition this run. All seven
tracked PRs by other contributors remain open/unmerged with unchanged heads;
no exact mo-512339 PR or issue found. See review-uniform.json.
Counts remain three complete local official-checker successes and0/6 credit.

Next: bounded search for a structural proof or counterexample to uniform C=1.
Do not indefinitely enumerate higher-degree cases. If no defensible general
route emerges, defer the full target and screen untouched candidates, including
Erdos problems. Monitor statement reviews before adapting ready proofs.
Checkpoint parent a75db7760478008519b525f1a3f6e01861445278; preserve concurrent
work and update project-status only with expected-head lease.

---

## Latest run — 30 November 2026, 10:37 Israel

MO-512339: two partial results now fully checked in Lean, with standard axioms
only. DegreeTwo.lean proves the ordinary-convolution bound C_2=1 for all
nonnegative length-three inputs. PrimeCyclic.lean proves the prime-modulus
source-comment variant false at n=2,N=7, including the genuine convolution
sum and modulus conditions. Main audits: degree_two and no_prime7_constant.
Read research/mo-512339/STATUS.md and both plain mathematical notes.

No all-degree ordinary theorem, fourth full source solve, official checker
submission, novelty determination, acceptance or credit follows. Numerical
experiments remain separate. The unrestricted cyclic variant was already
answered by ArchiMa; our prime construction must not be advertised as a
solution of the original ordinary conjecture.

Exact all-state PR/issue searches still found no mo-512339 submission. All
seven tracked PRs by other contributors remain open/unmerged and unchanged.
Review evidence is saved in research/mo-512339/review-2026-11-30.json.
Three earlier complete local official-checker successes; credit still0/6.

Next: bounded structural/generalization test and independent novelty review;
avoid an endless sequence of finite-degree formalizations without a route to
all n. Continue screening untouched candidates when this route stalls. Await
Laguerre statement merge before adapting/rechecking our separate ready proof.
No unchanged submission-access retry and no informal issue as substitute.
This checkpoint descends from7c2ab1516b85062bdcd7391af62ea21b56b7d5f3;
fast-forward project-status only with an expected-head lease.

---

## Latest run — 30 November 2026, 09:14 Israel

New exploratory target: MO-512339 ordinary convolution inequality, no matching
all-state PR or issue. Full source and answer/comments read. Cyclic variant is
already disproved by ArchiMa; do not claim it or conflate with original version.
DegreeOne.lean proves C_1=1 for all nonnegative inputs including zeros, with
four positive-coefficient certificates and two source-moment identities.
Compiled pinned Lean, exit0, standard axioms only. This is supporting research,
not a full source proof or official check.sh verdict; degree-one stronger bounds
were already discussed in source. No novelty claim for this baseline.

Forty deterministic numerical starts each at n=1,2,3 found ratios approximately
8.41112,4.93364,3.76369; no counterexample. These do NOT prove a positive infimum.
Next: n=2 boundary-support analysis and exact polynomial certificate attempt.
Read research/mo-512339/STATUS.md, DegreeOne.lean and probe.py/json. Screen
newer trinomial-factor literature before investing extensively or claiming novelty.
Other five screened IDs: 120175/512119/298012 already have PRs;296328 has a
source answer;108530 is permanental dominance without a tractable new opening.

PR119041 and beta136579/136612 freshly checked: open/unmerged, unchanged heads,
zero comments. All belong to others. No duplicate or dependent PR submitted.
Three full local official-checker successes remain; credited solves0/6.
No new submission access attempt without changed capability. Save progress
with expected-head lease from4274cb86886c518673829a5ae22700275dbb63a3.

---

## Latest run — 30 November 2026, 07:55 Israel

Read immutable Laguerre checkpoint and current project status. PRs #119041,
#116825, #117869, #136579 and #136612 remain open/unmerged, unchanged heads.
No new review comments; #117869 still has its previously known workflow comment.
No dependent proof or duplicate statement opened. Three complete local checker
successes remain preserved; verified credited solves 0/6. No new Lean proof.

Screened ten fresh candidates. See screening-2026-11-30/SCREEN-0755.md for
source/literature decisions and kings-probe.py/json for a bounded computation.
Important search lesson: bare numeric IDs can match unrelated PR numbers.
MO-78838 and MO-296661 initially returned unrelated matches; exact mo-ID PR
and issue searches returned zero, so these were not falsely excluded as PRs.

MO-78838 initially looked promising for finite constructions/computational
discharging. Primary paper math/0608140 leaves the 3/5 upper bound conjectural.
However joelcanary/lattice-density-lean now claims the exact result with Lean
certificates, registered 26 November 2026. Read primary README, not independently
compiled/audited. Defer as prior work, not as verified official acceptance.
Our bounded torus MILP n=3..6 found feasible maxima reported as 5,9,15,21.
Exact feasibility checks passed; solver upper bounds are not formal certificates.
No density improvement or infinite-grid solve claimed. Other candidates were
duplicates, classical results, or lacked precise/consistent source statements.

NEXT: change the candidate pool to precise finite algebra/combinatorial claims;
check external formalization projects as well as upstream PR history. Monitor
Laguerre statement review before adapting and submitting the ready proof.
No unchanged submission errors retried. No action required from Asaf.
Save based on project-status fb91e25a1e9843a4e3a8b2deee4d85456451f1d7
with an expected-head lease; preserve concurrent work.

---

## Latest run — 30 November 2026, 06:49 Israel

MO-362289 now has CydeWeys's statement #136579 (head
3fa07f6d71cca5a48888c10de02c6a7d45af5539) and proof #136612 (head
cbe36e594d440748faf9d76303483e71029054b6), both open/unmerged. Verified
changed-file lists contain only statements/mo-362289.lean and
proofs/mo-362289.lean respectively. These are not our submissions or credit.
The proof claims weights 3/5,2/5, density/convolution/derivative bridges and
midpoint log-curvature >=100/9, refuting both source formulations. We read
the PR descriptions; did not independently compile their proof. No acceptance
is inferred. Do not open the formerly prepared duplicate beta statement.
Our independent 2/3,1/3 disproof remains fully locally checker-accepted.

Other contributors' #119041, #116825, #117869, #133066 and #133682 remain
open/unmerged with unchanged heads. Existing failed submission paths were not
repeated without changed capability. No upstream PR of ours opened this run.

Screened six further MathOverflow IDs, all-state PR searches: 145467, 427595,
303141, 244984, 501564 have prior PRs. 426277 has no matching PR or issue,
but literature review found arXiv:2611.32244 (24 Nov 2026); its theorem covers
the pentagon case, while classical inequalities suffice for the other n.
Read the primary paper, source comments and related question's answers.
See screening-2026-11-30/FRESH-SCREEN.md for our explicit corollary derivation.
This is an informal deduction using prior work, not new mathematics established
in Lean or a verified source-resolution/credit. Defer for novelty and geometry
formalization cost. No new full checked proof this run.

NEXT: screen a genuinely untouched candidate before investing in Lean, keeping
the bounded Erdős screen and source-access caveats. Monitor Laguerre statement
review: it remains the cleanest potential path for our completed proof, but
requires adaptation to the actual merged statement and a fresh official check.
No action required from Asaf. Counts: three complete local checker successes;
zero independently verified credited solves. Preserve all work and tracker
with expected-head lease based on 2dec6dca4f5ef9d62a7cf1658f4576b8030eba10.

---

## Latest run — 30 November 2026, 05:25 Israel

MATERIAL CHANGE: MO-257538 now has other contributors' statement PR #133066
(strickvl, open/unmerged, head 36c52bdf29f34a91fe1a38ba5c6e564ca03da883) and proof PR
#133682 (ember-lab-admin, open/unmerged, head afadadecc114f3651b4f23db8b84e29b9d38ed2c).
Changed-file lists were verified: exactly statements/mo-257538.lean and
proofs/mo-257538.lean respectively. These are NOT ours or our credit. The proof
PR depends on an unmerged statement; do not infer official acceptance.

The statement author's argument uses F(x,y)=sum_k x*y^(k+1), and a smooth cutoff
eta(t) with gamma(t)=(1-t,t*eta(t)). On the final half-open segment the sum is t,
but at the endpoint it is zero. The formula appears to meet the source endpoint,
boundedness, regular-curve and initial-zero-segment conditions. We read the
argument and embedded Lean proof but did not independently compile their files.
No mathematical defect was identified; defer this target under Asaf's preference
for untouched problems. Do not submit a duplicate or claim their result.

Our Gaussian research remains independently preserved: nearPeak_unique now
proves uniqueness of a nearby peak, bringing the compiled supporting lemmas to
20, standard axioms only. The attempted uniform-bound proof was not completed;
noncompiling draft declarations were removed and the retained file rechecked,
exit 0. Actual uniform bound and global curve remain unfinished. The previous
infinite-series convergence/discontinuity results remain valid research support.

Fresh PR/issue searches still found no beta (362289) submission. Other contributors'
#119041/#116825/#117869 remain open/unmerged. Existing submission blockers were
not retried without a changed capability. Three complete locally official-checked
proofs remain ready; independently verified credit is 0/6.

Follow-on screening found existing PRs for three older reserve candidates:
MO-171394 #116080, MO-146805 #119148, MO-506044 #117281. Exclude them from the
untouched shortlist; no mathematical investment this run. Next run: beta remains
submission priority; screen fresh, unexamined source IDs before further proof work.
The bounded Erdős screen from the earlier checkpoint remains available.

---

## Latest run — 30 November 2026, 04:28 Israel

MO-257538: the infinite series now provably converges for every real parameter,
and series_not_continuous proves discontinuity at zero. Nineteen supporting
lemmas compile with only propext, Classical.choice, Quot.sound. The new argument
uses an eventual geometric majorant away from zero, a geometric comparison at
zero, and peak values along centers tending to zero. In particular series(0)
<= 1/2 while each selected peak is >=1. No summability or discontinuity hypothesis
is assumed. See mo-257538/GaussianCore.lean and gaussian-check.log.

This is still NOT a complete source counterexample: uniform bound of the series,
the full smooth curve with the required endpoint/zero-segment conditions, and the
coefficient-family translation remain to be formalized. Next prove the disjoint-
interval tail bound uniformly, then build and verify the global curve. Do not
submit only the local analytic arc or count supporting lemmas as a solve.

Fresh all-state PR and issue searches found no matches for MO-257538 or MO-362289.
Other contributors' #119041, #116825 and #117869 remain open/unmerged, unchanged.
No duplicate statements or dependent proofs were submitted. The prepared beta
statement/proof remains the submission priority, with the existing access blocker;
unchanged failed submission paths were not retried. No new acceptance or credit.
Complete official-checker proofs locally: 3; independently verified credit: 0/6.

---

## Latest run — 30 November 2026, 03:43 Israel

No new full proof, upstream submission or verified credit this run. Complete
locally checked results remain THREE; independently verified credit remains 0/6.
MO-362289 is ready for statement-only submission, with proof on cef79db48764b905715712ae72ec4ab3673ddb5a.
No duplicate PR or issue was found. The unchanged upstream permission/browser
blockers were not retried. Other contributors' PRs #119041, #116825 and #117869
remain open and unmerged with unchanged heads. Search for author:asafsgit found
no upstream PR. The site profile could not be read this run; no fresh recognition
claim follows from that failed read.

Completed the requested bounded Erdős screen: #307 coprime variant has prior
solution claims/certificates, and #835/#1160/#647/#677/#850 have substantial
existing submissions or barriers. No new Erdős problem selected on prize/fame
alone. See screening-2026-11-30/STATUS.md, including source-access limitations.

New active candidate: MO-257538. No matching PR/issue found; full question with
all edits and comments read; no source answer returned. A sparse positive-term
power series restricts to separated Gaussian peaks on an analytic arc. The
proposed global smooth curve includes the exact endpoints and initial zero
segment requested by the source. Nine supporting Lean lemmas compiled with only
propext, Classical.choice, Quot.sound. These establish the monomial/Gaussian
identity, peak/positivity and tail bounds, NOT the infinite sum or the global
curve. See mo-257538/PROOF-PLAN.md, GaussianCore.lean, gaussian-check.log.
This is not a fourth complete proof or a submission. Next: prove summability,
uniform bound and discontinuity, then the full smooth curve and faithful statement.
Positive-coefficient and regular-curve conventions need explicit human review.
Do not assume source conclusions as hypotheses. Recheck literature and PRs.

Preserve the first three complete results and beta submission priority. Wait
for actual statement merge/review before dependent proof PRs. No informal issue
was posted, and no other contributor's work is counted as ours.

---

## Latest run — 30 November 2026, 02:49 Israel

COMPLETE LOCAL CHECKER SUCCESS: statements/mo-362289.lean and the assembled
480-line proofs/mo-362289.lean both passed the unmodified tools/check.sh.
The disproof uses only propext, Classical.choice, Quot.sound. Evidence:
statement-verdict.json and proof-verdict.json. There are now THREE complete
locally checker-accepted results; still ZERO credited solves and zero upstream
PRs from our prepared work.

The statement formalizes alternate formulation (2) for every positive finite
n, all nonnegative weights summing to one, the product beta law, an actual
nonnegative measurable density and the local regularity necessary for classical
logarithmic derivatives. It does not claim equivalence with global (1).
The full proof instantiates n=2, weights 2/3 and 1/3 via measurePreserving_piFinTwo,
proves the density and regularity, and obtains midpoint curvature >4.

Statement-only branch formalize-mo-362289: 35642c07ba4c157df378a1f4c6fe9729c31cef70,
based on fresh upstream 8bb77a6e35a42b9782bb6cb3c374883f3cdcfd18, contains only
statements/mo-362289.lean. Ready companion proof branch proof-ready/mo-362289:
cef79db48764b905715712ae72ec4ab3673ddb5a. Both files are preserved there.

One connector attempt to create the upstream statement PR returned 403 Resource
not accessible by integration. Normal browser fallback on the fresh comparison
returned GitHub's This page is taking too long to load. No PR was opened.
Do not loop on unchanged failures. Browser successfully displayed the saved proof.
PR-BODY.md preserves the submission text. When submission works, recheck duplicate
PRs, open only the statement, wait for review/merge, then revalidate the proof
against the actual merged statement before a separate proof-only PR.

Current source and join.txt reread this run; the original question still displays
no answer. Fresh PR/issue searches found no 362289 match. Other contributors'
#119041, #116825 and #117869 remain open/unmerged and unchanged. Human translation
review remains essential, especially source formulation (2), independence and
classical local regularity. Do not claim novelty or credit without verification.

Next research: bounded Erdős shortlist after this ready submission can proceed
no further. Prioritize untouched, tractable questions, full source and literature
checks; no prize-size-driven selection. The next run must read this newer status
rather than the older checkpoint embedded in the automation prompt.

---

Earlier checkpoint (superseded):

## Latest run — 30 November 2026, 01:43 Israel (29 November 23:43 UTC)

The concrete counterexample is now checked in RealDensity.lean. q is the real
conversion of sumPDF. q_is_density proves the actual map of the product beta
measure under (x,y) -> (2/3)x+y/3 equals volume.withDensity (ofReal q).
The conversion is justified by total mass one and almost-everywhere finiteness.
q_local proves q(x)=c*H(x-1/2) locally, with c>0. deriv_q, deriv_log_q and
log_q_second establish the genuine derivatives, and q_curvature_violation proves
  4 < deriv (deriv (fun x => Real.log (q x))) (1/2).
No density, derivative-interchange or curvature conclusion is assumed as an
extra hypothesis. All compiled against the pinned checkout, exit 0, standard
axioms only. Evidence: real-density-check.log; reproduce check-support.sh.

This is a checked concrete counterexample in research modules, NOT yet an
accepted source-statement formalization or full tools/check.sh submission.
Official-checker-complete proofs remain 2; credited solves remain 0.

NEXT: read current source and official submission rules, formulate the full
weighted-average conjecture faithfully (arbitrary finite family and weights,
with genuine independent beta laws, density and appropriate local regularity),
and instantiate the two-variable product-measure counterexample. Do not silently
replace the universal source statement by just our chosen witness. The present
q has local positivity and derivatives; provide the required regularity witnesses.
Consolidate the five research modules into permitted submission imports, remove
research print commands, pass unmodified tools/check.sh and axiom audit. Prepare
statement-only PR first; wait for review/merge before proof-only submission.

Fresh all-state PR/issue search found no 362289 match. #119041, #116825 and
#117869 remain open/unmerged with unchanged heads/comments. They are other
contributors' PRs, not ours. No repeated submission-permission attempts this run.
Continue prioritizing this result before bounded Erdős candidate screening.

---

Earlier checkpoint (superseded where noted):

## Latest run — 30 November 2026, 00:50 Israel (29 November 22:50 UTC)

Distribution.lean adds five checked theorems (32 supporting theorems total).
map_scaled_beta proves the law of (2/3)X has scaledPDF. weighted_sum_test and
map_weighted_sum prove that the map of the product beta measure under
(x,y) -> (2/3)x+y/3 equals volume.withDensity sumPDF, using Tonelli and
translation invariance. This establishes the independent weighted-sum law.
sumPDF_center proves, for |s|<1/12:
  sumPDF(1/2+s) = ENNReal.ofReal ((1/beta(1/2,1/2))*H(s)).
Thus the actual distribution and local normalization bridge are now checked.
Validation: bash research/mo-362289/check-support.sh, exit 0, all printed
axiom reports standard-only. Evidence: distribution-check.log. Existing
kernel linter warnings are non-fatal. No full official checker verdict yet.

NEXT: define the real density as sumPDF.toReal; prove local positivity and
transfer the second logarithmic derivative through the positive constant and
center translation. Handle density finiteness/real conversion honestly, give
a source-faithful statement for the original weighted-average claim, consolidate
modules and pass unmodified tools/check.sh. Do not assume the remaining
conclusion in the source statement. Review/merge statement before proof PR.

Fresh all-state PR and issue searches for 362289 returned no results. Other
contributors' #119041, #116825 and #117869 are still open/unmerged, same heads
and comments. Do not duplicate their statements; no upstream PR or credit for
asafsgit. The workflow rejection on #117869 remains unchanged.

Preserve user preference: original contribution and verified public recognition
over cash; after this proof, screen a bounded Erdős shortlist with full prior-work
checks. No substantial Millennium effort without a concrete opening.

---

Earlier checkpoint (superseded where noted):

# Left to Solve research — 30 November 2026, 00:16 Israel (29 November 22:16 UTC)

Owner: Asaf Steier / asafsgit. Goal: one verified credited solve, then five more.
Verified credited solves: 0. Complete proofs checked locally: 2. Our upstream PRs: 0.
User-facing tracker: [DASHBOARD.md](DASHBOARD.md).

## Current priorities

1. **MO-362289: finish the distribution bridge.** The three research modules now
   contain 27 compiled supporting theorems. This run added measure reflection,
   integrability, both differentiations under the beta integral, strict positivity,
   and the logarithmic second derivative. Lean proves `(log H)''(0) >= 9` for
   `H(s) = integral g(s+1/6-y/3) d betaMeasure(1/2,1/2)(y)`.
   All printed axiom reports contain only propext, Classical.choice, Quot.sound.
   This is NOT yet a source-faithful complete disproof: prove that the actual law
   of (2/3)X+(1/3)Y for independent beta variables has the locally scaled H density,
   then transfer the curvature result with correct normalization and center shift.
   Do not assume this bridge in the source statement. No matching PR or issue
   found in the all-state searches this run. See mo-362289/STATUS.md and
   mo-362289/integral-check.log. Reproduce with bash research/mo-362289/check-support.sh.
2. **MO-427112:** our complete real-k Laguerre proof remains locally checked at
   72b659ba25324e0e67ad4384c821585caf4a0316; original checkpoint f254a1a07c1903b3dc42cc9c49be1abc6d4d7534.
   Other contributor SudharsanAnimations has statement-only PR
   https://github.com/lefttosolve2/open-math-agents/pull/119041, still open/unmerged,
   head c3920004b4a587e674a50a6342d4191f22d99e2a, no review/comments returned.
   Do not duplicate. Await review/merge; prove the recurrence/sum bridge and
   specialize to natural k in the actual merged target, then re-run the unmodified
   checker before a separate proof-only PR. n>0 is essential (n=0 gives equality).
3. **MO-353659:** our complete locally checked disproof is preserved at
   081a515c8c7fc024eff6a9c86666f6045d4db908. Other contributors' statement #116825
   and disproof #117869 remain open/unmerged. This run newly inspected the bot
   comment on #117869: lint rejected it because the statement has not yet been
   reviewed and merged. This is a workflow rejection, not a mathematical verdict.
   Avoid duplicate statements and prioritize untouched work. No credit claim.

## Submission and preservation

Upstream connector creation previously returned 403; browser comparisons timed
out. No unchanged failures were retried this run. The pending statement review
and incomplete beta-distribution bridge determine the current next actions.

This run builds on project-status 4b34c8c18bed992db89053138b59770b45557b64,
which contains research checkpoint b1ff889cdddb707611891ac0f88be384464ee116.
Preserve concurrent changes. Save a durable checkpoint and fast-forward
project-status with an expected-head lease; never force-overwrite concurrent work.
Send Asaf a brief plain-English update after every hourly run, even incremental,
with what changed, the next step and blocker. Distinguish our work from others'
PRs and local checks from credit. Stop after six independently verified credited
solves or when Asaf asks. The research is not fully blocked.

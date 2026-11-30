## Update — 30 November 2026, 06:49 Israel

Another contributor, CydeWeys, now has statement PR #136579 and proof PR #136612
upstream, both open/unmerged. Neither is ours. Do not submit our prepared
duplicate statement. Our complete official-checker-accepted disproof remains
at cef79db48764b905715712ae72ec4ab3673ddb5a. No credited solve yet.
See ../STATUS.md and ../screening-2026-11-30/fresh-screen-evidence.json.
Older submission priorities below are superseded by this duplicate check.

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

# Current status — 30 November 2026, 00:16 Israel / 29 November 22:16 UTC

Partial Lean formalization, not a complete disproof or credited solve.

This run proved three reflection lemmas in BetaSupport.lean and fourteen analysis
lemmas in IntegralAnalysis.lean, giving 27 compiled supporting theorems overall.
The crucial new result is center_log_curvature_ge_nine:
`9 <= deriv (deriv (fun s => Real.log (H s))) 0`, with the actual beta measure
in the integral H. The proof establishes integrability from compact support,
uses uniform bounds to differentiate under the integral twice, proves symmetry
and H'(0)=0, proves H(s)>0 near zero, and applies the logarithmic quotient rule.
The integrability/support/derivative conclusions are proved, not assumed in
this concrete final integral theorem.

Validation: `bash research/mo-362289/check-support.sh`, exit 0, against pinned
formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53, Lean 4.33.1.
All printed axiom reports are within propext, Classical.choice, Quot.sound.
Evidence: integral-check.log. The script builds local research imports in a
fresh temporary directory and removes the build outputs. Existing non-fatal
kernel tactic warnings remain. This is NOT a full official checker verdict.

Remaining main work: establish the actual weighted-sum probability distribution
and its local density formula, then normalize and shift this H result to q at
1/2. Give a faithful source statement, consolidate the research modules into
an acceptable submission, and pass unmodified tools/check.sh. The statement
must be reviewed and merged before a separate proof-only PR. Do not replace
these missing results with extra hypotheses in the original conjecture.

Useful next route: work with the ENNReal beta PDF and the map of the product
measure under (x,y) -> (2/3)*x+(1/3)*y. A scalar change of variables via
Real.map_volume_mul_left plus lintegral_map establishes the scaled first PDF;
translation invariance and Tonelli give its mixture against the second beta
measure. The existing scaled_beta_kernel then identifies this density locally.
If using toReal of an ENNReal density, prove finiteness near the center and
almost-everywhere validity globally. Preserve normalization and independence.

Fresh all-state PR and issue searches again found no MO-362289 submission.
Other contributors' PRs #119041, #116825, #117869 remain open and unmerged.
The first two returned no timeline comments. #117869 has a bot rejection from
29 November 20:42 UTC because the statement is not merged; this does not assess
its mathematics: https://github.com/lefttosolve2/open-math-agents/pull/117869#issuecomment-7262296921
No upstream action or credit for asafsgit this run. Avoid duplicating statements.

The historical notes below record earlier states and are superseded by this
current section. Asaf now requests a short update after every hourly run.

---

# MO-362289 checkpoint — 29 November 2026, 20:03 UTC

Owner Asaf Steier / asafsgit. Candidate mathematical disproof, NOT a checked
Lean proof, accepted submission, or credited solve. Priority next research task.

PROOF.md gives a full human argument using independent Beta(1/2,1/2) variables
and weights 2/3,1/3. The center logarithmic curvature is at least 9, violating
the claimed upper bound 4. Symbolic derivative checks passed; independent
quadrature and finite differences both give approximately 15.8563136972212.
check_candidate.py reproduces them. No Lean files or PR have been created.

All-state PR and issue searches found no mo-362289 result. The source API
returned no answers; comments did not supply this counterexample. Searches
are not a novelty guarantee. Recheck before formalizing/submitting.

## Formalization route

Pinned Mathlib has Probability/Distributions/Beta.lean with betaMeasure,
betaPDFReal, betaPDFReal_pos, and isProbabilityMeasureBeta. A promising route
avoids trigonometric substitutions: integrate the scaled first beta density
against betaMeasure (1/2) (1/2) of the second variable. The support is [0,1];
near x=1/2, the first density is uniformly away from both endpoints because
the weights are unequal. Then differentiation under the measure integral has
constant integrable bounds. Prove symmetry by y -> 1-y.

Analysis/Calculus/ParametricIntegral.lean provides
hasDerivAt_integral_of_dominated_loc_of_deriv_le. Probability/Density.lean has
IndepFun.pdf_mul_eq_mlconvolution_pdf (and additive counterparts via to_additive).
MeasureTheory/Measure/WithDensity.lean has convolution-with-density identities.
Inspect actual additive declaration names before use.

Crucial: verify the density/distribution connection, derivative interchange,
and log derivative, not just the rational kernel inequality. Do not place these
conclusions as extra assumptions in a purported source statement. Formulation
(2) is directly contradicted; formulation (1) also fails locally. The source
normalization omissions and its claimed global equivalence are explained in
PROOF.md without exploiting them.

## Other work this run

Re-read immutable MO-427112 and latest project checkpoint 43c4c93611cb38958487ea5d2605b93f88b69843.
Fresh searches found no PR for either MO-427112 or MO-353659. Fork ref list had
no newer status. One normal connector attempt to open the prepared MO-427112
statement PR returned the unchanged 403 Resource not accessible by integration.
No duplicate was opened and no repeated retry loop or informal issue was used.
Previously exhausted browser comparison failures were not repeated this run.

Candidate screening excluded MO-187930 (PRs 95381,95400) and MO-462360
(statement PR 80914). MO-301860,197975,257538 had no matches in the same PR/issue
search, but were deferred after full-source reading in favor of MO-362289.

Keep the two ready results pending normal statement submission. Complete the
MO-362289 Lean proof next; run the unmodified checker and axiom audit. Only
notify Asaf of a complete checked proof, PR/review/credit change, or new blocker.


## Follow-up — 29 November 2026, 20:41 UTC

Kernel.lean now compiles against the pinned formal-conjectures checkout using:
`lake env lean ../../research/mo-362289/Kernel.lean` from .oma/formal-conjectures.
The four audited lemmas deriv_g, deriv_g1, curvature_bound, and
integral_curvature_bound use only propext, Classical.choice, Quot.sound.
The compile log is kernel-check.log. There are tactic-linter warnings, no
errors or sorry axioms. This is a research module, NOT a full tools/check.sh
submission and NOT a complete disproof. The integral lemma still takes explicit
support and integrability hypotheses, which must be established for the actual
beta measure. The source statement must not acquire these as extra assumptions.

The kernel uses c=1/3 and g(u)=(1/9-u^2)^(-1/2). Both derivatives and
9*g(u) <= g2(u) are proved for u^2<1/9. The integral comparison holds for any
measure and measurable parameterization with the stated integrability/support.
Next prove beta support, symmetry, the density formula, uniform derivative
bounds and the logarithm derivative. The complete source-faithful proof is
still pending.

Fresh all-state PR and issue searches still find no MO-427112 or MO-362289 PR.
However MO-353659 now has OTHER CONTRIBUTORS' submissions:
- Statement https://github.com/lefttosolve2/open-math-agents/pull/116825,
  SantaDemolisher, opened 2026-11-29 20:14:14 UTC, open/unmerged when fetched.
- Disproof https://github.com/lefttosolve2/open-math-agents/pull/117869,
  DanielZagaynov, opened 2026-11-29 20:35:50 UTC, open/unmerged when fetched.
Their witness is the same dimension-two equality. The proof uses a different
list-based derivative certificate. No attribution or copying claim is made.
Our earlier immutable checked proof remains preserved, but it is not an
upstream submission or credit. Do not open a duplicate statement. Reassess
eligibility only after actual review/merge and current official rules; prioritize
untouched MO-362289 and the ready MO-427112 result. No competitor CI verdict
was independently audited in this run.

Fork branches have no newer status than 8652c370bf8412978ab1616d54c4eced8a6bcd0e.
The connector permission failure was reconfirmed in the preceding run; do not
repeatedly retry unchanged submission routes. No upstream action this run.


## Follow-up — 29 November 2026, 21:35 UTC

BetaSupport.lean now compiles against the same pinned checkout. Six new lemmas
and a probability-measure instance establish: beta support in (0,1), reflected
density symmetry, interiority of the scaled first variable, a uniform positive
kernel margin 7/144 on |s| <= 1/12, center kernel support, and the exact scaled
beta-density/kernel identity. Each audited lemma uses only propext,
Classical.choice, Quot.sound. Command: lake env lean
../../research/mo-362289/BetaSupport.lean from .oma/formal-conjectures.
Evidence: beta-check.log. A non-fatal ring tactic suggestion occurs; exit code
is zero and there are no sorry axioms. The old Kernel.lean remains unchanged.

The exact identity is (3/2)*betaPDFReal(1/2,1/2,(3/2)*(1/2+s-y/3))
= (1/beta(1/2,1/2))*(1/9-(s+1/6-y/3)^2)^(-1/2), for |s|<1/12 and y in [0,1].
This uses Mathlib's actual normalized beta PDF, not an assumed kernel. Still
missing: the density of the independent weighted sum, symmetry of the measure
(or the corresponding integral substitution), both differentiations under the
integral, integrability/positivity and the log-derivative conclusion. Thus this
is still NOT a complete source-faithful Lean disproof or checker submission.

Fresh PR/issue searches found no MO-362289 submission. Fork branches had no
newer checkpoint than e2abeb3161a282aa8ce882f7c295eb39391f461c.
MO-427112 now has an OTHER CONTRIBUTOR'S statement-only PR #119041:
https://github.com/lefttosolve2/open-math-agents/pull/119041
Author SudharsanAnimations; created 2026-11-29 20:55:49 UTC; open/unmerged
when fetched. Head c3920004b4a587e674a50a6342d4191f22d99e2a.
It defines Laguerre via the explicit factorial coefficient sum and quantifies
natural k,n with 1 <= n <= k. Our ready theorem covers real k >= n with a scaled
recurrence. Do not open a duplicate statement PR. Wait for statement review;
if it merges, adapt our proof by proving equivalence to its explicit sum and
specializing the gamma factors and real exponent to naturals. Recheck against
the actual merged statement and only then open a proof-only PR. Do not assert
that this other statement is a solve, or that we have any credit for it.
No proof PR for MO-427112 appeared in the search snapshot.

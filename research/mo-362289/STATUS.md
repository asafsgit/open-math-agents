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

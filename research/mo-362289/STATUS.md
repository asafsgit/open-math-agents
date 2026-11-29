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

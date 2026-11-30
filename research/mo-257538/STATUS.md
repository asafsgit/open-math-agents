# MO-257538 research checkpoint — 30 November 2026, 04:28 Israel

Owner: Asaf Steier (asafsgit). Agent: OpenAI Codex.

NINETEEN supporting lemmas now compile in GaussianCore.lean with standard axioms
only (propext, Classical.choice, Quot.sound), exit 0. In addition to the earlier
monomial-to-Gaussian identity, the actual infinite series converges at every real
parameter (summable_peakTerm, summable_shifted), series_zero_le bounds its value
at zero by 1/2, series_peak_ge bounds its values at the centers below by 1, and
series_not_continuous proves it is not continuous at zero. These conclusions are
proved, not assumed. Reproduce with check-support.sh; see gaussian-check.log.

NOT YET COMPLETE: the uniform upper bound on the local arc, the global smooth
curve, genuine multivariate coefficient function and all original endpoint/zero-
segment conditions. These remain in PROOF-PLAN.md. This is not a fourth complete
proof, not a tools/check.sh result, not a submission, and not credit or verified
novelty. Do not submit the local arc alone.

Next: formalize the disjoint intervals and geometric bound to prove series(t)<2
uniformly. Then construct the smooth concatenation and prove every source
condition, resolving the positive-coefficient and regular-curve conventions.
The full source and comments were read in the preceding run; no answer returned.
Fresh all-state PR and issue searches still found no 257538 match. Literature
review remains best effort and must be renewed before a statement submission.

MO-362289 remains ready for statement-only submission when the previously
documented upstream access blocker changes. Other contributors' statement PRs
for the first two problems remain open/unmerged; do not duplicate them.

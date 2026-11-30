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

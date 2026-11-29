# Left to Solve research — 29 November 2026, 21:35 UTC

Owner: Asaf Steier / asafsgit. Goal: one verified credited solve, then five more.
No credited solve has been verified. Do not count local checks or statements.

## Current priorities

1. MO-362289: finish the beta-average counterexample. Kernel.lean and
   BetaSupport.lean now contain ten compiled supporting lemmas, all with only
   propext, Classical.choice, Quot.sound. The exact normalized beta-density
   connection and a positive uniform denominator margin are proved. The full
   convolution/distribution bridge, derivative interchange and final log
   curvature argument remain unfinished. See research/mo-362289/STATUS.md.
   No matching PR or issue found in fresh searches this run.
2. MO-427112: the complete real-k Laguerre proof remains locally checked at
   72b659ba25324e0e67ad4384c821585caf4a0316. Immutable original status is
   f254a1a07c1903b3dc42cc9c49be1abc6d4d7534. Another contributor now has
   statement-only PR https://github.com/lefttosolve2/open-math-agents/pull/119041,
   open/unmerged when fetched. It uses natural k and an explicit polynomial sum.
   Do not duplicate the statement. Monitor review/merge, then prove the required
   recurrence/sum bridge and specialize our theorem to the actual merged target.
   Re-run the unmodified checker before a separate proof-only PR.
3. MO-353659: our complete locally checked disproof is preserved at
   081a515c8c7fc024eff6a9c86666f6045d4db908. Other contributors have statement
   PR #116825 and disproof PR #117869, previously verified open/unmerged. Do not
   duplicate their statement. No credit or copying claim is made.

## Submission and preservation

Own-fork Git object writes work. Upstream connector creation previously returned
403 Resource not accessible by integration; browser comparisons repeatedly timed
out. Avoid retry loops. No upstream submission was attempted in this run because
MO-427112 now has a pending statement and MO-362289 is unfinished.

Prior checkpoint e2abeb3161a282aa8ce882f7c295eb39391f461c contains the kernel
lemmas. Earlier screening exclusions and exact searches remain in
research/screening-2026-11-29/STATUS.md. Retain full-source faithfulness,
independent checks, standard axiom audit, and statement review/merge before
proof submission. Notify only material results/review changes or an actionable
new blocker. Stop only after six independently verified credited solves or
Asaf asks to stop; work is not fully blocked while research remains possible.

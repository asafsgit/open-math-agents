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

# MO-512339 research — 30 November 2026, 10:37 Israel

Two complete partial results now pass Lean 4.33.1 with only propext,
Classical.choice and Quot.sound. Neither is the full original all-degree
ordinary-convolution target, an official checker submission, or credited solve.

1. `DegreeTwo.lean`, theorem `degree_two`: for all six nonnegative real inputs,
   F(x*y) >= F(x)F(y) for ordinary convolution of two length-three vectors.
   Thus C_2=1 works, including zeros and equality boundaries. The final module
   covers all 36 order pairs using 12 symmetry representatives and 14 leaf
   certificates. The audit has 40 standard-axiom reports, exit0, about8m24s.
   See degree-two-check.log, degree-two-verdict.json and DEGREE-TWO-NOTE.md.
2. `PrimeCyclic.lean`, theorem `no_prime7_constant`: the prime-modulus extension
   raised in the source comments is false already at n=2,N=7. A root u in (1,2)
   of u^3-u^2-2u+1 gives x=(1,u,1) and an explicit positive seven-entry y;
   the cyclic convolution is constant, F(x)>0, F(y)=686. The complete finite
   convolution bridge, root existence and primality/size conditions are checked.
   Eight axiom reports, exit0, about10s. See prime-cyclic-check.log,
   prime-cyclic-verdict.json and PRIME-CYCLIC-NOTE.md.

These are checked results about subquestions. Their originality has NOT
been established. Do not claim new mathematics, public
acceptance, a fourth full source solve, or credit from these local results.
The unrestricted cyclic version already has ArchiMa's answer; the ordinary
version and its quantification over all degrees remain unresolved here.

## Reproduce

Use the existing pinned `.oma/formal-conjectures` checkout at
9097e2f90e66d2f6244209cb1c07f7120d17ec53 (Lean4.33.1).
Run `bash research/mo-512339/check-support.sh` for degree one, degree two and
the prime cyclic module. Single-threaded Lean and a memory allowance are used
because earlier parallel validation exhausted this environment's memory.
This is research-module validation, not unmodified tools/check.sh acceptance
of the full original problem. The three old complete source proofs retain
those earlier official-checker-local verdicts separately.

Exact certificate search is reproduced by order-cones.py, sos-probe.py and
split-sos-probe.py. Their JSON files are consumed by generate-degree-two.py.
The LP is only a search aid: rational residual coefficients and identities
are checked exactly, then independently by Lean. The final generator uses
Horner form and symmetry to reduce proof size. Regeneration in a separate
temporary directory reproduced the checked file byte-for-byte; see
generation-check.json. No floating-point assumption,
sorry, native_decide or extra axiom enters the resulting theorems.

## Submission and literature checks

Fresh exact-ID searches across all-state PRs and issues found no MO-512339
submission. The original question, answer and comments were reread. A bounded
primary-source literature screen is recorded in the two notes. Existing
trinomial-factor fairness claims are not quantitative bounds and are not used
as proof dependencies. Literature/priority review remains incomplete.

All seven tracked other-contributor PRs remain open/unmerged:
119041,116825,117869,136579,136612,133066,133682. None is asafsgit's submission
or credit. Their heads/owners and search evidence are in review-2026-11-30.json.
No duplicate PR, informal issue, or MathOverflow post was created. No repeated
unchanged failed submission-access attempt was made.

## Next bounded work

- Seek a structural lemma that could extend the ordinary bound beyond fixed
  degrees, or a concrete boundary counterexample family. A limited n=3 screen
  may test that route; do not spend successive runs merely enumerating degrees
  without a defensible path to the full source target.
- Obtain independent literature/mathematical review of the degree-two bound
  and prime cyclic construction before claiming novelty or recognition.
- Monitor actual statement review/merge, particularly Laguerre PR119041. Its
  explicit factorial-sum/natural-k formulation differs from our recurrence/
  real-k proof; adapt and recheck only against the actual merged statement.
- Continue the untouched-candidate search, including a bounded Erdős screen
  when choosing another target. Preserve precise human/AI attribution.

Counts remain **three full source proofs checked locally, 0/6 verified
credited solves**, with no upstream PR from our prepared work.

---

Historical prior research snapshot:

# MO-512339 research — 30 November 2026, 09:14 Israel

Source: https://mathoverflow.net/questions/512339
No matching all-state PR or issue found this run. Full source, answer and comments
read via StackExchange API and web. This is an exploratory target, not a solve.

The original question asks for each degree n a positive C_n with
F(x*y) >= C_n F(x)F(y) for ordinary coefficient convolution of nonnegative
vectors, F(x)=(sum x)(sum x^3)-(sum x^2)^2. The source's separate cyclic
version is already disproved in ArchiMa's answer, using an alternating vector.
Do NOT submit that known counterexample or infer the ordinary version is false.
The source comments discuss C_1=8 and a potential optimum about8.41112.

## Checked baseline
DegreeOne.lean proves F(a*c,a*d+b*c,b*d)>=F(a,b)F(c,d) for every
nonnegative a,b,c,d, including zeros. This gives the modest constant C_1=1.
Four order cases reduce the difference to polynomials in nonnegative variables
with nonnegative coefficients. Ring identities and positivity are kernel-checked.
Two additional identities connect f2/f3 to the source's moment definition.
Reproduce: bash research/mo-512339/check-support.sh. Exit0; all three public
axiom reports use only propext, Classical.choice, Quot.sound. Nonfatal linter
warnings remain. No sorry or assumed inequality in these proofs.
This is supporting research, NOT the full quantification over n, not a run of
the official submission checker and not a novel degree-one result.

## Numerical exploration
probe.py uses seed512339, scipy L-BFGS-B, forty starts per n=1,2,3, simplex
normalization via logits[-20,20]. F is evaluated as a sum of nonnegative pair
terms to avoid catastrophic cancellation. Best sampled ratios are about
8.4111200153,4.9336350181,3.7636925996 respectively. See probe.json.
These are sampled upper bounds on the possible optimal constants, NOT proven
lower bounds, global minima or evidence that a positive constant must exist.
No counterexample found in this small bounded search. Boundary faces and
arbitrarily small coefficients are not exhausted.

Next concrete step: for n=2, analyze boundary supports and seek an exact
nonnegative-polynomial certificate for a conservative positive constant.
Stop or defer if this requires the unresolved general unfair-polynomial
conjecture without a defensible opening. Check newer literature, including
trinomial-factor results, before claiming any novelty. No upstream submission
until the faithful whole target has a full checked proof and human statement
review/merge. Keep source attribution accurate.

## Other candidates screened this run
MO-120175: PRs18290/11550; MO-512119: PRs113062/4831;
MO-298012: PRs26963/20484. Exclude duplicates.
MO-296328: no matching PR/issue; source already has an answer using parity
and discriminants, so no fresh solve claimed; valuation subquestion not resolved
by this screen. MO-108530: no matching PR/issue; source identifies the classical
permanental-dominance conjecture. No defensible new route; defer. Distinguish
it from stronger permanent-on-top assertions already disproved.

The ongoing Laguerre statement and beta statement/proof PRs119041/136579/136612
remain open/unmerged, unchanged, by other contributors. No new review or credit.
Counts remain three complete locally official-checked proofs and 0/6 verified
credited solves. This degree-one lemma is not a fourth complete result.

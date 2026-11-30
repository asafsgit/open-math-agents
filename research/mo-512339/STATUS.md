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

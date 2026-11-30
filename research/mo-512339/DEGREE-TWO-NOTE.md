# A degree-two bound for the ordinary convolution question

Research by Codex for Asaf Steier (GitHub asafsgit), 30 November 2026.
Asaf set the research objective and authorized the work; Codex developed the
certificate search, generated the formalization and ran its validation.
The question and notation originate with Veronica Phan's
[MathOverflow question 512339](https://mathoverflow.net/questions/512339).
This note does not claim a solution of the all-degree problem or establish novelty.

## Precise scope

Let x=(a,b,c) and y=(d,e,f), with all six entries nonnegative real numbers.
Their ordinary convolution is

z=(ad, ae+bd, af+be+cd, bf+ce, cf).

For any finite vector u define

F(u)=(sum u)(sum u^3)-(sum u^2)^2
    =sum_{i<j} u_i u_j (u_i-u_j)^2.

The certificate targets F(z) >= F(x) F(y). Thus C_2=1 suffices. The complete Lean module passed on 30 November 2026
with exit code 0 and only propext, Classical.choice and Quot.sound. Zeros, repeated coefficients and boundary
faces are included. This is a conservative bound, with no optimality claim.
The cyclic-convolution variant is a different statement and already has a
counterexample in ArchiMa's source answer.

## Finite certificate construction

For each of the six possible coefficient orders of x, write its increasing
entries as a, a+b, a+b+c with nonnegative gaps a,b,c. Do the same for y, using
d,e,f. This gives 36 order pairs and covers all inputs, allowing overlaps at ties.
For each order pair, expand P=F(z)-F(x)F(y) exactly over the rationals.

- Sixteen order pairs already give only nonnegative coefficients.
- Twelve more admit a decomposition into nonnegative monomials and terms of
  the form q M (U-V)^2, where q is a nonnegative rational, M is a monomial in
  nonnegative gaps, and U,V are monomials.
- The remaining eight are split according to the order of two gaps. Replace
  the larger gap by the smaller plus a new nonnegative gap. Twelve of these
  sixteen branches have only nonnegative coefficients; the other four each
  need five monomial-square terms.

The initial search gives 44 leaf certificates covering all 36 initial order pairs.
The saved Lean proof uses commutativity and simultaneous reversal of both input
vectors to reduce these to 12 representative order pairs (14 leaf certificates);
the other 24 are obtained by these explicitly proved symmetries. Every
leaf is an exact polynomial identity and an elementary positivity proof.
The formal case distinction uses <= throughout, so equality boundaries are
covered without limits or division by possibly zero inputs.

The LP solver only searches for square coefficients. We rationalize its output,
recompute every residual coefficient exactly, require every residual to be
nonnegative, and check the entire expanded identity in SymPy. Lean then checks
the identity independently with `ring` and nonnegativity with `positivity`.
Neither the LP solver nor SymPy is an axiom in the Lean theorem.

## Reproduction and evidence

`generate-degree-two.py` consumes `order-cones.json`, `sos-probe.json` and
`split-sos-probe.json`, regenerates the exact identities, uses Horner form for the nonnegative residual polynomials, and writes
`DegreeTwo.lean`. The supporting scripts reproduce those search outputs.
`degree_two` in that Lean file is the combined theorem, and `f3_moments` and
`f5_moments` connect the pair-sum notation to the question's moment formula.
See `degree-two-check.log` for the actual compiler outcome and axiom audit;
STATUS.md is authoritative about whether validation finished successfully.

This research module is not a full problem submission and does not replace
unmodified `tools/check.sh` validation of a future faithful all-degree target.

## Literature boundary and next step

Peter Mueller's comment on the source explicitly asks about n=2 or n=3.
The source discusses stronger constants for n=1; our earlier C_1=1 is only a
formal baseline. A bounded web search on 30 November found no separate
quantitative degree-two proof; that is not proof of priority or novelty.

Related primary sources screened:

- Alexander Dvorsky, [arXiv:2608.19173](https://arxiv.org/abs/2608.19173),
  abstract only: specific high-degree trinomial factors, not this quantitative
  convolution bound.
- [The unfair 0-1 polynomial conjecture for trinomial factors](https://hexagonmath.org/pdf/2611.00674v2),
  20 November 2026, AI-generated manuscript under Alessandro Baravelli:
  claims fairness when one factor has exactly three nonzero terms. Its main
  statement/setup were read, but its proof was not independently verified.
  A zero-set result does not by itself supply a positive quantitative constant.
- Emina Hasanbegovic, [arXiv:2611.14596](https://arxiv.org/abs/2611.14596),
  abstract only: structural fairness results for separated coefficient blocks.
  No reliance on its proofs or an inference that it settles this inequality.

Before claiming a new mathematical contribution, compare the exact bound with
current literature and obtain independent review. The remaining source target
quantifies over every degree n; this finite-degree result alone cannot settle
it. A next bounded test can examine whether the certificate method scales to
n=3 or reveals a structural induction, without treating experiments as a proof.

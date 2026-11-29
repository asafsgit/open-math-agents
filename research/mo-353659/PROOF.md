# MO-353659: a dimension-two counterexample

Source: https://mathoverflow.net/questions/353659 (user42804, 2020).
Research by Asaf Steier (asafsgit), assisted by OpenAI Codex, 29 November 2026.

This note concerns the displayed differential-expression inequality, not the
different polytope barycenter question linked by its author. No novelty or
official acceptance is asserted.

Set n=2 and j=1 in the source's one-based notation. Then y1=y2=3,
f1=2x-y, f2=2y-x, and D=partial_x^2 (partial_x+partial_y)^2 partial_y^2.
Only the homogeneous degree-six part H of J-J1 matters at the origin.
Direct expansion of the source series gives

H = (2187/4480) * (28 x^6 - 40 x^5 y + 34 x^4 y^2
  + 52 x^3 y^3 - 112 x^2 y^4 + 124 x y^5 - 57 y^6).

Consequently,

D H = (2187/4480) * (48*34 + 72*52 - 48*112) = 0.

The claimed strict positivity fails. This uses n=2, inside the intended
domain of the related source, and does not depend on an n=0/1 convention.

## Independent calculation

Writing the series factors as integrals of exp(t*f), the same expression is
the integral over the full square [0,3]^2 of
(t1-2)(2t1-t2)^2(t1+t2)^2(2t2-t1)^2. Its exact value is zero.
The unweighted mass is 675783/280 and its first moment is twice that value.
The original polytope additionally restricts the signs of the linear forms;
that restriction is absent from the series in MO-353659. Therefore the
author's asserted equivalence must not be silently imported into our statement.

## Formalization convention requiring human review

The Lean statement uses Taylor polynomials through degree n(n+1), exactly the
order of D, with rational coefficients. Each omitted term has degree greater
than the derivative order, so it cannot affect the constant term. The source
parameters ybar are integers. The polynomial derivatives are Mathlib's pderiv;
the product of squared interval-direction derivatives is represented by a fold.
The finite truncation argument is explained in the statement, but is not a
separate formal theorem connecting to analytic infinite sums. Review must
explicitly assess this translation before a proof-only submission.

## Prior-art and duplicate checks

- Upstream PRs, all states, and issues: exact query 353659 returned no matches.
- formal-conjectures issues/PRs: 353659 or 353415 returned no matches.
- Source page has no answer in the retrieved version.
- Palomar results query mo-353659 returned an empty entries list (revision 1611).
- Exact-title and identifier web searches did not locate a prior result for
  this displayed differential expression.
- Related prior work **must be disclosed**: Johnny Lenn Fonseca's *Overflow
  Problem*, https://sites.math.rutgers.edu/~zeilberg/EM20/JOHNNY/Notes6.pdf,
  studies MO-353415 and reports counterexamples for related root-system
  barycenter questions, including type A4. It does not mention MO-353659.
  This is not sufficient evidence of novelty for our result.
- The related MO-353415 also has a statement PR, upstream #87197. Do not
  submit our calculation as a solution of that different target.

## Screening other candidates

Avoid duplicates: MO-451831 has PRs 59360 and 68144 plus prior-art review
111132; MO-217457 has multiple PRs including 28432 and 105489; MO-419169
has 46893 and 51609; MO-278981 has 88449, 90280 and 90303; MO-456683 has
83227 and 84773; MO-160467 has 81659 and 83456; MO-211049 has 80504 and
80507. MO-255215's author explicitly says in a 2016 edit that he proved it.
MO-325886 is an infinite determinant/product identity and was deferred as
less tractable. MO-255880 asks for a bound rather than a precise conjecture,
so it was not selected for a quick claimed solve.

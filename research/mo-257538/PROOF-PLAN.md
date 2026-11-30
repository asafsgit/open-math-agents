# MO-257538: sparse Gaussian peaks on a smooth curve

Research derivation, 30 November 2026. Asaf Steier / OpenAI Codex.
**Not a complete Lean proof, not submitted, and no novelty or credit claim.**

Source: [Raphael B's question and edits](https://mathoverflow.net/questions/257538/continuity-and-possibly-smoothness-of-a-multivariable-powerseries-with-positiv), 18 December 2016. The Stack Exchange API returned no answers and seven comments on this run. The comments discuss the curve's location and endpoint convergence, not a solution. All source conditions below must be retained in any submission.

## Proposed counterexample

For n >= 2, put p_n=8^n, q_n=16^n, r_n=2^(-n). Define the sparse two-variable power series

    F(x,y) = (1/4) sum_{n>=2} exp(-4^n) (2x)^(8^n) (2y)^(16^n).

Every nonzero coefficient is positive; other coefficients are zero. All exponents in both coordinates are positive, so F vanishes on both coordinate axes wherever evaluated term by term. The series has a nonempty open convergence region: for |2y|<1 and any fixed x, the negative contribution of 16^n log|2y| eventually dominates the 8^n term. The endpoint axes also converge termwise to zero.

On the analytic arc

    gamma(t) = (exp(2t)/2, exp(-t^2)/2),  -1/8 <= t <= 1/8,

exact completion of the square gives

    4 F(gamma(t)) = sum_{n>=2} exp(-16^n (t-r_n)^2) =: S(t).

The identity is now covered by sparse_monomial_identity in GaussianCore.lean. It is not a numerical approximation.

## Uniform bound and convergence (informal proof, still to formalize)

Let I_n=[(3/4)r_n,(5/4)r_n]. These intervals are pairwise disjoint: the upper endpoint for n+1 is (5/8)r_n, strictly below (3/4)r_n. Thus for any real t there is at most one n for which t belongs to I_n.

Outside I_n, |t-r_n| >= r_n/4, hence

    exp(-16^n(t-r_n)^2) <= exp(-4^(n-2)) <= exp(-(n-1)).

Here 4^(n-2) >= n-1 for n>=2, by induction. The geometric majorant sums to 1/(e-1)<1. The exceptional term, if present, is at most 1. Consequently the series converges for every real t and

    0 < S(t) < 2,   so 0 < F(gamma(t)) < 1/2.

This argument controls the infinite tail; a sampled plot would not suffice.

At zero, 4^n >= n for n>=2, and therefore

    S(0) = sum_{n>=2} exp(-4^n)
         <= sum_{n>=2} exp(-n) = 1/(e(e-1)) < 1/2.

For every n>=3, r_n is on the arc and its own summand is exactly 1, so

    F(gamma(r_n)) >= 1/4,    whereas F(gamma(0)) < 1/8.

Since r_n -> 0, the restriction of F to this analytic arc is not continuous at gamma(0). It therefore cannot be smooth there.

## Meeting the endpoint and zero-segment conditions

The local arc alone is NOT the full source counterexample. A complete smooth map can be built by traversing the following pieces in this order. Set a=1/8, x_+=exp(2a)/2, x_-=exp(-2a)/2 and y_*=exp(-a^2)/2.

1. The horizontal axis segment from (1,0) to (x_+,0).
2. The vertical segment from (x_+,0) to gamma(a)=(x_+,y_*).
3. The analytic arc gamma(t), traversed with t decreasing from a to -a.
4. The horizontal segment from gamma(-a)=(x_-,y_*) to (0,y_*).
5. The vertical axis segment from (0,y_*) to (0,1).

Use an increasing C-infinity step function, flat to every order at 0 and 1, to parametrize each piece on a successive unit interval. For example h(s)=b(s)/(b(s)+b(1-s)), where b(s)=exp(-1/s) for s>0 and 0 otherwise. Constant extensions and flat endpoint jets make the concatenation C-infinity. All coordinates are in [0,1), except the specified final endpoints (1,0) and (0,1). The first piece is a genuine segment on which F is zero, the middle arc is strictly positive, and both extremities give zero.

On piece 2 every coordinate is bounded above by that of gamma(a), so termwise positivity bounds F by F(gamma(a))<1/2 and proves convergence. Piece 4 is similarly dominated by gamma(-a). On pieces 1 and 5, each term vanishes. Thus F is everywhere convergent and strictly below 1 on the complete curve. The central discontinuity persists under the strictly monotone interior reparametrization.

The order matters: traversing the central arc the other way and then heading left can introduce a crossing. The construction above has nonincreasing x throughout and no such crossing.

## Translation questions to resolve before a statement PR

- The source's phrase "positive coefficients" must mean nonnegative coefficients with positive nonzero terms (as in its own example in the comments). Strict positivity of every multi-index coefficient, including the constant term, is incompatible with the required zeros. Make this convention explicit for human review.
- The smooth map above has zero velocity at joins. The source only says C-infinity curve, not immersion. If an everywhere-regular parametrization is required, justify smoothing the joins inside the regions of coordinatewise domination; do not silently claim that the flat parametrization is regular.
- This answers the continuity question negatively; it does not classify all possible boundary regularity. Do not recast the broad source as an unrelated special case or claim any author-stated conjecture has already been accepted by reviewers.
- The entire global curve, power-series coefficient family, convergence, bound, zero segment, positive segment and discontinuity must be proved. Do not make any of these desired conclusions extra assumptions.

## Lean work remaining

1. Pairwise disjoint geometric intervals and the uniform summable-tail estimate.
2. Summability on the whole local arc; tsum bounds; r_n -> 0 and discontinuity.
3. Genuine two-variable coefficient function and its sum matching the sparse series.
4. Smooth-step concatenation with all source conditions, including endpoints.
5. Human-reviewable faithful statement, full proof, unmodified tools/check.sh and axiom audit.

Update: nineteen supporting lemmas now compile. Summability for every parameter,
the center limit, series(0)<=1/2, peak values >=1 and discontinuity at zero are
proved in Lean. The uniform upper bound, coefficient-family bridge and global
smooth curve remain unfinished. This is not a fourth checked solve.

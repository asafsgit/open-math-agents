# MO-362289: candidate counterexample (not yet Lean-verified)

Source: https://mathoverflow.net/questions/362289/average-of-random-variables-is-more-log-concave
Author: Holden Lee, 5 June 2020. Investigated 29 November 2026.

## Claim and conventions

The source's formulation (2) asserts that for a weighted average of independent
Beta(1/2,1/2) variables, the density q satisfies -(log q)''(1/2) >= -4.
Independence is the natural intended reading; our counterexample uses independent
variables, so does not exploit the omitted explicit independence assumption.
Use the normalized beta density 1/(pi sqrt(x(1-x))) on (0,1). The source omits
the normalizing pi; this does not affect logarithmic derivatives.

Take two independent such variables X,Y and Z=(2/3)X+(1/3)Y. Both weights are
strictly positive and sum to one. The density is smooth on a neighborhood of
1/2. We derive (log q)''(1/2) >= 9, contradicting the proposed bound <= 4.

## Density calculation

More generally let 1/2 < a < 1, b=1-a, c=a/2. The variable aX has density
f_a(z)=1/(pi sqrt(z(a-z))) on (0,a). Write Y=(1+cos theta)/2 with theta uniform
on [0,pi]. Conditioning on theta gives, for |s| < (a-b)/2,

q(1/2+s) = (1/pi^2) integral_0^pi g(s-(b/2)cos theta) dtheta,
g(u)=(c^2-u^2)^(-1/2).

Indeed z=1/2+s-b(1+cos theta)/2 = c+s-(b/2)cos theta is in (0,a)
throughout this interval. This is the ordinary convolution density, not an
assumed substitute for the random variable's distribution.

On any smaller closed s-interval, |s-(b/2)cos theta| is uniformly less than c.
The integrand and its first two s derivatives are therefore continuous and
bounded on a compact rectangle. Differentiation under the integral twice is
valid by dominated convergence. The substitution theta -> pi-theta makes
q(1/2+s) even in s, hence q'(1/2)=0. Also q(1/2)>0.

## Exact curvature bound

For |u|<c, put d=c^2-u^2>0. Direct differentiation gives

g'(u) = u d^(-3/2),
g''(u) = (c^2+2u^2)d^(-5/2).

The pointwise inequality g''(u) >= g(u)/c^2 follows from

c^2(c^2+2u^2) - (c^2-u^2)^2 = u^2(4c^2-u^2) >= 0.

Integrating gives q''(1/2) >= q(1/2)/c^2. Consequently

(log q)''(1/2) = q''(1/2)/q(1/2) >= 1/c^2 = 4/a^2 > 4.

For a=2/3 this lower bound is 9. Thus -(log q)''(1/2) <= -9 < -4.
This refutes formulation (2) with a nonsingular, smooth density near the point
in question; it does not rely on ambiguity about derivatives at singularities.

It also refutes formulation (1). The transformed density is
p1(phi)=q(sin^2 phi)sin(2phi). At phi=pi/4, its logarithmic second derivative
equals (log q)''(1/2)-4 >= 5 > 0. Hence it fails log-concavity locally.
The source's claim of equivalence between a global log-concavity assertion and
a single center inequality is stronger than justified, but both fail here.

## Evidence and limits

Fresh all-state PR and issue searches for mo-362289 found no submission. Full
source and comments were retrieved through the Stack Exchange API and the web
page; the answers API returned no answers. Comments discuss the weights and
the midpoint definition, not this counterexample. Focused public searches did
not find an existing counterexample. This is not an exhaustive novelty claim.

check_candidate.py verifies the derivative formulas and polynomial identity
symbolically and computes the curvature by quadrature as a cross-check.
These calculations are NOT a Lean certificate or an accepted solve.

## Lean work still required

1. Give a faithful statement with normalized beta densities or independent
   variables and an actual density, not just an abstract integrand surrogate.
2. Prove the convolution/angle representation on an open neighborhood of 1/2.
3. Prove both differentiations under the integral using uniform bounds.
4. Prove symmetry, strict positivity, kernel curvature bound, and the logarithm
   chain rule at the center. Instantiate weights 2/3 and 1/3.
5. Pass the unmodified checker and axiom audit. Then, and only then, call it a
   locally checked disproof. Follow statement review/merge before proof PR.

The probability-to-integral bridge and derivative interchange must not be
assumed as hypotheses of the source conjecture merely to simplify the proof.

## Formalization progress — 30 November 2026, 00:16 Israel

Steps 3 and 4 above are now proved for the beta-measure kernel integral H in
IntegralAnalysis.lean, including both derivative interchanges, positivity,
symmetry and `(log H)''(0) >= 9`. The normalized single-beta/kernel algebra
is in BetaSupport.lean. Steps 1, 2 and 5, and transferring the result to the
actual weighted-sum density, remain pending. This is still not a complete
Lean disproof. See STATUS.md and integral-check.log for reproducible evidence.

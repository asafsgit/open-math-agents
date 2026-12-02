# Pascal positivity through order sixteen and a discrete induction criterion

2 December 2026. Asaf Steier directed the research. Codex derived the induction criterion, audited the certificates, and ran the arithmetic checks. [Original question](https://mathoverflow.net/questions/515594) · [Previous proof through order fifteen](DISCRETE-POSITIVITY.md).

## Order sixteen

Every strictly separated Pascal minor through order 16 is positive for every real exponent \(r\ge1\). The reduced Wronskian of order 16 has positive constant and all nonzero coefficients positive after the substitutions \(t=17+x\), \(r=1+A\). The lower Wronskians are positive on that same domain. This proves positivity of the solid order-16 minors with row–column gap at least two. The solid gap-one case is a positive rescaling of the minor on rows 16 through 31 and columns 0 through 15. Two interval computations cover its full exponent interval from one to two, including the new independent partition into 512 cells. For exponents at least two use the [preceding argument](STRICT-POSITIVITY.md) based on the cited Le Roy zero theorem. Fekete's lemma in both orientations extends the solid cases to all separated minors.

The [reduced polynomial checker](check-reduced-wronskians.py), [integer checks](order-sixteen-polynomial.txt), and [interval result](order-sixteen-interval.txt) give reproduction details. This is a local mathematical result with computer-assisted certificates and no Lean verification.

## Exact boundary for the real-coordinate method

At \(t=16\) the polynomial for the order-16 Wronskian has exactly two sign variations in \(A=r-1\). The checker evaluates exact rational signs at the four exponents \(1.00009406,\ 1.00009408,\ 1.30702,\ 1.30703\). They are \(+,-,-,+\), respectively. By the intermediate value theorem and Descartes' rule of signs, there are exactly two simple positive roots in \(A\), one in each of the specified brackets. The Wronskian is negative between them. Coalescing real row coordinates can therefore give negative evaluation determinants in this range. The original question imposes integer indices, where the order-16 result above applies.

## An induction target for arbitrary orders

With falling factorials \(p_j\), let \(B_k(s)=\det(p_j(s+i)^r)_{i,j=0}^{k-1}\), and \(B_0=B_1=1\). For positive adjacent values of \(B_k\), define
\[
 R_k(s)=\frac{B_k(s-1)B_k(s+1)}{B_k(s)^2},\quad
 E_k(s)=(s+k)^r-s^r R_k(s),\quad
 L_k(s)=-\log R_k(s).
\]
The solid condensation identity in the previous note becomes
\[
 B_{k+1}(s)B_{k-1}(s)=B_k(s)^2 E_k(s).
\]
For a positive sequence \(g\), denote its discrete log curvature by
\(\ell_g(s)=2\log g(s)-\log g(s-1)-\log g(s+1)\). In the domain where the three neighboring identities are defined it follows that
\[
 L_{k+1}(s)-L_k(s)=L_k(s)-L_{k-1}(s)+\ell_{E_k}(s).
\]
Consequently a proof of \(\ell_{E_k}(s)\ge0\) at \(s\ge k+2\), conditional on the earlier positive orders and nondecreasing curvature in order, would suffice. The induction hypotheses at order \(k\) are \(B_k(s)>0\) for \(s\ge k\) and \(L_k(s)\ge L_{k-1}(s)\ge0\) for \(s\ge k+1\). For \(s\ge k+1\), \(R_k(s)\le1\) implies \(E_k(s)>0\) and the identity gives \(B_{k+1}(s)>0\). The curvature identity then proves the second hypothesis at \(s\ge k+2\). At the base \(R_1=1\) and \(E_1(s)=(s+1)^r-s^r=r\int_0^1(s+u)^{r-1}\,du\), a positive concave function for \(1\le r\le2\).

The [Arb scan](scan-induction-criterion.py) checked up to order 120, eight shifts at each order, and eight rational exponents in \((1,2)\). It certified 7,616 positive \(B_k\) curvature checks, 7,552 strict increases of curvature across orders, 7,680 positive \(E_k\) log-curvatures, and 7,680 positive ordinary concavity checks for \(E_k\). The last property is stronger when \(E_k>0\). There were no negative or undecided checks. [Full results](induction-criterion-grid.txt)

## Uniform large-shift curvature for each fixed order

Put \(N_k=k(k-1)/2\) and \(C_k(r)=r^{N_k}\prod_{j=0}^{k-1} j!\). The divided-difference expansion in the earlier [row-shift asymptotic proof](INTERVAL-AND-SHIFTS.md) gives
\[
 B_k(s)=C_k(r)s^{(r-1)N_k}F_k(1/s,r).
\]
Here \(F_k(0,r)=1\) and \(F_k(x,r)\) is jointly analytic near \(x=0\), uniformly for \(1\le r\le2\). Indeed all entries after normalization use \((1+c x)^r\) for finitely many fixed integers \(c\), and subtraction followed by division by the required powers of \(x\) removes analytic zeros. The Vandermonde formula at \(r=1\) gives \(F_k(x,1)=1\). Thus \(\log F_k(x,r)=(r-1)xH_k(x,r)\) for a jointly analytic \(H_k\), with uniform derivative bounds on a smaller neighborhood.

Using \(E_k=B_{k+1}B_{k-1}/B_k^2\) and \(C_{k+1}C_{k-1}/C_k^2=kr\), this gives
\[
 \log E_k(s)=\log(kr)+(r-1)\log s+(r-1)s^{-1}J_k(1/s,r)
\]
with the same analyticity properties. Twice differentiating with respect to the real variable \(s\) and integrating over the two adjacent unit steps gives
\[
 \ell_{E_k}(s)=(r-1)\big(s^{-2}+O_k(s^{-3})\big)
\]
uniformly on \(1\le r\le2\). Hence the sufficient curvature inequality holds at all sufficiently large shifts for each fixed order. The argument does not give a bound that controls all shifts starting at \(s=k+2\) uniformly in the order. That boundary range remains a proof obligation.

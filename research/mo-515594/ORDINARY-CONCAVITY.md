# Eventual ordinary concavity of the Pascal induction factor

2 December 2026. Asaf Steier directed the research. Codex derived the expansion and checked it with exact polynomial arithmetic and interval certificates. [Source question](https://mathoverflow.net/questions/515594) · [Earlier induction criterion](INDUCTION-CRITERION.md) · [Positivity through order 20](PACKED-WRONSKIANS.md).

## Result

For each fixed \(k\ge2\), there is a shift threshold independent of \(r\in[1,2]\) beyond which the induction factor \(E_k(s)\) is positive and ordinarily concave in the real shift \(s\). For \(1<r\le2\) this concavity is strict. Ordinary concavity implies the log-concavity needed by the discrete induction once the values are positive. The earlier asymptotic result established eventual log-concavity. The ordinary version is stronger, including at the upper endpoint \(r=2\), where the leading term alone has zero ordinary curvature.

## Derivation

Use the notation and condensation identity of the preceding proof:
\[
 B_k(s)=\det\big(p_j(s+i)^r\big)_{i,j=0}^{k-1},\qquad
 B_{k+1}(s)B_{k-1}(s)=B_k(s)^2 E_k(s),
\]
with \(p_j\) the monic falling factorial and \(B_0=B_1=1\). Set \(N_k=k(k-1)/2\). The normalized analytic expansion at \(1/s=0\) gives
\[
 \log B_k(s)=\log C_k(r)+(r-1)N_k\log s+\frac{u_k(r)}s+O_k(s^{-2}),
 \qquad C_k(r)=r^{N_k}\prod_{j=0}^{k-1}j!.
\]
All analytic coefficients are uniform on \(1\le r\le2\). Write \(L_k(s)=2\log B_k(s)-\log B_k(s-1)-\log B_k(s+1)\). Then
\[
 L_k(s)=\frac{(r-1)N_k}{s^2}-\frac{2u_k}{s^3}+O_k(s^{-4}).
\]
Using \(E_k=(s+k)^r-s^r e^{-L_k(s)}\) yields
\[
 E_k(s)=rk\,s^{r-1}
 + (r-1)\Big(\frac{rk^2}{2}+N_k\Big)s^{r-2}
 + \Big(\frac{r(r-1)(r-2)k^3}{6}-2u_k\Big)s^{r-3}
 + O_k((r-1)s^{r-4}).
\]
To justify the factor \(r-1\) in the remainder, \(s^{1-r}E_k(s)\) is jointly analytic in \(1/s\) and \(r\) near \(1/s=0\) for \(r\in[1,2]\). This follows either from the ratio of the normalized \(B\)'s or from \(C_{k+1}C_{k-1}/C_k^2=rk\) and the analytic normalized determinants. At \(r=1\) it equals the constant \(k\) by the ordinary Vandermonde determinant. Its analytic tail after the quadratic term is thus divisible by both \(r-1\) and \((1/s)^3\). This also provides uniform derivative bounds for the displayed remainder.

Comparing the \(1/s\) coefficient of \(\log E_k=\log B_{k+1}+\log B_{k-1}-2\log B_k\) gives
\[
 u_{k+1}-2u_k+u_{k-1}=\frac{r-1}{2}\left(k+\frac{k-1}{r}\right).
\]
The zero initial values \(u_0=u_1=0\) give the closed form
\[
 u_k(r)=\frac{(r-1)k(k-1)}{12}\left(k+1+\frac{k-2}{r}\right).
\]
An [exact check](check-curvature-expansion.py) compares these coefficients with integer-exponent polynomials computed by condensation for \(r=1,2,3\) and \(k\le7\). [Check output](curvature-expansion-check.txt)

For clarity, put \(\alpha=rk^2/2+N_k\) and \(\beta=r(r-2)k^3/6-2u_k/(r-1)\), defining the quotient at one by the closed form. Twice differentiating the analytic expansion gives
\[
 E_k''(s)=(r-1)s^{r-3}
 \left[(r-2)\left(rk+\frac{\alpha(r-3)}s\right)
       +\frac{\beta(r-3)(r-4)}{s^2}+O_k(s^{-3})\right].
\]
The bracket multiplying \(r-2\) is positive for large \(s\), uniformly on \([1,2]\). For \(k\ge2\), \(\beta\) is bounded above by a strictly negative constant on \([1,2]\), since the first term in it is nonpositive and \(u_k/(r-1)\) is positive with a positive lower bound. Thus the second term beats the error uniformly even at \(r=2\). The expansion also gives eventual positivity. At \(r=1\) there is equality. At \(r=2\) specifically,
\[
 E_k(s;2)=2ks+\frac{k(3k-1)}2-\frac{k^2(k-1)}{4s}+O_k(s^{-2}).
\]
The leading term instead gives eventual strict convexity for each fixed \(r>2\), so this ordinary-concavity approach naturally applies to the exponent interval where the Pascal problem still needs work.

## Finite interval certificates

The [interval verifier](certify-induction-curvature.py) now accepts cell count, Taylor order and precision explicitly. The [new interval results](curvature-extended-intervals.txt) cover additional near-boundary cases for the full exponent interval, with equality at \(r=1\). The prior [numerator and remainder proof](PACKED-WRONSKIANS.md#certifying-the-discrete-induction-inequality-across-an-interval) still applies.

The unresolved step is to control all near-boundary shifts uniformly in \(k\). This work has no Lean verification or venue acceptance.

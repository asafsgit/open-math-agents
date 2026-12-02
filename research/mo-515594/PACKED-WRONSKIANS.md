# Exact polynomial certificates for higher-order separated Pascal minors

2 December 2026. Asaf Steier directed the research. Codex developed and checked the faster polynomial calculation and audited the extent of the result. [Original question](https://mathoverflow.net/questions/515594) · [Earlier proof through order sixteen](INDUCTION-CRITERION.md).

## Result

Every strictly separated Pascal minor through order 20 is positive for every real exponent \(r\ge1\). Strict separation means that every selected row index exceeds every selected column index. The certificates are local mathematical results and have no Lean verification.

| Order | Continuous row threshold for consecutive columns | Remaining solid shifts checked on \([1,2]\) |
| ---: | ---: | --- |
| 17 | 17 | None |
| 18 | 20 | 18 and 19 |
| 19 | 20 | 19 |
| 20 | 22 | 20 and 21 |

At any displayed threshold the lower prefix Wronskians are also positive, including orders 14 and 16 at their earlier thresholds. Their positivity implies the evaluation determinants at distinct increasing row points are strictly positive by the previous zero-count argument. In a strictly separated integer rectangle, every remaining solid minor is a positive row and column rescaling of a consecutive block with column indices \(0,\ldots,k-1\) and rows \(s,\ldots,s+k-1\) for one of the listed smaller shifts. The [previous interval checks](solid-interval-certificate.txt) and [additional checks](solid-extra-intervals.txt) give the required signs on \([1,2]\). The [argument for exponents at least two](STRICT-POSITIVITY.md) covers all orders there via the cited Le Roy zero theorem. As before, Fekete's lemma in both row and column orientations passes from the solid signs to every separated minor.

## Exact quotient without multivariable division

The earlier consecutive-window recurrence expresses the reduced polynomial \(G_{k+1}(x,A)\) as an exact quotient \(N(x,A)/Q(x,A)\) of integer polynomials in \(x=t-(k+1)\) and \(A=r-1\). The polynomial \(G_k=P_k/r^{k-1}\) has exactly the sign of the Wronskian in the domain used here. The [new verifier](check-packed-wronskians.py) computes each shift in \(x\) one coefficient of \(A\) at a time. For the quotient it chooses \(M=1+\deg_x N\) and regards \(x^i A^j\) as \(z^{i+Mj}\), using FLINT's univariate integer polynomial division. It checks a zero remainder. It decodes the quotient by dividing each exponent by \(M\) and then multiplies by \(Q\) in the original two-variable ring. Acceptance requires exact equality with \(N\), so a carry between packed coefficients cannot produce an incorrect certificate. After translation of \(x\) by the stated threshold offset, each nonzero coefficient and the constant coefficient must be positive.

The [certificate log](packed-wronskian-certificate.txt) gives the degrees, coefficient counts and positive bounds. The order-17 result also passed an independent numerator check without division. With \(Q>0\), all 240,832 nonzero coefficients of the numerator at threshold 17 were positive. Its lowest and highest coefficients in \(r-1\) agreed with the closed formulas in the earlier argument after reduction. To reproduce from the initial values, use python-flint 0.9.0 and run `python check-packed-wronskians.py --max-order 20 --last-numerator-shift 2`.

The packed quotient calculation was terminated at order 20, so the order-20 certificate checks the numerator and denominator directly. At \(t=22+x\) the numerator has 602,756 strictly positive nonzero coefficients, including its constant term. The denominator is the shifted order-18 polynomial, whose coefficients and constant were independently checked positive in the same variables. The quotient is therefore positive throughout \(x,A\ge0\). This bypasses constructing the final polynomial while retaining exact arithmetic.

## Continuous obstruction persists at orders eighteen and nineteen

At \(t=19\) the polynomial \(G_{18}(t,r)\) in \(A=r-1\) has exactly two sign variations. Evaluation at \(r=1.001,\ 1.01,\ 1.1,\ 1.2\) gives \(+,-,-,+\). By Descartes' rule of signs and the intermediate value theorem, exactly two positive roots occur, and the Wronskian is negative between them. At \(t=18\) there are also exactly two positive roots, bracketed by \(r\in(1,1.00001)\) and \(r\in(1.2,1.5)\). The order-19 polynomial at \(t=19\) has exactly two sign variations and signs \(+,-,-,+\) at \(1.001,\ 1.01,\ 1.05,\ 1.1\). It is negative between its two roots as well. This establishes that the sufficient continuous method can fail even at the next integer shift. The boundary solid determinants use distinct integer rows and are covered by the interval certificates above. The source's arbitrary-order question in \(1<r<2\) remains open here.

## Certifying the discrete induction inequality across an interval

The earlier [induction criterion](INDUCTION-CRITERION.md) identified concavity of the positive factor \(E_k(s)\) as a sufficient route. The [new interval verifier](certify-induction-curvature.py) proves ordinary discrete concavity for orders 2 through 6 at the first four shifts beginning at \(s=k+2\) for the entire exponent range \(1\le r\le2\). An independent finer partition also certifies order 7 at shift 9. Earlier large-order grid checks only tested selected exponents. [Curvature certificate](induction-interval-certificate.txt)

Let \(d_j=D_k(s+j;r)\) denote the solid determinant with the common positive geometric scaling used for interval certification. Scaling cancels out in each ratio \(d_{j-1}d_{j+1}/d_j^2\). Put \(a_j=((s+k+j)/(s+k+1))^r\), \(q_j=d_j^2\), and \(v_j=q_j-d_{j-1}d_{j+1}\) for \(j=-1,0,1\). By the factorial scaling relation, \(E_k(s+j)/(s+k+1)^r=a_j v_j/q_j\). Thus the curvature inequality has the sign of
\[
2a_0v_0q_{-1}q_1-a_{-1}v_{-1}q_0q_1-a_1v_1q_{-1}q_0 .
\]
The factors \(q_{-1},q_0,q_1\) are positive for the certified sizes and shifts, by separated-minor positivity. The displayed numerator is entire in \(r\). On a unit circle about a real center in \([1,2]\) the normalized entries and the \(a_j\) have modulus at most one, so its modulus is at most \(8(k!)^6\). The verifier generates ball enclosures for the Taylor coefficients by condensation and bounds the tail using Cauchy's estimate. At \(r=1\), \(B_k\) is constant in the shift and the numerator is exactly zero. On the first cell the verifier factors out the scaled variable \(z=(r-1)/h\); for \(0<z\le1\) the Taylor tail divided by \(z\) is still bounded by \(8(k!)^6 h^m/(1-h)\) after \(m\) coefficients. This avoids a loss of strictness at the endpoint. All remaining cells are certified without that factor-out.

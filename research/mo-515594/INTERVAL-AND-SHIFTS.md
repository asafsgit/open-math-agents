# Pascal minors on the full exponent interval [1, 2]

2 December 2026. Asaf Steier directed the research. Codex derived the shifted-row asymptotic, implemented the interval verifier, and ran the checks. [Original question](https://mathoverflow.net/questions/515594) · [Earlier proof for exponents at least two](STRICT-POSITIVITY.md).

## Uniform positivity under large row shifts

Fix two strictly increasing lists of nonnegative integers $u=(u_0,\ldots,u_{k-1})$ and $b=(b_0,\ldots,b_{k-1})$. Let $D_h(r)$ be the determinant of $\big(\binom{h+u_i}{b_j}^{r}\big)_{i,j}$. Write $s=k(k-1)/2$ and $\Delta(v)=\prod_{i<j}(v_j-v_i)$. Then, as the integer $h$ tends to infinity,

$$
D_h(r)=\frac{h^{r\sum_j b_j-s}}{\prod_j (b_j!)^r}
\left(\frac{r^s\Delta(u)\Delta(b)}{\prod_{m=0}^{k-1}m!}+O(h^{-1})\right),
$$

uniformly for $r$ in any fixed compact subinterval of $(0,\infty)$. In particular, for each fixed pattern $u,b$, all sufficiently large shifts have positive determinant simultaneously for every $r\in[1,2]$. This controls row shifts. The merged Lean proof for this problem instead covers eventual positivity as the exponent increases for a fixed minor.

To prove the formula, put $x=1/h$ and scale column $j$ by $(b_j!)^r h^{-rb_j}$. The resulting entry is the evaluation at $u=u_i$ of $\prod_{\ell=0}^{b_j-1}(1+(u-\ell)x)^r$. Its coefficient of $x^m$ is a polynomial in $u$ of degree at most $m$. The coefficient of $u^m$ is $\binom{r b_j}{m}$, because the highest-degree terms are those obtained by replacing each $u-\ell$ by $u$, yielding $(1+ux)^{r b_j}$. Left multiplication by the inverse of the Vandermonde evaluation matrix $(u_i^m)_{i,m=0}^{k-1}$ converts evaluations of polynomials of degree below $k$ to coefficient vectors. Consequently row $m$ of the transformed matrix vanishes to order at least $m$ in $x$, and after division by $x^m$ its limiting entries are $\binom{r b_j}{m}$. The determinant of this limiting matrix is $r^s\Delta(b)/\prod_{m=0}^{k-1}m!$, by the leading coefficients of the binomial polynomials. Restore the Vandermonde determinant, the power $x^s$, and the column scalings. All power-series expansions used here are analytic on a common neighborhood of zero with uniformly bounded Taylor remainders on compact exponent intervals. That proves the stated uniform asymptotic.

## Certified signs for finite patterns

The [interval verifier](certify-separated.py) checks full closed exponent intervals with FLINT Arb, whose real balls enclose the exact results. It certified all 561 separated minors of orders 4 and 5 with row and column indices between 0 and 11 inclusive, as well as the 24 contiguous examples of orders 4 through 9 with column start zero and row start from the order through the order plus three. The two samples overlap in seven minors, giving 578 distinct certified minors. These are rigorous finite-pattern checks across all real exponents in $[1,2]$. They do not settle arbitrary row and column lists.

For a fixed minor, collect the signed multiplicities $w_\nu$ of its positive integer permutation products $p_\nu$, and divide the determinant by $M^r$ for the largest surviving product $M$. The normalized function is $F(r)=\sum_\nu w_\nu b_\nu^r$, $b_\nu=p_\nu/M\le1$. Take a subinterval with center $c$ and radius $h$. Given Taylor order $J$, evaluate the ball enclosures of $d_j= h^j F^{(j)}(c)/j!$ for $0\le j\le J$. The absolute remainder is bounded by

$$
\frac{h^{J+1}}{(J+1)!}\sum_\nu |w_\nu| b_\nu |\log b_\nu|^{J+1}
$$

because $b_\nu^r\le b_\nu$ on $[1,2]$. Thus strict positivity of the enclosure for $d_0-\sum_{j=1}^J |d_j|$ minus that bound certifies the entire subinterval. The verifier bisects wherever this sufficient test fails and requires coverage of the whole interval. Tests used Taylor order 20 and 256-bit balls. [Reproduction and output summary](certificate-summary.txt).

A simpler power-majorization argument does not apply to all these matrices. For the separated order-four minor with rows 4,5,6,7 and columns 0,1,2,3, the sum of the three largest products from even permutations is 595 smaller than the sum of the three largest products from odd permutations, even though the determinant is positive.

The general nonvanishing question for $1<r<2$ remains open here. A next step for fixed patterns is to make the large-shift threshold effective and join it to a finite interval check. The asymptotic and certificates are research results without Lean or venue verification.

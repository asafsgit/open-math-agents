# Strict positivity for real Pascal powers at least two

2 December 2026. Asaf Steier directed the research. Codex screened the source and submissions, derived the finite-minor argument below from the cited zero theorem, and ran a numerical check in the remaining interval. [MathOverflow 515594](https://mathoverflow.net/questions/515594) · [Kabluchko and Marynych, arXiv:2611.40129](https://arxiv.org/abs/2611.40129).

The current MathOverflow question has two parts. It asks for strict positivity of every separated minor for positive exponents and separately asks for nonvanishing for real exponents above one. Another contributor's [merged Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/mo-515594.lean) contains a small-exponent counterexample, the separated $3\times3$ result for exponents at least one, and eventual positivity for each fixed minor. Those are the targets of the [merged statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-515594.lean). The remaining interval of the source's second question is not a theorem in that statement.

## Uniform positivity for $r\ge 2$

The cited preprint shows that the entire Le Roy function $F_r(z)=\sum_{j\ge0}z^j/(j!)^r$ has infinitely many zeros, all negative, for every real $r\ge2$. The following argument gives strict positivity of every finite minor of the lower Pascal matrix raised entrywise to $r$ whose increasing row list $a$ dominates its increasing column list $b$ coordinatewise. In particular it applies to the source's strictly separated lists.

Positive row and column scalings reduce the binomial matrix to the lower Toeplitz matrix with coefficients of $F_r$. In fact, for $a_i\ge b_j$,

$$
\binom{a_i}{b_j}^{r}=(a_i!)^{r}(b_j!)^{-r}((a_i-b_j)!)^{-r},
$$

and both sides of the matrix identity are zero above the diagonal by convention. For $R\ge0$, the bound $F_r(R)\le(\sum_{j\ge0}R^{j/2}/j!)^2=e^{2\sqrt R}$ gives entire order at most one-half. Genus-zero Hadamard factorization, together with $F_r(0)=1$, writes $F_r(z)=\prod_{\ell\ge1}(1+t_\ell z)$ with all $t_\ell>0$ and $\sum_\ell t_\ell<\infty$.

Fix a matrix size covering the desired indices. If $S$ is its lower shift, the truncated coefficient matrix of this product is the coefficientwise limit of products of factors $I+t_\ell S$. Each factor has nonnegative minors. For an increasing row list $v$ and increasing column list $u$, any nonzero permutation term must pair rows and columns in order: an inverted pair would require the larger row, assigned to a strictly smaller column, to be at least two above that column. The only possible nonzero term is thus the diagonal pairing, positive when each $v_i-u_i$ is zero or one. Multiplication preserves nonnegativity of all minors by Cauchy–Binet.

For the strict assertion, set $m=\sum_i(a_i-b_i)$. Choose a chain of $m$ single-coordinate increments from $b$ to $a$ which preserves strict increase. Move the rightmost coordinate to its target first and continue from right to left. At every step the corresponding one-factor minor is strictly positive. The first $m$ factors have a strictly positive $a,b$ minor by the term of Cauchy–Binet indexed by this chain. If $m=0$, use the identity matrix. The remaining product has nonnegative minors by entrywise convergence and continuity of determinants, and its $b,b$ minor is one because it is lower triangular with diagonal one. One more application of Cauchy–Binet preserves the strictly positive $a,b$ minor. The positive diagonal scalings transfer this conclusion to the Pascal matrix.

## The interval $1<r<2$

The same preprint reports nonreal zeros of $F_r$ in this interval and classifies total nonnegativity of the full Toeplitz matrix in Corollary 1.5. The Aissen–Schoenberg–Whitney–Edrei characterization guarantees a negative minor somewhere in the full matrix. The source imposes an extra separation condition, and that corollary does not locate a negative minor with this condition. A negative separated minor would imply a singular one at some larger exponent below two by continuity and the positivity result above.

A [400-decimal-digit exploratory scan](scan-separated.py) found no negative determinant in 720 contiguous separated minors. It used orders 4 through 23, four consecutive offsets starting at the order, and exponents 1.01, 1.05, 1.1, 1.2, 1.33, 1.5, 1.66, 1.8 and 1.95. This was a numerical screen only. The remaining interval is unresolved here. The argument for $r\ge2$ uses the preprint's zero-location theorem and has no Lean verification. It was saved as research evidence without a submission or a credit claim.

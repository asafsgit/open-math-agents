# All separated Pascal minors through order fifteen

2 December 2026. Asaf Steier directed the research. Codex designed and ran the interval certificate and the additional determinant checks. [Original question](https://mathoverflow.net/questions/515594) · [Earlier exact Wronskian certificate](WRONSKIAN-RECURRENCE.md).

## What is proved

For every real \(r\ge1\), every strictly separated minor of order at most 15 of the entrywise \(r\)-th power of the Pascal matrix is positive. Here strict separation is the source condition that every row index exceeds every column index. The previously missing case was the minor of order 14 on rows \(14,\ldots,27\) and columns \(0,\ldots,13\), across the entire interval \(1\le r\le2\). The interval certificate below closes it.

The earlier Wronskian calculation covers all orders through 13 and the solid order-14 minors whose row–column gap is at least two. Every solid minor with gap one in order 14 is a positive rescaling of the missing case, by the falling-factorial identity in the earlier note. Apply Fekete's lemma in each orientation at each order to pass from solid minors to arbitrary minors within each strictly separated rectangle. The interval above covers the missing case for \(1\le r\le2\). The [all-order argument for \(r\ge2\)](STRICT-POSITIVITY.md) uses the zero theorem in the [Kabluchko–Marynych preprint](https://arxiv.org/abs/2611.40129). This is a mathematical proof using a reproducible computer-assisted interval certificate plus the cited result. It has no Lean or venue verification.

For order 15, the [reduced Wronskian verifier](check-reduced-wronskians.py) removes \(r^{k-1}\) from the polynomial \(P_k\) of the earlier recurrence. This factor comes from the \(k-1\) columns after expanding away the constant column, since each remaining entry is a derivative of positive order. Both sides of the recurrence have the same total exponent \(2k-2\) of \(r\), so the reduced polynomials follow the same recurrence with initial values 1 and 1. The order-15 reduced polynomial, at \(t=15+x\) and \(r=1+A\), has positive constant and positive nonzero coefficients. All its lower prefix Wronskians are positive on the same domain, including order 14 at \(t\ge15\). This proves the signs of every solid order-15 minor, and Fekete's lemma extends the result to all separated order-15 minors. The [checks](reduced-wronskian-certificate.txt) also compare the lowest and highest exponent coefficients with the earlier independent formulas.

## Validated Taylor calculation

Put \(D_k(s;r)=\det(((s+i-j)!)^{-r})_{i,j=0}^{k-1}\). The sign is the sign of the corresponding Pascal determinant by positive factorial row and column scalings. Within the largest block in a calculation, replace the underlying entries \(1/n!\) by \(b_n=s^{n-s}s!/n!\) where \(s\) is the central shift of the target block. This replaces each determinant by a positive factor for real \(r\). Since \(b_n/b_{n-1}=s/n\), the maximum is \(b_s=b_{s-1}=1\), and all \(b_n>0\) on the required index range.

A normalized determinant \(F(w)=\det(b_{s+i-j}^{\,w})\) is an entire function of the complex exponent \(w\). For real center \(c\in[1,2]\), each entry on \(|w-c|=1\) has modulus at most one. The permutation expansion bounds \(|F(w)|\le k!\) on this circle, so Cauchy's estimate bounds every unscaled Taylor coefficient by \(k!\). Over \(|w-c|\le h<1\), the absolute error after keeping \(m\) coefficients is at most \(k!h^m/(1-h)\).

The [verifier](certify-solid-interval.py) computes coefficients of \(F(c+h z)\) in Arb ball arithmetic using Desnanot–Jacobi on solid Toeplitz blocks,
\[
 D_{j+1}(u)D_{j-1}(u)=D_j(u)^2-D_j(u-1)D_j(u+1).
\]
This identity also holds for the rescaled entries. Series division is valid when the denominator's constant coefficient has a ball excluding zero, which the routine checks at every step. Truncation is through degree \(m-1\). On \(z\in[-1,1]\) a valid positive lower bound is the constant term minus the sum of the absolute values of the retained nonconstant terms and minus the Cauchy tail. All comparisons use outward-rounded balls.

The order-14 run covered all 128 equal intervals of \([1,2]\) with 48 coefficients at 512-bit precision. The least lower bound was greater than \(9.59\cdot10^{-63}\) in the normalized determinant. An independent partition with 256 intervals, 64 coefficients and 768-bit precision also covered the entire range. [Results](solid-interval-certificate.txt)

## Next orders and a possible discrete induction

The same method certifies the first two shifts in orders 16–19. These are individual integer-row blocks. The [high-order scan](solid-large-grid.txt) also certified 18,384 distinct order–shift–exponent triples through order 384, using four shifts starting at the order and twelve rational exponents. Every determinant checked was positive. Finite exponent and shift grids give no all-order conclusion.

For a possible induction, set \(B_k(s)=\det(p_j(s+i)^r)_{i,j=0}^{k-1}\), with \(p_j(t)=t(t-1)\cdots(t-j+1)\). Desnanot–Jacobi combined with \(p_{j+1}(t)=t\,p_j(t-1)\) yields the identity
\[
 B_{k+1}(s)B_{k-1}(s)
  =(s+k)^r B_k(s)^2-s^r B_k(s-1)B_k(s+1).
\]
In particular, log-concavity of the positive sequence \(B_k\) in the shift \(s\) would suffice for the positivity step. It is equivalent to
\[
 D_k(s;r)^2 \ \ge\ \left(\frac{s+k}{s}\right)^r D_k(s-1;r)D_k(s+1;r),
\]
because \(B_k(s)=D_k(s;r)\big(\prod_{i=0}^{k-1}(s+i)!\big)^r\). The preliminary Arb calculation checked this stronger inequality at all 4,998 tested triples, made up of orders 2 through 120, six shifts beginning at the order, and seven rational exponents. It is a proposed induction property and still lacks a proof in general. [Reproduce the checks](scan-discrete-log-concavity.py)

An additional [scan that includes overlapping rows and columns](scan-overlap.py) found many negative solid minors. Of all negatives at the ten tested exponents through order 180, the closest to separation occurred at shift \(s=k-5\), where the row and column lists still share five indices. This distinguishes the observed negative cases from the separated problem and identifies a smaller region for future searches. [Overlap scan results](solid-overlap-grid.txt)

To reproduce the interval certificate, use python-flint 0.9.0 and run the verifier with default arguments. The remaining source question concerns arbitrary orders for real exponents between one and two.

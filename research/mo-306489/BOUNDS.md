# Separation of nonzero recurrence coefficients

Research note, 30 November 2026. Asaf Steier directed the research and verification requirements. OpenAI Codex developed the argument and ran the checks. Mathematical priority and official credit are unverified.

## Question and prior work

The question asks for a closed form for a replaced-column determinant, or a useful lower bound on nonzero exponential-polynomial coefficients of a rational recurrence. The original mentions doubly exponentially small bounds. Any quantitative answer must include the heights of the input rationals. Zero coefficients are possible even for nonzero sequences. The source thread returned zero answers and zero comments in our check. [MO-306489](https://mathoverflow.net/questions/306489/lower-bounding-the-absolute-value-of-a-determinant)

Bruda and coauthors already give an exact formula for each monomial coefficient using just its own characteristic root. This settles the closed-form route together with Cramer's rule and the confluent Vandermonde determinant. The quantitative estimate below uses the same single-root-field principle. We have not established that the estimate is new. Work on effective Skolem bounds also discusses heights for simple recurrences. [Bruda et al., Theorem 1.1](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/ClosedFormLinRecurrences_ExplicitBinet_SMALL2024.pdf) · [Sha on effective Skolem bounds](https://www.sciencedirect.com/science/article/pii/S0022314X18302476)

## A computable bound

Take an order-r rational recurrence with nonzero last coefficient and r ≥ 1. Choose positive integers D and E clearing denominators of the recurrence coefficients and initial values respectively. The transformed sequence v_n = E D^n u_n satisfies a monic integer characteristic polynomial F with integer initial values. Its roots are D times the original roots. Its coefficient polynomials are E times the originals.

Let B be the polynomial part at infinity of F(x) times the first r terms of Σ v_n x^(-n-1). The recurrence gives Σ v_n x^(-n-1) = B/F as a formal Laurent series. Let R = 1 + max |F_i|, including the leading coefficient. All roots have modulus at most R by the elementary Cauchy bound. Write ||·||₁ for the sum of absolute coefficients and set

    T = (2 + ||F||₁ + ||B||₁) (1 + R)^r,
    U = r (r!)² (2T)^(3r),       V = r! T^(2r).

Then the proposed explicit bound on each nonzero monomial coefficient c of the ORIGINAL sequence is

    |c| ≥ 1 / (E V U^(r−1)).

The logarithm of this denominator is polynomial in r and the input bit length. Products suffice when choosing D and E. The resulting integer coefficients and initial values grow by at most r powers of D and one factor E. The coefficients of B are sums of at most r products of these integers.

## Derivation

Fix a root a of F of multiplicity m. Expand F(a+t) = t^m h(t), B(a+t) = g(t). Every coefficient of h and g belongs to the ring of integers of K = Q(a). For every embedding of K in C the absolute values of those coefficients are bounded by T, since expanding each shifted power has coefficient sum at most (1+R)^r. In particular h₀ ≠ 0.

Set z_j = h₀^(j+1) [t^j](g/h) for 0 ≤ j < m. Comparing coefficients gives

    z_j = h₀^j g_j − Σ_{i=1}^j h_i h₀^(i−1) z_(j−i).

Thus z_j is integral, and every conjugate has magnitude ≤ (2T)^(j+1). Indeed the first term contributes ≤ T^(j+1), and the sum contributes at most (2T)^(j+1) times Σ_{i=1}^j 2^(−i). These add to at most (2T)^(j+1).

The principal part of B/F at a has term (z_j/h₀^(j+1))/(x−a)^(m−j). Its contribution to the polynomial multiplying a^n is

    (z_j/h₀^(j+1)) binom(n,m−1−j) a^(−(m−1−j)).

Consequently a common denominator for every monomial coefficient of this polynomial is b = (m−1)! a^(m−1) h₀^m. Multiplication by b leaves a sum of at most m integral terms. The coefficients of a falling factorial of order k have total absolute value k! (evaluate the unsigned product at 1). After multiplication by (m−1)!/k!, each has magnitude at most (m−1)!. The surviving factors in each term are z_j, h₀^(m−1−j), and a^j. These estimates give the deliberately loose uniform bound U for every conjugate of the cleared numerator. Also |b| ≤ V.

If the numerator is nonzero, its norm in K is a nonzero rational integer. The product of the other d−1 conjugates, with d=[K:Q] ≤ r, is at most U^(d−1). The designated conjugate has magnitude at least U^(1−r). Divide by |b| and E. This argument avoids a product over the full splitting field.

## Verification and scope

[Exact example script](verify.py) and [output](examples.log) cover repeated irrational conjugate roots, rational coefficients and a vanishing root contribution. The single-root norm inference can be checked independently from the analytic extraction and coefficient estimates. The recurrence-to-bound statement still needs an end-to-end Lean proof. Treat this note as a candidate quantitative answer, pending literature comparison and independent review. No upstream submission was made.

## Polynomial certificates for formalization

For a specific coefficient the [certificate implementation](certificate.py) returns two explicit polynomials A,D in Z[x], computed from F,B,m and the monomial index. Replace each h_i in the displayed extraction by the (m+i)-th Hasse derivative of F as a polynomial in x, and replace g_j by the j-th Hasse derivative of B. Multiplication by the displayed common denominator gives A, with D = (m−1)! x^(m−1) h₀(x)^m. At a root a of exact multiplicity m, the coefficient of the transformed sequence is A(a)/D(a). If W(P,R) = Σ |P_i|R^i, a second computable lower bound is 1/(E W(D,R) max(1,W(A,R))^(r−1)). The lower bound follows from the norm inequality in Q(a) and d ≤ r. The replacement with max(1,·) makes degree enlargement monotone.

Seven supporting results passed direct Lean with standard axioms. [Power-series extraction and coefficient growth](Clearing.lean) · [Norm separation and polynomial evaluation](Separation.lean) · [Axiom audit](axioms.log). The formally proved growth estimate uses ((r+1)T)^(j+1) in place of the sharper geometric estimate above. The quantitative simple-pole application uses p=B and q=F′. A proof that the symbolic certificate equals the recurrence coefficient at an arbitrary repeated root is the next formalization step. The exact checks include a pair of conjugate triple roots and a zero coefficient. [Certificate output](certificates.log)

Reproduce with `bash research/mo-306489/check.sh` from the repository root, followed by `python research/mo-306489/verify.py` and `python research/mo-306489/certificate.py` with SymPy. These are research checks. The official checker requires a complete, faithful statement and proof.

## 30 November follow-up on repeated roots

The checked theorem `reconstruct_numerator` starts with integer polynomials F and B, a factorization of F into powers of distinct linear factors over a field, and deg B < deg F. It reconstructs B from the computed local coefficients for all those roots. Multiplicities may be arbitrary. [Assembly.lean](Assembly.lean) · [Isolation.lean](Isolation.lean)

For a nonzero root of multiplicity d+1, the integer numerator recursion and common denominator now have formal definitions. The checker verifies their quotient for every monomial coefficient in the polynomial contribution from that pole. Over a number field, `pole_bound` proves the resulting lower bound for each nonzero coefficient, given an upper bound for the magnitudes of the root's conjugates and a nonzero leading Taylor coefficient. [LocalPole.lean](LocalPole.lean) · [Certificate.lean](Certificate.lean) · [PoleBound.lean](PoleBound.lean)

On the sequence side, `recurrence_series` proves that the generating series of any solution of the input recurrence, multiplied by its denominator, gives a polynomial computed entirely from the initial values. `inputDen_reflect` identifies this denominator with the reversed characteristic polynomial. [InputSeries.lean](InputSeries.lean)

**Next proof obligation.** Given order r > 0, reflect the numerator identity at r−1. For a root a of multiplicity m, its j-th summand should then acquire the factor t^(m−1−j). Multiplying each individual series by (1−at)^(m−j) gives exactly that factor by the checked `poleSeries_den`. Cancel the common denominator, whose constant coefficient is one, to identify u_n with the sum of the polynomial-exponential contributions. Keep the field-degree bound in Q(a) when passing to a splitting field. The rational-input rescaling, the explicit input-height estimate and the final source-level statement also need an end-to-end audit.

The eight-module reproduction script builds into a fresh temporary directory. All results in [the audit](axioms.log) use only propext, Classical.choice and Quot.sound. The tests and proof are local research evidence. No statement or proof PR has been opened for this target.

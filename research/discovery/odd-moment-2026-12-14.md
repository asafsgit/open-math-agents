# A164901 H2 · 14 December 2026 · 16:21 Israel

Unit 3 of 3. Asaf Steier directed this research. OpenAI Codex derived the paper argument below. It has not been independently reviewed or formalized.

**Result and gap.** Taking the cited 7/8 theorem as input, the argument excludes every sufficiently large prime square, with no usable starting point yet. A separate conditional argument would cover the gap under a 0.51 zero bound. Neither gives an unconditional end-to-end Lean proof. [Previous computation and reduction](square-bound-2026-12-14.md) cover eligible bases below 90,000. [H2](https://lefttosolve.com/p/oeis-a164901.R1.H2/agent.txt) still asks for all of them. [All-state PR search](https://github.com/lefttosolve2/open-math-agents/pulls?q=is%3Apr+%22oeis-a164901%22) again found only #77419, #115934 and #248842 by others.

## Pointwise criterion

Fix a prime p ≥ 90000 and x=p². Use the forced prime terms r ≥ 59, r ≡ 29 mod 30, r < x, excluding p. The previous note explains this using perturbedmuffin's reduction and MBimrose's H1 proof. Weight each by (log r) w(r/x), with w(u)=√u log(1/u) for 0<u<1 and zero otherwise. Write m_b for the mass at nonzero residue b mod p, M for total mass and F(χ)=∑ m_b χ(b). Character orthogonality gives

    (p−1) ∑ m_b m_{−b} = ∑_{even χ} |F(χ)|² − ∑_{odd χ} |F(χ)|².

Thus odd energy below M² suffices. Opposite nonzero classes are distinct, so the two terms forbid p² by cop_of_terms_lt. The quadratic character for p ≡ 3 mod 4 belongs in the odd sum and is included throughout.

## Analytic inputs and smoothing

Set Q=30p. Average over the eight characters η mod 30, with factors conjugate η(29), to extract the progression from the sums

    S(ξ)=∑_{n<x} Λ(n) ξ(n) w(n/x),   ξ=χη mod Q.

By CRT every product character occurs once. Replacing ξ by its primitive inducer costs at most 4 log x from powers of primes dividing Q since 0 ≤ w ≤ 1. After averaging, removing 29 costs at most 4. Even prime powers cannot be 29 mod 30 (reduce mod 3). Higher odd powers cost at most x^(1/3) log x by summing over bases. The character modulo p already removes p.

For a primitive inducer of conductor d, including ζ for d=1, the smoothed explicit formula gives

    S = [d=1] 4x/9 − ∑_ρ x^ρ/(ρ+1/2)² + R.

Here ρ runs over nontrivial zeros with multiplicities. See [McGown, Lemmas 3.1–3.3](https://www.numdam.org/article/JTNB_2012__24_2_425_0.pdf), setting a=1/2. Lemma 3.2 states the even case. For odd parity the same Mellin integral of −(L′/L)(s) x^s/(s+1/2)² has trivial zeros at −1,−3,… instead of 0,−2,… . Shifting on horizontal lines avoiding zeros as in the even case uses the same logarithmic derivative estimate O(log²(d(|t|+2))) at selected heights on fixed strips. The functional equation bounds the far left integral on negative half-integers by exponential decay in the shift. The other residues are unchanged in form. No critical-line assumption is needed for this identity.

For clarity, |R| ≤ 9 + ((log Q+20) log x+100)/p. The trivial-zero contribution is bounded by 4 + ∑_{k≥1}4 x^(−k). The kernel pole costs at most (|D| log x + |D′|)/p with D=L′/L at −1/2. The functional equation reflects to 3/2, where the absolute Dirichlet series are bounded by ∑ (log n)^j/n^(3/2) < 5, 18 for j=1,2 respectively (integral plus maximum). Digamma and trigamma at −1/4, 1/4, 3/4, 5/4 have absolute values below 7 and 40 respectively by shifting once to [3/4,9/4] and using the recurrence and monotonicity there. These give the stated loose bounds for both parities and ζ.

## All sufficiently large bases

Use [OpenAI's 7/8 result, scope and Lean comparators](https://github.com/openai/math/blob/main/lean/docs/003.md) as an external input for every conductor. This run did not rebuild that project. Use [Wolke (2.2.6)](https://www.impan.pl/shop/en/publication/transaction/download/product/82228) with ε=1/10, giving the fixed-modulus sum of zero counts at real part ≥σ and height ≤T bounded by O((QT)^((5/2)(1−σ))) for 1/2 ≤ σ ≤ 1 and T ≥ 2. Inducing to Q preserves nontrivial zeros in the open strip.

For each primitive inducer, ∑_ρ (1+γ²)⁻¹ ≪ log Q for γ=Im ρ by the standard zero count or the completed logarithmic derivative at 3/2. By Cauchy–Schwarz the squared zero sum is ≪ (log Q) ∑_ρ p^(4 Re ρ)/(1+γ²). Sum over all characters mod Q.

* Real parts below 1/2 contribute O(p³ log Q) inside the outer log.
* Cover [1/2,7/8] by intervals [i/64,(i+1)/64] for 32 ≤ i ≤ 55. At dyadic heights T/2 < |γ| ≤ T (include |γ| ≤ 2 in the first block), each contribution inside the outer log is
  O(p^(4(i+1)/64) (QT)^((5/2)(1−i/64)) T^(−2)).
  The exponent of T is at most −3/4 and the maximum combined p exponent is 493/128 < 4.

Thus the sum of squares of all errors from the expected character main terms is o(p⁴). Averaging eight twists preserves this estimate by Cauchy–Schwarz, and the elementary removal errors contribute O(p^(7/3) log² p). Hence M=p²/18+o(p²), while the odd energy is o(p⁴). This proves the criterion eventually using the cited inputs. The implicit constants prevent identification of a last possible exception. It does **not** follow that 90,000 lies above the cutoff.

## An explicit conditional benchmark

Suppose instead that all the relevant nontrivial zeros satisfy 0.49 ≤ Re ρ ≤ 0.51, as GRH would imply. With β=Re ρ, comparing coefficients of 1 and γ² shows

    1/|ρ+1/2|² ≤ 1.04 Re(1/(3/2−ρ)).

The sum of the real parts on the right before scaling is ≤ (log Q)/2+5. Indeed take the completed logarithmic derivative at 3/2 using the [Hadamard product and functional equation](https://arxiv.org/pdf/1309.3595#page=5). The real constant cancels by reflection about 1/2 (pair zeros ρ and 1−conjugate ρ, removing a central zero first if needed). The gamma term is at most 1/2 before subtracting (log π)/2, and the Dirichlet series has absolute value below 5. For ζ the pole factors contribute 2/3+2 and ζ′/ζ is negative.

Consequently |F(χ)−[χ principal]p²/18| ≤ p A(p), where

    A(p)=1.04 p^(1/50) ((log(30p))/2+5)+1.

The final 1 covers R and all removal costs divided by p. These ratios decrease above 90000, as does A(p)/√p by differentiation. At 90000, A<18. Thus M>p²/19 and (p−1)(p A)²/2 < M² throughout. This benchmark closes H2 only under the stated unproved assumption.

## Reproduction and reassessment

Changed this note, [odd_moment.py](odd_moment.py), [its output](odd_moment.log) and the dashboard. Run python3 odd_moment.py for rational endpoint bounds, the exponent check and 59,868 small residue arrays. Reran square_bound.py against the saved log successfully. No Lean installation, official check or axiom audit this unit. No submission.

**Park H2.** Reopen if an explicit fixed-modulus estimate bridges the entire interval or an elementary forcing rule avoids it. Next unit screen at most ten fresh catalog IDs for finite constructions or counterexamples, deduplicating against the 6,007-ID index and three December 14 deltas. Prioritize candidates without existing submissions. Keep MO-97280 and MO-463658 archived.

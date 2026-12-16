# 17 December 2026 · 00:21 Israel

Unit 1/3. [Original](https://mathoverflow.net/questions/370280) and [previous semiprime calculation](SEMIPRIME.md). Uses [KoaOkano's cofactor argument](https://github.com/lefttosolve2/open-math-agents/pull/115110). Direct all-state search found #65782, #115110 and #295350. No claim of novelty.

## A restriction independent of prime size

For c=3 write a hypothetical passing semiprime as rq with (3/r)=−1 and (3/q)=1, as forced by the Jacobi symbol. Neither prime is 2 or 3. The following computer-assisted exclusion has no upper bound on either prime. For every pair of integers 1≤a≤512 and 1≤b≤18 it requires

    |a q − b r| > 512 − a.

In particular the gap must exceed 511. The new computation actually uses only the local test at r once r exceeds 15000.

In F_(r²) put t²=3, x=1+t, y=1−t. Then x^r=y. Take z+1/z=2x in an extension. The test and the trace identity imply z^(rq)=z^(±r), hence z^q=z^ε for ε=±1 by injectivity of Frobenius. If k=aq−br then z^(br)=z^(aε−k), so T_b(y)=T_j(x) for j=|aε−k|. The proposed small difference would give j≤512.

Compute T_i(1+√3)=A_i+B_i√3 exactly. Since t is outside the base field, r divides gcd(A_b−A_j,B_b+B_j). This gcd is symmetric up to sign. For b=j check 2B_b separately. It is essential to bound b on the diagonal. For example B_19 has inert factors 2094787 and 3628279. These are local obstructions to extending this calculation, not passing semiprimes.

## Replay and limits

Run python short.py with SymPy, assertions on. Exit 0. All 131328 unequal pairs from 0 through 512 checked. After stripping all prime factors through 15000, 106 residuals exceeded one. Every residual prime factor is split by quadratic reciprocity. Diagonal 1 through 18 passed too. Replayed [semiprime.py](semiprime.py) with c restricted to 3 for the smaller cases, exit 0, 1306 smaller primes after filters and 169 larger factors before final filters. No Lean or Lake available. No official submission. Changed SHORT.md, short.py and dashboard.

Gap: ratios outside these intervals, other parameters and general composite factorizations remain. Next use the simultaneous relation at the split prime to test whether the diagonal exceptions can be excluded when b≥19. Keep track of both trace signs separately.

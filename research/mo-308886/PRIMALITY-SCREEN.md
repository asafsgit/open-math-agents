# MO-308886 · a sparse counterexample screen

The [original MathOverflow question](https://mathoverflow.net/questions/308886/primality-test-for-specific-class-of-n-k-cdot-bn-1?noredirect=1) asks whether the Chebyshev trace test can accept a composite number \(N=kb^n-1\), with \(n\ge3\), \(b\) even, \(0<k<2^n\), and neither \(b\) nor \(k\) divisible by 3. The [venue statement](https://github.com/lefttosolve2/open-math-agents/pull/66912) and a [reduction](https://github.com/lefttosolve2/open-math-agents/pull/132133) are already public. Exact-ID search found five all-state records, including [work on a subproblem](https://github.com/lefttosolve2/open-math-agents/pull/193182).

## Necessary condition

Let \(\alpha=2+\sqrt3\). The recurrence gives \(\alpha^j=V_j/2+U_j\sqrt3\), where \(V\) and \(U\) have Lucas parameters \(P=4,Q=1\). The index composition \(P_i(P_j(x))=P_{ij}(x)\), obtained by writing \(x=z+z^{-1}\), shows that the proposed final residue is \(V_{(N+1)/4}\). If this vanishes modulo \(N\), put \(j=(N+1)/4\). In the ring \((\mathbb Z/N\mathbb Z)[t]/(t^2-3)\), take \(\alpha=2+t\). The trace equation \(\alpha^j+\alpha^{-j}=0\) gives \(\alpha^{2j}=-1\), then \(\alpha^{N+1}=1\). Hence \(\alpha^N=\alpha^{-1}=2-t\). Coefficient comparison gives \(V_N\equiv4\) and \(U_N\equiv-1\pmod N\). Every composite witness therefore occurs in [OEIS A337778](https://oeis.org/A337778), which imposes the weaker congruence \(U_N^2\equiv1\) alongside \(V_N\equiv4\).

The published table contains 10,000 terms through 1,766,956,295. Screening their allowed decompositions \(N+1=kb^n\) after the mod-3 and mod-8 conditions left four distinct candidates and five parameter triples. Direct evaluation of the original recurrence rejected all five. [Chai Wah Wu's table](https://oeis.org/A337778/b337778.txt).

## Extended direct test

| Exponent | New base range | Admissible triples | Zero residues |
| ---: | ---: | ---: | ---: |
| 3 | 1,202–250,000 | 414,670 | 18,635 |
| 4 | 1,202–16,000 | 49,340 | 2,526 |
| 5 | 1,202–3,500 | 16,107 | 667 |

The initial segments and every zero residue were cross-checked against the nested source recurrence. All zero residues were prime according to the deterministic range of [SymPy's primality test](https://docs.sympy.org/latest/modules/ntheory.html#sympy.ntheory.primetest.isprime). The search is bounded. The necessary condition suggests screening longer pseudoprime tables or generating candidates as products of primes with compatible Lucas orders.

Run [chebyshev-extension.py](chebyshev-extension.py) with the OEIS table as its --oeis argument. See the [results](chebyshev-extension.log). Codex derived and tested this screen under Asaf Steier's direction.

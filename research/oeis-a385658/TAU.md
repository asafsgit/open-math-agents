# Ramanujan tau polynomials beyond the published table

1 December 2026. Asaf Steier directed the research. Codex derived the reductions and ran the exact calculations. [OEIS A385658](https://oeis.org/A385658) · [Merged Lean statement by Mingjaam](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a385658.lean).

For each $n>1$, the conjecture asks for a prime $p<2n(n+1)$ such that the monic polynomial $P_n(x)=\sum_{k=1}^{n}\tau(k)x^{n-k}$ is irreducible over $\mathbb F_p$. The source links a table through $n=500$. An exact all-state GitHub search on 1 December found one record, [#45097](https://github.com/lefttosolve2/open-math-agents/pull/45097). A Lean statement is on main, and the proof path was absent. The venue activity records Maticfu handing the problem back without a proof. The public brief was inaccessible, so undisclosed attempts and priority remain unknown.

## Exact calculation for indices 501–510

The [calculation](check-tau.py) generates integer tau coefficients two ways. In addition to multiplying the truncated eta product, it uses its logarithmic derivative. With $c_m=\tau(m+1)$, $c_0=1$, this gives $mc_m=-24\sum_{j=1}^{m}\sigma_1(j)c_{m-j}$. Both methods gave identical coefficients. The program reproduced all 63 terms displayed on the OEIS page as a control.

For each new index it enumerates the primes in increasing order. Rabin's irreducibility test checks $x^{p^d}=x\bmod P_n$, for $d=n-1$, and $\gcd(P_n,x^{p^{d/q}}-x)=1$ for each prime divisor $q$ of $d$. It also rejects candidates early when a proper Frobenius gcd has positive degree. FLINT factorization independently verifies each positive irreducibility verdict. All ten indices had a witness below the specified bound. The [exact output](least-primes.txt) includes $a(501)=1427$, $a(509)=10739$ and $a(510)=379$. These are finite results beyond the linked table.

## An exact obstruction to search for

For $p=2$ or $p=3$, the series $\Delta(q)/q=\prod_{j\ge1}(1-q^j)^{24}$ modulo $p$ lies in $\mathbb F_p[[q^s]]$, with $s=8$ for $p=2$ and $s=3$ for $p=3$, by Frobenius. Therefore $\tau(k)\equiv0\pmod p$ unless $k\equiv1\pmod s$. Writing $r=(n-1)\bmod s$, we have $P_n(x)=x^r H(x)^s$ modulo $p$ for some monic $H$. This gives a proper factor or a nontrivial power for all $n\ge3$, so neither prime can witness the conjecture beyond the linear case.

If $n\ge3$ is odd and the integer discriminant of $P_n$ is a square, including zero, then $n$ is a counterexample. An irreducible reduction modulo an odd prime would be separable. Frobenius permutes its roots as a cycle of even length $n-1$, so it sends the Vandermonde product of the roots to its negative. The product is nonzero. Its square is the discriminant, which must then be a nonsquare in the prime field: if the square had a square root in the prime field, both square roots would lie there. Reduction preserves the integer discriminant, so an integer square contradicts this. The characteristic-two case is excluded by the preceding computation of the support of the series.

The eleven odd indices from 511 through 531 produced [no square discriminant](discriminants.txt). To reproduce with python-flint 0.9.0 and SymPy, run **python check-tau.py 501 510** and **python check-tau.py 511 531 --discriminants**. Structural factorization or a square discriminant at an odd index gives a route to an explicit counterexample. The present results do not provide one, and no full proof, Lean check, submission or public credit is claimed.

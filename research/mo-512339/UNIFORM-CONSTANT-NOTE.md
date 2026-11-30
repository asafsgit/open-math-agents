# Any degree-independent constant must be at most one

30 November 2026. Research derivation by Codex for Asaf Steier.
Scope: a necessary condition for a STRONGER version of MO-512339. The source
allows C_n to depend on degree. This observation does not settle that question,
nor prove that the uniform constant 1 is valid. No novelty or credit is claimed.

Let F(v)=(sum v)(sum v^3)-(sum v^2)^2. For an integer m>=2 set
n=m^4, t=m^(-3), and x=y=(1,t,...,t), with n entries equal to t.
Directly from the pair-sum identity,

F(x)=n*t*(1-t)^2=m*(1-m^(-3))^2 > 0.

The ordinary convolution z=x*x has

- z_0=1;
- z_k=2t+(k-1)t^2 for 1<=k<=n;
- z_k=(2n+1-k)t^2 for n+1<=k<=2n.

Consequently sum(z)=(1+m)^2. Each of its 2m^4 noninitial entries lies
between zero and 2/m^2: on the first segment, 2/m^3+1/m^2<=2/m^2,
and the second segment is bounded by 1/m^2.
Writing delta_r=sum_{k=1}^{2n} z_k^r, we obtain

0 <= delta_2 <= 8,        0 <= delta_3 <= 16/m^2.

Thus

F(z)=(m+1)^2*(1+delta_3)-(1+delta_2)^2,

and the explicit sandwich is

(1+1/m)^2-81/m^2 <= F(z)/m^2
                      <= (1+1/m)^2*(1+16/m^2).

Both bounds tend to one. Also F(x)F(y)/m^2=(1-m^(-3))^4 tends to one.
Hence F(x*y)/(F(x)F(y)) tends to one as m tends to infinity through integers.
If a constant C were valid for ALL degrees and ALL nonnegative inputs, then
C would be at most every ratio in this sequence, and therefore C<=1.

This supplies an explicit asymptotic obstruction to trying a uniform C>1.
The earlier Lean theorem C_2=1 remains consistent with the stronger conjecture
C=1 for all degrees, but is not evidence sufficient to prove it.

## Independent computation

uniform-bound-probe.py computes the moment sums exactly in SymPy, prints an
exact rational formula for this ratio and its limit, and compares its convolution
formula against direct rational arrays for n=1,2,4,8. The analytic argument above
does not rely on the symbolic limit routine. JSON preserves the exact outputs.
No Lean formalization of the full sequence/convolution/limit bridge was run.
The existing Lean proof files and their verdicts are unchanged.

A separate bounded numerical search is in general-probe.py/json. Its minima
are sampled ratios, not certified lower bounds or exhaustive boundary checks.
Failure to find a ratio below one does not prove the uniform inequality.

## Research decision

Use C=1 as a sharply specified falsification target, not an asserted theorem.
A proof would require a structural inequality valid for arbitrary support size;
repeating the finite permutation expansion in higher degrees does not supply one.
If no structural route emerges in a bounded follow-up, defer this full target
and return to untouched problems rather than accumulating finite-degree cases.
Original statement: https://mathoverflow.net/questions/512339

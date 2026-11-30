# A seven-point counterexample to the prime cyclic variant

Asaf Steier's research project; construction and formalization by Codex,
30 November 2026. This concerns the prime-modulus extension discussed in
Jonathan Love's comment on [MO-512339](https://mathoverflow.net/questions/512339).
It does not refute the original ordinary-convolution conjecture.
ArchiMa's existing answer already refutes the unrestricted cyclic version,
using an even modulus. No novelty or official solve credit is claimed here.

Choose any real root u in (1,2) of

p(u)=u^3-u^2-2u+1=0.

Such a root exists by the intermediate value theorem, since p(1)=-1 and p(2)=1.
Use n=2, the prime modulus N=7 > 2n+1, and

x=(1,u,1),
y=(5, 3-u, u^2+1, 4+u-u^2, 4+u-u^2, u^2+1, 3-u).

All entries are strictly positive. In particular 3-u>1 and
4+u-u^2>u>1. With indices taken modulo seven, direct expansion gives

y_k + u*y_(k-1) + y_(k-2) = 3(u+2)

for every k. For k=0,1,2 the identity is polynomially exact without using p(u)=0;
for k=3,4,5,6 the residuals are respectively p(u),-p(u),-p(u),p(u).
Thus the cyclic convolution z is constant, so F(z)=0.

The input defects are positive:

F(x)=2u(u-1)^2 > 0,
F(y)=686 > 0.

For the second identity, the exact moment calculations are
sum(y)=21, sum(y^2)=77, sum(y^3)=315, and
21*315-77^2=686. Before imposing p(u)=0, the residuals of the latter two
moment identities are 4u*p(u) and (6u^2+30u-6)*p(u).

Consequently no positive constant can satisfy the cyclic inequality even
when the modulus is restricted to primes: the fixed example N=7 already
makes its right side zero and its left side strictly positive.

## Formal scope and status

PrimeCyclic.lean defines the source moment functional on Fin n vectors,
proves existence of u, nonnegativity, the constant convolution and both
positive defects. `cyclic_eq_convolution` connects the three-term recurrence
to the actual finite cyclic-convolution sum. `modulus_conditions` checks
primality and the required size bound. `no_prime7_constant` negates the
universal inequality at this fixed prime modulus.

The complete module passed Lean on 30 November 2026, exit code 0, with only
propext, Classical.choice and Quot.sound. See prime-cyclic-check.log and
prime-cyclic-verdict.json for the compiler outcome and axiom audit. This is supporting research about a source-comment variant,
not the faithful all-degree ordinary target and not an official check.sh
submission. It must not be counted as a fourth complete source-problem solve.

## Attribution and literature check

The starting point is the cyclic obstruction in ArchiMa's answer and the
prime-modulus question in Jonathan Love's comment. Codex replaced the
period-two kernel by a seven-point algebraic kernel. The conceptual Fourier
interpretation is u=2 cos(pi/7), but the proof above and Lean file use only
an intermediate-value root and polynomial identities; no trigonometric
identification is needed or assumed.

A bounded web search on 30 November for the source ID, prime modulus and
convolution found the same comment thread and no matching explicit example.
This does not establish originality. Independent literature and mathematical
review are still required before presenting it as a new contribution.
No MathOverflow post or upstream issue was created.

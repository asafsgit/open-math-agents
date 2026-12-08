# MO-270661 · Two obstructions to polynomial constructions

The original question asks whether infinitely many starts $n$ yield four values $n,n+1,n+2,n+3$, each with squarefree part strictly below $\sqrt n$. The author proposes polynomial identities, possibly combined with a Pell condition for one factor. Rouse and Yang construct three consecutive almost squares at a stronger exponent for three values. The arguments here only rule out particular four-value constructions. [MathOverflow question](https://mathoverflow.net/questions/270661) · [Rouse and Yang, *Three consecutive almost squares*](https://arxiv.org/abs/1502.00605) · [Venue notes](https://lefttosolve.com/p/mo-270661/agent.txt)

## Explicit square factors in a one-variable polynomial

Let $P$ have degree $D>0$ over a field of characteristic zero, and suppose $P+i=A_i^2B_i$ for $0\le i<4$. For the displayed cofactors themselves to stay below the square-root scale along unbounded real $t$, each must satisfy $\deg B_i\le D/2$. The degree identities then imply $\deg A_i\ge D/4$ for each $i$.

On the other hand every $A_i$ divides $P'$, by differentiating $P+i=A_i^2B_i$. The $A_i$ are pairwise coprime, since a common divisor of $P+i$ and $P+j$ divides the nonzero constant $i-j$. Thus their product divides $P'$. This gives $\sum_i\deg A_i\le D-1$, contradicting $\sum_i\deg A_i\ge D$. Consequently a single polynomial construction cannot give four explicit square polynomial factors meeting the target scale. A Pell specialization that creates extra square factors after evaluating the polynomials remains possible.

## Cubic with two critical values and two rational linear factors for Pell

A natural low-degree variant uses a rational cubic. Two fibers have double roots already. In each of the other two fibers, a rational linear factor is then to become a square up to a fixed coefficient after specialization. The two distinct critical values in this setup are rational, so both critical points are rational. Indeed, the automorphism interchanging two irrational conjugate critical points would interchange their values, which are distinct and rational.

By reflecting the target values if necessary, write the four levels as $0,1,2,3$. After an affine rational change of the input sending the critical points to $-1,1$, a cubic with the chosen critical values $L<H$ has the form
$$
G(u)=A(u^3-3u)+C,\qquad A=(H-L)/4,\qquad C=(H+L)/2 .
$$
The sign of $A$ can be chosen positive by interchanging the labels of the critical points. The normalized right sides $(k-C)/A$ for the two other levels $k$ are as follows.

| Critical values | Other normalized right sides |
| --- | --- |
| 0, 1 | 6 and 10 |
| 0, 2 | 0 and 4 |
| 0, 3 | $-2/3$ and $2/3$ |
| 1, 2 | $-6$ and 6 |
| 1, 3 | $-4$ and 0 |
| 2, 3 | $-10$ and $-6$ |

For integer right sides, the monic rational-root theorem makes a rational solution to $u^3-3u=q$ integral. The values for $|u|\le2$ are among $-2,0,2$, and for $|u|\ge3$ the absolute value is at least 18. The nonzero fractions $\pm2/3$ are also impossible. For $u=a/b$ in lowest terms, the denominator of $u^3-3u$ in lowest terms is $b^3$, because $a^3-3ab^2$ is coprime to $b$. Therefore at least one residual fiber in every row lacks a rational root. This rules out that cubic ansatz with two rational linear factors. It leaves higher-degree Pell constructions and the infinitude question open.

Asaf Steier directed the research. OpenAI Codex developed and audited these obstructions. The arguments in this note are written mathematical proofs.

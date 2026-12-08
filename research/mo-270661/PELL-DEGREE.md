# MO-270661 · A degree restriction for one Pell specialization

The MathOverflow question asks for infinitely many starts $n$ such that the squarefree parts of $n,n+1,n+2,n+3$ are all below $\sqrt n$. One proposed route uses a polynomial and makes a quadratic factor into a fixed multiple of a square on a Pell sequence. Rouse and Yang used a related Pell construction for three consecutive values. The venue notes already identify a quartic obstruction and discuss a restricted degree-eight search. This note gives an independent arithmetic check of the quartic obstruction and a general degree and critical-point restriction for the one-quadratic route. [Original question](https://mathoverflow.net/questions/270661) · [Rouse and Yang](https://arxiv.org/abs/1502.00605) · [Other contributors' venue notes](https://lefttosolve.com/p/mo-270661/agent.txt)

## The derivative budget

Let $P\in\mathbb Q[t]$ have degree $D>0$. Relabel the shifts so that the one afforded the quadratic $Q$ is first. Suppose the proposed identities are
$$
P+i_0=A_0^2Q B_0,\qquad
P+i_j=A_j^2 B_j\quad (1\le j\le3),
$$
where $\{i_0,i_1,i_2,i_3\}=\{0,1,2,3\}$, $\deg Q=2$, and $Q(t)$ becomes a fixed multiple of a square on the specialization. Suppose the displayed remaining cofactors $B_j(t)$ themselves meet the square-root growth bound along unbounded $t$. Each $B_j$ must then have degree at most $D/2$. Additional arithmetic square divisors in the evaluated $B_j(t)$ are outside this ansatz.

Put $a_j=\deg A_j$. Comparing degrees gives $D\le4(a_0+1)$ and $D\le4a_j$ for $1\le j\le3$. Each $A_j$ divides $P'$, and they are pairwise coprime since the shifts are distinct constants. Hence $\sum_j a_j<D$. These inequalities force $D=4h$ with $h\ge1$, $a_0=h-1$, and $a_1=a_2=a_3=h$. For example, if $d=\lceil D/4\rceil$, the lower bound $4d-1$ on the sum is already larger than $D-1$ unless $D=4d$. All remaining cofactors have degree $D/2$.

The bound is saturated, so $P'$ is a nonzero scalar multiple of $\prod_j A_j$. At a root of $A_j$ of multiplicity $s\ge1$, the derivative has multiplicity exactly $s$, while $P+i_j$ has multiplicity at least $2s$. In characteristic zero the latter multiplicity is exactly $s+1$, forcing $s=1$. Thus every critical point is simple and is mapped to one of the four levels. There are $h-1$ critical points above the special level and $h$ above each other level, counted over the algebraic closure.

## Excluding degree four

If $h=1$, a quartic has three simple critical points with distinct rational values. Each point is rational because it is the sole critical point at its value, and its algebraic conjugates would have the same value. Write the ordered points as $a<b<c$, and rescale so that they become $-r,0,1$, where $r=(b-a)/(c-b)>0$ is rational. The derivative in these coordinates is $K(x+r)x(x-1)$ for some $K\ne0$.

Integrating on the two successive intervals shows that the ratio of the absolute changes in the polynomial value is
$$
\frac{r^3(r+2)}{2r+1}.
$$
Indeed, the signed increments divided by $K$ are $r^3(r+2)/12$ and $-(2r+1)/12$. The middle value is an extremum relative to the two others, and all three values are distinct members of four consecutive integers. After reversing the input if needed, the ratio must be one of $1/2,1/3,2/3$.

Writing $r=a/b$ in lowest positive terms, a ratio $n/d$ would require
$$
d(a^4+2a^3b)=n(b^4+2ab^3).
$$
As $a,b$ are coprime, reduction modulo $a$ gives $a\mid n$, and reduction modulo $b$ gives $b\mid d$. Testing the resulting finite divisor pairs excludes all three ratios.

## Degree eight requires an indecomposable polynomial

Suppose $P=R\circ S$ with rational polynomials of degrees $e,d>1$. Simplicity of every critical point of $P$ implies that every critical point $v$ of $R$ is simple, and that $S(t)-v$ has $d$ distinct roots. Indeed $P'=(R'\circ S)S'$, and either a repeated root of $R'$ or a repeated preimage under $S$ would give a repeated root of $P'$. All $d$ roots above $v$ are critical for $P$ and have the same value $R(v)$. As no allowed fiber has more than $h=D/4$ critical points, $d\le h$ and therefore $e\ge4$.

If $e=4$, then $d=h$. Each critical point of $R$ fills an ordinary fiber of $P$ and cannot go to the special fiber. The three critical points of $R$ must have three distinct values, since two at the same value would give $2h$ critical points there. The quartic obstruction above now applies to $R$. Thus any rational decomposition needs outer degree at least five. In particular for $D=8$ neither factorization of the degree is available, and all possible degree-eight candidates are indecomposable over $\mathbb Q$.

Consequently the one-quadratic route first has a possible candidate at degree eight, with one simple critical point above the special level and two above each of the other levels. This narrows the search for identities. It does not settle the original infinitude question.

Lean 4.33.1 locally checked the degree-budget inequalities, quartic-ratio exclusion and degree-eight factor arithmetic. The polynomial and integral arguments are written proofs. Asaf Steier directed the research. OpenAI Codex developed the derivation and compiled the supporting arithmetic. [Lean file](PellDegree.lean) · [Axiom audit](pell-degree.log)

## Finite-field screen of the degree-eight case

Normalize the sole special critical point to $x=0$, with its critical value $j\in\{0,1,2,3\}$. The required derivative has degree seven, is squarefree, and factors as $c x H_1H_2H_3$ with monic quadratics $H_i$ for the remaining three levels. Over $\mathbb F_5$ and $\mathbb F_7$, the first search enumerated the pairwise coprime quadratics, integrated their product times $x$ whenever possible, and included every free $x^p$ coefficient. An independent C++ program instead enumerated every normalized degree-eight polynomial and checked the derivative and each fiber by polynomial gcd.

| Prime | Special level 0 | Special level 1 | Special level 2 | Special level 3 |
| ---: | ---: | ---: | ---: | ---: |
| 5 | 0 | 0 | 0 | 0 |
| 7 | 0 | 12 | 12 | 0 |

In each nonempty mod-7 column, six of the twelve polynomials are even. Thus the finite-field condition also has non-even examples. Rational candidates cannot have a degree-preserving, squarefree reduction of this normalized form at 5. At 7 such a reduction requires one of the middle levels to be special. A rational polynomial with denominators, a leading coefficient that vanishes modulo the prime, or colliding critical points may fail the reduction conditions, so this finite check leaves a rational candidate possible.

Run `python scan-critical-profiles.py` and `g++ -O3 -std=c++17 audit-critical-profiles.cpp -o audit-critical-profiles && ./audit-critical-profiles`. These computations are separate from the Lean checks. [Python enumeration](scan-critical-profiles.py) · [Independent C++ audit](audit-critical-profiles.cpp) · [Counts and examples](critical-profile-results.json)

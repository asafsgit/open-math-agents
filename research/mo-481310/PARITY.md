# MO-481310 · Parity strengthens the omission bound

Let $M_n=\max_{1\le i\le n}a_i$ for the greedy sequence in the [original question](https://mathoverflow.net/questions/481310). For every finite set $S$ of permanently omitted numbers,

$$
\liminf_{n\to\infty}\frac{(M_n-n)\log M_n}{M_n}
\ge \sum_{m\in S}\frac{2(m-1)}{\varphi(2m)}.
$$

An omitted odd number contributes $2(m-1)/\varphi(m)$, twice its contribution in the [earlier bound](OMISSIONS.md). The contribution of an omitted even number stays the same. A proof of the required growth bound on $M_n$ would turn this into a surjectivity result.

## Argument

The sequence starts with 1 and 2. Once 2 is in the history, two consecutive odd terms would give an even product-plus-one, which fails the gcd test with 2. Thus a prefix of length $n$ contains at least $(n-1)/2$ even terms.

Fix a nonempty $S$ and let $T$ be a position by which every number at most $\max S$ that ever occurs has appeared. For $X=M_n$, use only even witnesses $b\le X$ such that $mb+1>X$ is prime for some $m\in S$. None of these witnesses can occur in positions $T,\ldots,n-1$. The reason is that $m$ would be eligible for the following choice, which had to exceed $\max S$. The first $T-1$ positions and the last one account for at most $T$ exceptions. Hence, if $W(X)$ counts the distinct even witnesses for $S$, the $\lfloor X/2\rfloor$ even slots give

$$
n + 2 W(X) \le X + 2T + 1.
$$

The even witnesses for $m$ correspond exactly to primes in $(X,mX+1]$ in the class $1\bmod 2m$. Their number is asymptotic to $(m-1)X/(\varphi(2m)\log X)$. For distinct $m,k$, writing $b=2t$ gives the two distinct linear forms $2mt+1,2kt+1$. The upper-bound sieve used in the earlier argument bounds their simultaneous prime values by $O_{m,k}(X/\log^2 X)$. The first two terms of inclusion–exclusion and $M_n\ge n$ give the stated bound. [Prime number theorem in arithmetic progressions](https://kskedlaya.org/ant/chapter-5.html) · [Sieve reference, equation (1.8)](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.538.pdf#page=5)

Since [Lean checked coverage through 91](GreedyPrefix.lean), any permanently omitted $m$ is at least 92. If $m$ is odd, then $\varphi(2m)=\varphi(m)\le m-1$, so its contribution is at least 2. If $m$ is even, then $\varphi(2m)\le m$, so its contribution is at least $2-2/m\ge91/46$. A liminf strictly below $91/46$ now suffices for surjectivity.

The even-slot argument also gives $H_n\ge W(M_n)-T$, where $H_n$ is the number of unused even slots at step $n$. A proof that $\liminf H_n\log(M_n)/M_n<91/92$ would therefore suffice on its own.

## Validation

Lean 4.33.1 checked the parity restriction, the prefix parity budget, the doubling of the budget for unused even slots, and its composition with the large-prime witnesses. Rebuild GreedyPrefix.lean and RecordSurplus.lean to compiled Lean objects in this directory, then check ParitySurplus.lean with this directory on LEAN_PATH. The audit permits only the three standard axioms. The analytic inputs and the required growth estimate are outside these checked declarations. [Lean source](ParitySurplus.lean) · [Axiom audit](parity-axioms.log)

The existing exact million-term prefix has 66 unused even slots and 192 unused odd slots at its final position. The largest observed even deficit was 146. The audit confirmed the no-consecutive-odds rule and both slot counts for all one million prefixes. [Audit script](parity_prefix.py) · [Results](parity-prefix.json)

Asaf Steier directed the research. OpenAI Codex developed and checked the parity refinement, building on the previous argument and the prior venue contributions credited there.

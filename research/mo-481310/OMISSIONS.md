# MO-481310 · Several omitted values force a larger prefix surplus

Let \(a_1,a_2,\ldots\) be the source's greedy sequence and \(M_n=\max_{j\le n}a_j\). For every finite set \(S\) of values omitted by the sequence, the following conditional obstruction holds:

\[
\liminf_{n\to\infty}\frac{(M_n-n)\log M_n}{M_n}
\;\ge\;\sum_{m\in S}\frac{m-1}{\varphi(m)}.
\]

Thus a finite liminf allows at most finitely many omitted values, and infinitely many omissions would force the scaled surplus to tend to infinity. In particular, if the liminf is less than \(k+1\) for an integer \(k\ge0\), at most \(k\) positive integers are omitted. The required growth bound on \(M_n\) still needs a proof. [Original question](https://mathoverflow.net/questions/481310) · [Previous one-omission argument](RESULT.md)

## Proof

Take \(S\ne\varnothing\) and set \(K=\max S\). Choose a time \(T\) by which every value at most \(K\) that ever appears has already appeared. For \(n>T\), define

\[
B_m(M_n)=\{b\in[1,M_n]\cap\mathbb Z: mb+1\text{ is prime and }mb+1>M_n\}.
\]

If \(b=a_j\) for \(T\le j<n\) and \(b\in B_m(M_n)\) for some \(m\in S\), then \(mb+1\) is coprime to every earlier term. The missing \(m\) is eligible at step \(j+1\), so the next term is at most \(m\le K\). This contradicts the choice of \(T\). Consequently at least \(|\bigcup_{m\in S}B_m(M_n)|-T\) slots of \([1,M_n]\) are unused at step \(n\). The \(T\) exceptions allow for positions before \(T\) and the final position, which has no successor within the prefix.

For each fixed \(m\), the prime number theorem in arithmetic progressions gives

\[
|B_m(X)|=\pi(mX+1;m,1)-\pi(X;m,1)
\sim\frac{m-1}{\varphi(m)}\frac{X}{\log X}.
\]

For distinct \(m,k\), simultaneous primality of \(mb+1\) and \(kb+1\) is an upper-bound sieve problem for two linear forms. Their determinant \(m-k\) is nonzero. They are admissible because \(b=0\) modulo any prime leaves both forms equal to 1 modulo that prime. The fixed-form Selberg sieve bound gives \(|B_m(X)\cap B_k(X)|=O_{m,k}(X/(\log X)^2)\). First-order inclusion–exclusion therefore gives the displayed sum after scaling, since \(S\) is fixed and \(M_n\ge n\) by distinctness. Each \(m\in S\) is at least 2 and contributes at least 1. This proves the bound for every finite \(S\). [Prime number theorem in arithmetic progressions](https://kskedlaya.org/ant/chapter-5.html) · [Green and Tao, equation (1.8)](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.538.pdf#page=5)

## Checked evidence

Lean 4.33.1 checked the finite disjointness and counting step, allowing a different omitted multiplier for each witness. The audit reports only standard axioms. Run `lean -o GreedyPrefix.olean GreedyPrefix.lean`, then `LEAN_PATH=. lean RecordSurplus.lean` from this directory. The analytic input and the growth estimate are outside these checked declarations. [Lean source](RecordSurplus.lean) · [Axiom audit](surplus-axioms.log)

As a numerical check on the prime-count formula, the union for illustrative multipliers 2, 3, 5 and 7 has 230,392 distinct witnesses at \(X=10^6\), with scaled size about 3.183 versus the asymptotic value 4. All four multipliers occur in the actual sequence. The calculation measures witness overlaps only. [Reproduction script](witness_counts.py) · [Exact counts](witness-counts.json)

Asaf Steier directed the research. OpenAI Codex developed this finite-set extension, its checked counting argument and the numerical audit. The argument builds on the prior one-omission bound and the venue observations credited there.

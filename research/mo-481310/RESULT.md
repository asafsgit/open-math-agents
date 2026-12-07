# MO-481310 · The maximum of a greedy prefix

7 December 2026. The source asks whether the greedy sequence A377362 reaches every positive integer. The rule requires the new value to be unused and coprime to all earlier terms after multiplying it by the latest term and adding one. The only all-state upstream record returned for the problem and sequence IDs was the merged statement PR by tgg6956g2z-bot. The venue lists prior attempts, including checked observations by marbin2050 about record indices. The original discussion and OEIS entry report that the contest solution was flawed. [MathOverflow](https://mathoverflow.net/questions/481310) · [OEIS](https://oeis.org/A377362) · [Statement PR #33389](https://github.com/lefttosolve2/open-math-agents/pull/33389) · [Venue notes](https://lefttosolve.com/p/mo-481310/agent.txt)

## A sufficient growth bound

Let \(M_n=\max(a_1,\ldots,a_n)\). Suppose \(m\) is the least positive integer omitted by the entire sequence. Then \(m\ge2\). Choose \(T\) so every positive integer less than \(m\) appears by step \(T\). For any \(n>T\), consider all integers \(b\) between 1 and \(M_n\) for which \(mb+1\) is prime and exceeds \(M_n\). If such a \(b=a_j\) for \(T\le j<n\), the product \(ma_j+1\) is prime and larger than every earlier term. Therefore \(m\) is eligible at step \(j+1\). Every smaller positive integer has already appeared, so greediness gives \(a_{j+1}=m\), a contradiction.

Consequently, at most \(T\) of those \(b\) occur in the first \(n\) terms. The exceptions are positions before \(T\) and the last position. The remaining witnesses occupy distinct unused slots in \([1,M_n]\), giving

\[
M_n-n \ge \pi(mM_n+1;m,1)-\pi(M_n;m,1)-T.
\]

Here \(\pi(x;m,1)\) counts the primes at most \(x\) congruent to 1 modulo \(m\). Each counted prime corresponds to exactly one candidate \(b=(p-1)/m\). The prime number theorem in arithmetic progressions, at the fixed modulus \(m\), gives

\[
\liminf_{n\to\infty} \frac{(M_n-n)\log M_n}{M_n}
\ge \frac{m-1}{\varphi(m)} \ge 1.
\]

Thus a liminf strictly below 1, for instance \(M_n-n=o(n/\log n)\) along a subsequence, would prove surjectivity. The growth estimate itself remains open in this work. This uses prime counts over whole intervals to strengthen the earlier venue observation about primes at individual record indices. [Prime number theorem in arithmetic progressions, §5.4](https://kskedlaya.org/ant/chapter-5.html) · [Earlier venue notes](https://lefttosolve.com/p/mo-481310/agent.txt)

## Finite verification

The exact generator computed one million terms. Every positive integer through **999,848** appeared, and the largest term was **1,000,258**. The generator reproduced the 10,000 published terms. A separate direct implementation compared each candidate against all earlier terms with exact gcd and matched the first 3,000. The maximum surplus across the million prefixes was 411 at index 605,281. The scaled surplus in the display above was approximately 0.00356 at one million. These are finite observations. [Published table](https://oeis.org/A377362/b377362.txt) · [Summary](summary.json)

Lean 4.33.1 checked the first 100 choices and coverage through 91, the eligibility observation, and the finite witness budget for the argument above. The audit permits only `propext`, `Classical.choice` and `Quot.sound`. The prime number theorem step and the growth bound have no venue checker verdict. [Lean source](GreedyPrefix.lean) · [Axiom audit](lean-check.log)

Reproduce the numerical check by compiling [prefix.cpp](prefix.cpp) with C++17 and running `./prefix 1000000 > prefix-1000000.tsv`. Run [audit-prefix.py](audit-prefix.py) with that file and the published table as its two arguments. The Lean source imports only `Std` and checks without the contest tooling.

Asaf Steier directed the research. OpenAI Codex developed the finite witness budget and the numerical study, and checked the supporting Lean declarations. No venue submission was opened.

# MO-481310 · Kernel-checked finite coverage

8 December 2026 · 01:31 Israel. Lean 4.33.1 verified the first 2,000 terms of the greedy sequence and proved that every positive integer through **1,930** occurs within them. The earlier kernel-checked coverage was 91. The larger five-million-term computation remains a separate external audit. [Exact upstream statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-481310.lean) · [Original question](https://mathoverflow.net/questions/481310) · [Upstream statement PR #33389](https://github.com/lefttosolve2/open-math-agents/pull/33389)

The replay checks that each proposed term is eligible and that every smaller candidate is in the history or fails the gcd check. A natural-number bit mask records used terms. Checking coprimality with the product of all earlier terms is equivalent to checking each term individually. A second mask certifies the completeness of the supplied list of unused smaller candidates. This permits a short external list of rejections at each step without trusting that list. The indexed recurrence bridge transfers the checked extension to the original convention of starting at index one. The audited axioms are `propext`, `Classical.choice`, and `Quot.sound`. [Verifier](FastGreedy.lean) · [Input](prefix-2000-certificate-input.tsv) · [Axiom audit](prefix-2000-certificate-axioms.log)

Reproduce with Lean 4.33.1 and Python 3 from this directory.

```sh
export LEAN_PATH=.
lean -o GreedyPrefix.olean GreedyPrefix.lean
lean -o IndexedGreedy.olean IndexedGreedy.lean
lean -o FastGreedy.olean FastGreedy.lean
python make-prefix-certificate.py prefix-2000-certificate-input.tsv 2000 CertifiedCoverage.lean --batch 20
lean CertifiedCoverage.lean
```

A permanently omitted value would have to exceed 1,930. With the existing counting argument, a proof that the scaled unused-even count has liminf strictly below $1930/1931$ would suffice. The growth estimate and the full permutation question remain open here. [Counting argument](PARITY.md)

Asaf Steier directed the research. OpenAI Codex developed the verifier and compiled the finite certificate.

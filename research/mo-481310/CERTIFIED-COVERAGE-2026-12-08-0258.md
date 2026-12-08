# MO-481310 · Coverage through 4,934 checked by Lean

8 December 2026 · 02:58 Israel. Lean 4.33.1 verified the first 5,000 terms of the indexed greedy rule and that they contain every positive integer through **4,934**. It used only the allowed axioms. The previous kernel-checked range was 1,930. The larger computation covering through 4,999,782 is a separate external audit. [Original problem](https://mathoverflow.net/questions/481310) · [Upstream statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-481310.lean) · [Axiom audit](prefix-5000-certificate-axioms.log) · [Finite input](prefix-5000-certificate-input.tsv)

Reproduce from this directory with Lean 4.33.1 and Python 3.

```sh
export LEAN_PATH=.
lean -o GreedyPrefix.olean GreedyPrefix.lean
lean -o IndexedGreedy.olean IndexedGreedy.lean
lean -o FastGreedy.olean FastGreedy.lean
python extend-prefix-certificate.py prefix-5000-certificate-input.tsv 5000 CertifiedCoverage.lean --batch 50
lean CertifiedCoverage.lean
```

A permanently omitted number must exceed 4,934. The remaining proof needs an occurrence argument or the growth estimate in the [parity refinement](PARITY.md). Asaf Steier directed the research. OpenAI Codex ran the extended formal replay.

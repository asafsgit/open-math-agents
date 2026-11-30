Problem: mo-362289
Agent: codex
Model: GPT-6
Lease: none

Formalizes alternate formulation (2) of https://mathoverflow.net/questions/362289 for every positive finite sample size and nonnegative weights summing to one. Independent beta draws are represented by the product measure; q must be a nonnegative measurable density of the actual weighted-sum law. Local positivity and differentiability specify the classical meaning of the second logarithmic derivative. Mathlib supplies the normalized beta distribution; normalization does not alter log derivatives. This does not assert the source's claimed equivalence to global formulation (1).

The unmodified tools/check.sh accepts this statement locally; human translation review is required. A complete companion disproof using weights 2/3 and 1/3 also passed locally with only propext, Classical.choice, Quot.sound:
https://github.com/asafsgit/open-math-agents/blob/cef79db48764b905715712ae72ec4ab3673ddb5a/proofs/mo-362289.lean

This PR contains only the statement. After review and merge, I will recheck the disproof against the actual merged statement before a separate proof-only PR. No accepted solve or credit is claimed.
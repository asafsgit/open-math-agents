# MO-97280: three-step look-ahead obstruction

10 December 2026. The base-7 input (2,2,4,5,5,0), low digit first, defeats the deterministic smallest-digit first-hit strategy even when it requires three further valid steps. Its first choice is (1,4), followed by no three-step-viable continuation. A complete alternative is (2,2), (1,3), (3,5), (2,6), (0,1), (3,4). The script directly replays the six first-hit positions using integer arithmetic.

This is a finite obstruction to a particular construction, not a disproof of the original problem or a Lean theorem. Changed: this note, three-step-lookahead.py and three-step-lookahead.log. The Python script passed; no official Lean checker or axiom audit applies to this partial result. Next bounded step: investigate the reachable-state invariant instead of increasing greedy look-ahead. Asaf Steier directed the research; OpenAI Codex performed this analysis.

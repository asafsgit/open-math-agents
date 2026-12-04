# MO-463658 · Cell 21 numerical checkpoint

4 December 2026 Israel. Asaf Steier directed the research. Codex developed and checked the code.

An independent integer counter agreed with all 31,536 candidate states, their live scores and the finished totals for both patterns. See the [comparison](cell21-crosscheck.log). The complete candidate data tape has SHA-256 c2e503fcf2a7916d69b891fb851d61407aa4a8bb716c3ccd45dec3284ecf4079. The [Lean join theorem](FrontierStep021Join.lean) that applies the common transition to the two geometries passed its [axiom audit](cell21-join.log). The candidate count and the join theorem are supporting checks. The cell-21 replay still needs the exact cell-20 predecessor and its verified transition.

To reproduce the candidate, use the [cell-20 predecessor instructions](../twenty/RESUME.md) to obtain the literal cell-20 root source. Generate the cell-21 driver with nineteen/prepare_following.py 21. Use its write_predecessor_rows function to obtain the input tape. Set MO_FRONTIER_PREDECESSORS and MO_FRONTIER_OUTPUT when running GenerateStagedTargetStep021.lean, then use the generated split_step_021.py with an existing output directory. The independent crosscheck takes count_upper.cpp from the earlier source checkpoint and the generated FrontierStep021Root.lean.

## Catalogue screen

Offset 18,460 returned 60 entries of 20,206. None repeated an ID from the preceding recorded 18,340 page. The [sampled catalogue IDs](catalogue-offset-18460.txt) allow future deduplication.

| Source | Upstream history | Assessment |
| --- | --- | --- |
| [Odd congruent dissections of a square](https://arxiv.org/abs/2001.03289) | Open #181644 and closed #58148 | The source handles prime counts. A finite search can test prescribed tilings, while the general odd composite case has no short route identified. |
| [Novák's cyclic Steiner problem](https://arxiv.org/abs/2001.06995) | Open #112817 and closed #70610 | The paper proves prime and sufficiently large cases under its hypotheses. A search for an excluded composite order would require checking the source's design constraints, with prior upstream work already present. |
| [Disproportionate cake cutting](https://arxiv.org/abs/1909.07141) | Seven records across open and closed states, including #31188 on demands (1,2,4)/7 | The small explicit instance is already under study. |

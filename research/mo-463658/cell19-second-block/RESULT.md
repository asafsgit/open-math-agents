# MO-463658 · Cell-19 transition checks

5 December 2026 Israel. Asaf Steier directed the research. Codex developed and checked the Lean replay.

Lean 4.33.1 checked the [second 16 batches](transition-axioms.log) of the cell-19 transition for the 13×37 rectangle. Every batch has a source theorem relating its actual inputs to its deposits and a theorem checking the resulting summary. The new theorem dependencies are propext and Quot.sound. The [source hashes](transition-sources.sha256) identify the exact Lean files. The first batch in this block used the baseline procedure described in [the benchmark](../kernel-profile/RESULT.md). The rest used the faster procedure for input equalities.

One batch stopped while a parent merge was running. It passed when [checked separately](retry.log). The transition driver now writes conversion output separately from the Lean axiom audit. Reusing an unchanged checked batch [preserved the audit byte for byte](cache.log).

Lean joined the two checked blocks and verified the first 32 batches’ combined tally of 5,424 entries. The largest merge was checked in 22 ordered destination-key bands. The [merge audit](merge-axioms.log) and the [joined audit](joined.log) cover the source equality, the numerical tally and its size. The same approach resolved a medium-sized merge that hit the memory limit as a single check.

The next dependency is the full cell-19 replay, then the remaining steps of the rectangle count. The supporting geometry and the logarithmic lower bound are available in the preceding checkpoints. The complete Lean solution and official venue validation are pending.

## Reproduce

Use the modular Lean 4.33.1 build and input source from [the 01:01 snapshot](../checkpoint-2026-12-05-0101.zip), [the module assembly](../modular-assembly/RESULT.md), and [the optional kernel tactic](../kernel-profile/RESULT.md). Run `kernel-profile/check_transition_batches.py` on batch indices 16–31 in order. Omit the optional tactic on index 16 if reproducing the exact source hashes. Pass `--kernel-rfl inputs` for the remaining batches. Keep the transition and merge checkers serial when memory is constrained.

Small merges use `kernel-profile/check_parent_merges.py` on one prefix at a time. For large merges, `nineteen/band_root.py` divides the generated tally by ordered destination keys into intervals of at most 256 records. Check the resulting bands and assemble their parent with `kernel-profile/check_segmented_parents.py --jobs 1`. For this block, the banded prefixes are LLRL, LLRRR, LLRR, LLR and LL. After the parents, check `FrontierNineteenSecondSixteenSources.lean`, `FrontierNineteenFirstThirtyTwoSources.lean`, then `FrontierNineteenFirstThirtyTwoSummary.lean`.

[Original MathOverflow question](https://mathoverflow.net/questions/463658/the-fluctuations-of-a-random-path) · [RGerhardt-Pressmind's separate partial work](https://github.com/lefttosolve2/open-math-agents/issues/186626) · [Catalogue screen at offset 19,360](SCREEN.md)

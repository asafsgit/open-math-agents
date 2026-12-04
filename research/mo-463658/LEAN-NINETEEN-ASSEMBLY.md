# MO-463658 · Cell-19 transition and continuation

4 December 2026 · 22:25 Israel. Asaf Steier directed the research. Codex developed and checked the Lean components.

Lean 4.33.1 checked the aggregate cell-19 transition from the exact input list to the exact merged summary. It also checked that this transition preserves both square replays once supplied with the checked predecessor and its input equality. The resulting intermediate snapshot has 21,696 entries with distinct keys. The five declarations in the [transition](nineteen/transition.audit.log) and [continuation](nineteen/continuation.audit.log) use only propext, Classical.choice and Quot.sound. The concrete replay requires instantiating the continuation with the cell-18 checkpoint. An import-only probe reproduced the delay loading the cell-18 module. The small final assembly process was killed after several minutes without producing a certificate. The independent transition and continuation checks both finished. The [small final assembly](nineteen/FrontierNineteenRoot.lean) is saved for verification.

An independent exact count matched 26,144 cell-20 states for both patterns. The old destination bands and next input groups yield 184 common segments over 21,696 rows. The next run can resume checking the individual destination bands and input links before checking full cell-20 assembly. The remaining rectangle cells and the four final bounds still require a checked certificate. Lean also checked the three radix-addition lemmas in FrontierRadixAddition.lean. Performance on a full replay has yet to be measured.

The four strip-radius bridge files are preserved verbatim from the verified earlier handoff. The geometry work uses the original MathOverflow square and its least-deviation convention. Keep the earlier generated inputs and dependency sources from the [21:41 recovery checkpoint](https://chatgpt.com/library?file_id=libfile_fde3_f-a700e209e80c8191bb78232f7b82aa74_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal). To replay the split assembly, build FrontierNineteenTransition, FrontierNineteenContinuation and FrontierNineteenRoot in that order against the previously checked modules on LEAN_PATH.

## Public status

[Asaf's MO-306489 statement PR #168621](https://github.com/lefttosolve2/open-math-agents/pull/168621) remains open at the exact fork head. No reviews or checks were posted. Left to Solve records the submission as sent. The statement is absent from upstream main. [Issue #186626](https://github.com/lefttosolve2/open-math-agents/issues/186626) is RGerhardt-Pressmind's separate partial work. The all-state exact search returned that issue and no PR for MO-463658. Verified public credit for asafsgit remains 0/6.

## Catalogue screen

Offset 18,340 with limit 60 yielded 60 of 20,197 open unsolved entries in the tied difficulty band. Three shortlisted source IDs had prior open and closed upstream records. None displaced the current target.

| Source | Venue records | Assessment |
| --- | --- | --- |
| [arXiv:1812.06288](https://arxiv.org/abs/1812.06288) | Open #184171, closed #13617 | A graph-metric line conjecture with no short proof route found. |
| [arXiv:1902.00612](https://arxiv.org/abs/1902.00612) | Open #173412 and #169237, closed #102885 | A global Gallai–Ramsey claim. Checking examples would leave the reduction to all graphs open. |
| [arXiv:1901.09560](https://arxiv.org/abs/1901.09560) | Open #164557 and #178994, closed #178841 and #92949 | Existing submissions cover the shortlisted triangle-degree formulation. |

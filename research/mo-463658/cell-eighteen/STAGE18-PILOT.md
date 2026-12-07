# MO-463658 · Cell 17 replay and cell 18 pilot

7 December 2026 · 09:28 Israel. Lean checked the complete cell-17 transition from the saved cell-16 state. Its chronological theorem assumes that the saved cell-16 state agrees with the earlier scan. Lean linked the 128 checked inputs of the cell-18 pilot to the cell-17 output snapshot.

An evaluation from the saved cell-17 inputs emitted 30,208 deposits. Independent integer folding matched all 18,048 rows and both retired scores in the earlier cell-18 table. Lean 4.33.1 separately checked 256 deposits from the first 128 inputs in four packets. The diagnostic for the remaining deposits still needs kernel certificate checks. The full 13×37 certificate remains incomplete.

[Kernel axiom audit](stage17-stage18-audit.log) · [Diagnostic source](DumpStage18Deposits.lean)

## Reproduce

Restore the [07:47 checkpoint](../../CHECKPOINT-2026-12-07-0747.md) and its source-matched detached Lean cache first. Overlay this checkpoint's updated cell-17 generators and regenerate the detached source before restoring the incremental cache. Regenerate the additional source with [generate-stage18-dump.py](generate-stage18-dump.py), run its Lean diagnostic, then use [check-stage18-deposits.py](check-stage18-deposits.py) with the new TSV, the existing `later-stages.tsv`, and the detached source directory. This emits the four pilot sources. Run [connect-stage18-input.py](connect-stage18-input.py) with the detached source directory to generate the row-projection sources. Restore this checkpoint's incremental cache with the same cache script and source/build roots used for 07:47. The sources and axiom logs distinguish the diagnostic arithmetic from the kernel-checked packets.

Asaf Steier directed the research. Codex developed and checked the Lean work.

Connect the saved cell-16 state to the earlier certified scan and extend the cell-18 kernel check.

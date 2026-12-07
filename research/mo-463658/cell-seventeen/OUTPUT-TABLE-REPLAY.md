# MO-463658 · Cell-17 output tables

7 December 2026 · 05:53 Israel. The [exact data comparison](exact-packet-outputs.log) found that the 100 archived literal packets give precisely the saved sequence of 25,600 deposits. It independently rebuilt all 118 destination bins, preserving the input order within each bin, and recomputed all 15,104 output rows, including their per-lane counts.

The independent Lean test checks the destination membership and tally arithmetic directly on the resulting per-band lists. The recovered checkpoint contains **53 Lean-checked bands (6,784 rows)** in this form, including **18 bands (2,304 rows)** outside the 48 previously checked against the routed replay. [Lean axiom audit](isolated-replay-audit.log).

These supplemental checks use literal deposits. The earlier 48 destination bands remain the current replay-linked checkpoint. Finishing the full kernel certificate still requires linking the remaining target bands to the formally verified packet lookup and joining the chronological step.

## Smaller replay dependencies

The [isolation generator](isolate-early-replay.py) copies the archived Lean source to a separate tree. From six shared modules it removes only declarations specific to later cell-20 computations and drops the corresponding imports. It preserves generic declaration bodies and does not edit the original certificate source. For the cell-17 target, this reduces the dependency closure from 2,098 to 1,640 local modules. Lean 4.33.1 compiled the isolated generic replay and packet interfaces and reported only standard axioms. The full isolated replay build is incomplete.

## Reproduce or resume

Set TOPIC to the recovered research/mo-463658 directory and WORK to a local scratch directory. The archive stores the isolated and canonical build caches separately.

1. Run [verify-packet-outputs.py](verify-packet-outputs.py) on TOPIC for the exact data cross-check.
2. Run the isolation generator with TOPIC/replay as source and WORK/replay as destination.
3. Run [generate-output-audit.py](generate-output-audit.py) with TOPIC and WORK/replay to generate the independent Lean modules.
4. Run the existing [cache restore script](../cache-checkpoint.py) with mode restore, WORK as both the source root and cache root, and the isolated replay cache ZIP. This checks the source hashes and restores to WORK/lean-replay.
5. Run the [dependency build script](../rebuild.py) with WORK/replay, WORK/lean-replay, the path to Lean 4.33.1, a worker count, and target FrontierVerifiedSeventeen. To rerun the independent arithmetic tests, request targets FrontierStage17OutputAudit00 through FrontierStage17OutputAudit117.

The current release concerns local research. Asaf Steier directed it and Codex prepared and checked the dependency and arithmetic work.

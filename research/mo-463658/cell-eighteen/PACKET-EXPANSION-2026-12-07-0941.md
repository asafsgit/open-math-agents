# MO-463658 · Expanded cell-18 certificate

7 December 2026 · 09:41 Israel. Lean 4.33.1 checked the transitions on 6,080 of 15,104 input rows, including the first 128 from the previous run. It checked routing for 5,760 inputs across 45 blocks. The composed routing source theorem covers the first 3,840 inputs of the saved ordered table. Independently, Lean checked 7,680 of 18,048 output rows across 60 bands. For each verified band, checked properties are its tally values, exact support, key order and range. Lean also checked that all 15,104 input keys are distinct. Lean linked the first 3,840 routed inputs to the incoming cell-17 snapshot. [Axiom audit](audit-2026-12-07-0941.log)

The remaining cell-18 inputs, output bands and whole-step link to the incoming state still need verification. The 13×37 numerical certificate and the earlier chronological join remain open.

## Reproduce

Restore the [09:28 checkpoint](../../CHECKPOINT-2026-12-07-0928.md) and its base cache. Use its `stage18-deposits.tsv` and the earlier `later-stages.tsv`. Generate the detached source and existing pilot first. Run [check-stage18-full.py](check-stage18-full.py) and [generate-stage18-output.py](generate-stage18-output.py), each with the deposits TSV, the historical stages TSV and detached source directory. Then run [generate-stage18-routing.py](generate-stage18-routing.py) with the detached source directory and deposits TSV. Copy [FrontierStage18DistinctKeys.lean](FrontierStage18DistinctKeys.lean) to the detached source and restore the incremental cache by source hash.

The batch targets are FrontierStage18InputPacket004 through 471 and FrontierStage18Output000 through 140. The source grouping targets start at FrontierStage18RouteChunk000 in increments of five. Run [connect-stage18-prefix.py](connect-stage18-prefix.py) with the detached source and 29 to reproduce the leading snapshot attachment. The whole source theorem in FrontierStage18FullRouting depends on the completed routing prefixes. The [chunk builder](build-stage18-chunks.py) checks groups as their packet dependencies finish. Input and output checks are separate until that whole source theorem and the output filters are connected.

Asaf Steier directed the research. Codex developed the certificate generators and performed the kernel checks.

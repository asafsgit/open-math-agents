# MO-463658 · Cell-17 arithmetic and detached replay

7 December 2026 · 07:00 Israel. Lean 4.33.1 checked the tally values and destination membership of **all 118 bands, covering 15,104 rows**, using the exact saved deposit lists. The [full audit](all-118-output-audit.log) contains 236 named checks. These results extend the preceding checkpoint of 53 bands.

The local [detached replay generator](isolate-stage17.py) takes the saved 100 blocks of cell-16 rows, preserving the literal entries and their order. It separates the verification of the 17th transition from replaying the earlier sixteen cells. Lean proved that the input snapshot has distinctly ordered keys and compiled it without depending on the older chronological replay. The new replay rebuilt 5 packet checks and 1 complete routing groups. [Input and packet audit](detached-input-and-packets-audit.log).

The detached output modules explicitly compare their routed deposits and output rows with the independently audited literals. Their planned final theorem has the earlier chronological replay as a formal hypothesis. This work does not certify the complete chronological stage or the full 13×37 calculation.

## Recover

This delta is based on the [05:53 source checkpoint](https://chatgpt.com/library?file_id=libfile_fde3_f-0ffdbd6f2d5081918859ed4f6947fc2f_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal), SHA-256 0f0468f5526dcfb695587ac3f19e02c6af5812544c5abcd450d3b1c68a62257c. Extract the source checkpoint, then overlay the delta's research files. Existing isolated and canonical caches remain independently usable.

1. Generate the isolated early source with [isolate-early-replay.py](isolate-early-replay.py), passing the canonical replay directory and an isolated working source directory.
2. Generate the audit modules in that isolated source directory with [generate-output-audit.py](generate-output-audit.py), passing the MO-463658 research directory and the isolated source directory.
3. Run [isolate-stage17.py](isolate-stage17.py) on the isolated source directory, with a new detached working directory named replay.
4. Use [cache-checkpoint.py](../cache-checkpoint.py) in restore mode. Pass the parent of the detached replay directory as both the source and build roots, and the delta's detached cache ZIP. This checks each source hash and restores compiled modules to lean-replay.
5. Call [rebuild.py](../rebuild.py) with the detached replay directory, the restored lean-replay directory, the Lean 4.33.1 executable, the worker count, and target FrontierVerifiedSeventeen.

The detached cache contains 442 modules. Its SHA-256 is `517dfba2f3e2d6a61984d295e91820955d013b738d3dbed82e572f5c01a87cae`. Asaf Steier directed the research. Codex prepared and checked the isolated proofs and recovery.

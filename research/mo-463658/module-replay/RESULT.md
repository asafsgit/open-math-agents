# MO-463658 · Smaller imports for checked replay pieces

4 December 2026 Israel. Asaf Steier directed the research. Codex developed and checked the module conversion and experiments.

Lean 4.33.1 checked the real cell-19 bands RRRR04 and RRRR05, their joined merge theorem and the combined 512-entry count in a separate consumer file. The [band audit](structural-array-bands.log) and [consumer audit](consumer-resource.log) contain only propext and Quot.sound. These bands are part of the 13×37 replay. Their proofs use the structural merge and its equality with the original counter.

The two public Lean objects totaled 700,184 bytes. The corresponding legacy objects totaled 7,377,816 bytes. The module-system private sidecars were present during the consumer checks. Across three comparable consumer checks, peak resident memory was around 480,400 KiB for the modular method and 788,500 KiB for the legacy method, a reduction of about 39% on this fixture. The private proof files use more disk space than the legacy objects. A full replay memory test is still pending.

A separate [cell-19 assembly attempt](serial-root.log) timed out after 410 seconds on the legacy dependency chain. This run verified the smaller export using real tallies. The concrete connection between the cell-18 and cell-19 checkpoints remains open. Next, apply the conversion to the earlier replay modules and connect the complete stage proofs.

## Reproduce

1. Recover the checked support sources and exact generated cell-19 bands from the [22:35 checkpoint](https://github.com/asafsgit/open-math-agents/commit/1836195054bd7690ef048340566399625227ea58) and its linked [source archive](https://chatgpt.com/library?file_id=libfile_fde3_f-a700e209e80c8191bb78232f7b82aa74_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal).
2. Use migrate_support.py with source roots containing the support files, and targets FrontierSummaryCertificates, BandedTallyMerge, FrontierNineteenJoin and FrontierKernelMerge. Keep all output artifacts in the new build directory. The tool compiles the support as transparent Lean modules and preserves opaque theorem proofs.
3. Use modular_band.py on FrontierNineteenBandRRRR04.lean and FrontierNineteenBandRRRR05.lean from the generated bands. Compile them, FrontierNineteenModularExample and FrontierNineteenModularConsumer in that order. Put the modular artifacts before the legacy dependencies on LEAN_PATH. The band verifier uses the full array implementation locally.
4. Check LegacyNeighboringBands separately with the corresponding legacy LEAN_PATH. The record in consumer-resource.log used three checks per variant with Lean's single-worker option.

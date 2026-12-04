# MO-463658 · Verified band assembly and predecessor tape

5 December 2026 Israel. Asaf Steier directed the research. Codex developed and checked the module conversion and experiments.

Lean 4.33.1 verified all 57 terminal cell-19 bands, their joined tally equality and its 21,696 entries. The [whole assembly comparison](band-assembly-compare.log) checked the same lemmas under modular and legacy imports. Peak resident memory was 677,504 KiB versus 1,031,868 KiB, about 34% lower on this run. The two checks took 2.14 and 2.58 seconds, respectively. This measurement covers the destination tally assembly. The full dependency chain through the earlier cell replays still needs verification.

Lean also verified all 47 terminal cell-18 bands and their joined tally equality. The [predecessor tape proof](old-tape-audit.log) checks that the joined cell-18 tally equals the list of 174 common subdivisions used in the legacy cell-19 provenance. The [tape count](modular-tape-count.log) checks 18,048 entries. All these declarations use only propext and Quot.sound. The [first cell-19 input batch](modular-leaf.log) passed the modular transition check, and its [link to the predecessor subdivision](modular-leaf-link.log) also passed. The remaining input batches and the earlier replay correctness theorem still need to be joined.

## Reproduce

Use the [earlier module instructions](../module-replay/RESULT.md) to build the module-system support. Run check_modular_bands.py with the saved cell-18 or cell-19 root source, its generated bands directory, a work directory and the modular build directory. The driver compiles each band and emits the joined module. For the cell-19 memory comparison, place FrontierNineteenModularCount.lean in the generated src directory and run measure_modular.py with the work directory and modular build directory while LEAN_PATH still points to the legacy dependencies.

Use the legacy cell-19 input-link source directory with check_modular_provenance.py, a separate working directory and the modular build directory. Compile FrontierNineteenModularTapeCount after it. The public names and tape subdivisions match the earlier checked source.

For the input batch, prepare copies of FrontierKernelLeaf and FrontierWordCodec by exposing their private definitions in the module build. Add import all Init.Data.List.Sort.Basic before the existing imports in the FrontierKernelLeaf copy. Build them with migrate_support.py using those copies as the first source root. Use modular_leaf.py on the packed structural FrontierNineteenPartLLLLLLL.lean and verify it. Add the module header and public imports and theorem to the saved FrontierNineteenNewLinkLLLLLLL.lean before checking the link. The proof inputs remain the saved certificate data.

## Catalogue screen

Offset 18,640 with limit 60 returned 60 of 20,139 entries. The sampled IDs are preserved in [the catalogue record](catalogue-offset-18640.txt).

| Candidate | Evidence and disposition |
| --- | --- |
| [Spanning forests in regular graphs](https://arxiv.org/abs/2105.06801) | Open PR #171291, closed PR #62498 and [review #190854](https://github.com/lefttosolve2/open-math-agents/issues/190854), which cites a 2026 resolution. Defer pending the prior-work assessment. |
| [Covering a crosspolytope](https://arxiv.org/abs/2103.10004) | Open PR #185234 and closed PR #84166. A finite covering construction would need to address the original geometric quantifiers. |
| [Square-free doubled patterns](https://arxiv.org/abs/2105.04673) | Closed PR #71860. The paper handles up to four variables. One possible finite search would look for a larger square-free pattern with a provable maximum length for binary avoiding words. Its exact status and previous submission would need further review before investment. |

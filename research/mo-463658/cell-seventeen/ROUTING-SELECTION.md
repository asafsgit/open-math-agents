# MO-463658 · Connecting routing bins to output tallies

7 December 2026 · 07:47 Israel. Lean 4.33.1 verified that sparse lookup in the 100 saved routing tables returns the exact deposit list used by each of the 118 arithmetic checks, covering 15,104 output rows. Each equality preserves deposit order and multiplicity. The existing arithmetic checks establish tally entries and support from those lists.

Lean also checked the general projection theorem from a list of certified packets to the selection from its bin tables, and checked 4 of the 20 individual routing-group projections. The source-matched cache now contains 29 detached packet checks and 4 complete routing groups. [Selection and projection audit](routing-selection-audit.log)

The generated global bridge composes the group projections and uses the general theorem to transfer all band selections. Its remaining concrete projections depend on the unfinished detached packet replay. The standalone arithmetic and selection checks concern saved tables. The complete chronological cell-17 step and the 13×37 certificate are pending.

## Reproduce

1. Reconstruct the detached working source using the [prior instructions](DETACHED-STAGE17.md). Copy [FrontierStage17RouteProjection.lean](FrontierStage17RouteProjection.lean) there and run [check-stage17-bin-selection.py](check-stage17-bin-selection.py) with that source directory.
2. Restore the source-matched cache from this checkpoint using [cache-checkpoint.py](../cache-checkpoint.py). As before, the source directory is named replay under the source root.
3. The target names are FrontierStage17SavedSelection00, 04, 08, and so on through 116. They depend on the saved tables and arithmetic modules. The targets from FrontierStage17SavedBinLink00 through 95, in steps of five, depend on checked routing groups. Finish them and check FrontierStage17SavedBinBridge before using it to link the global arithmetic bands.

Asaf Steier directed this research. Codex prepared the Lean code and checked the supporting theorems.

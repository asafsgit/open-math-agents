# Left to Solve research checkpoint

6 December 2026, 01:19 Israel. Asaf Steier directs the research. Codex prepared the formal and computational checks.

## Random path

Lean 4.33.1 checked 1,017 more inputs in the cell-20 prefix. The joined checkpoint covers 7,458 transitions, including the first 2,034 inputs of the third section. Lean checked that the cache can reuse 85 connectivity plans one row later, use array indexing, and preserve the original order when cached slices and ordinary slices alternate. The same 85 later-row inputs took 18.413 seconds of median CPU time with direct replay and 1.340 seconds with the already checked plans. The benchmark excludes one-time preparation and its check. The 13×37 bound still awaits the full replay.

[Original problem](https://mathoverflow.net/questions/463658) · [RGerhardt-Pressmind's partial issue](https://github.com/lefttosolve2/open-math-agents/issues/186626)

```text
'MO463658.FrontierCounter.Twenty.nextRow_keys_match' does not depend on any axioms
'MO463658.FrontierCounter.Twenty.nextRow_uses_sample_plans' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.Twenty.nextRow_arithmetic' does not depend on any axioms
'MO463658.FrontierCounter.Twenty.nextRow_matches_counter' depends on axioms: [propext, Quot.sound]

'MO463658.FrontierCounter.selectPlanSlots_map' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.checkedPlanSelection' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.replayPreparedPrefix' depends on axioms: [propext, Quot.sound]

'MO463658.FrontierCounter.selectPlanArray_toArray' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.replayPreparedArrayPrefix' depends on axioms: [propext, Quot.sound]

'MO463658.FrontierCounter.ReplaySlice.deposits_eq' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.replayVerifiedSlices' depends on axioms: [propext, Quot.sound]
'MO463658.FrontierCounter.Twenty.lr_2034_deposits_checked' depends on axioms: [propext, Classical.choice, Quot.sound]
'MO463658.FrontierCounter.Twenty.lr_2034_state_checked' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Square tiling

An additional 128 intervals in the 31-square 15+16 partition search screened 1,036,041 pairs without finding a witness. The first unchecked mask begins at 150,994,944. [Original problem](https://mathoverflow.net/questions/332294)

## Catalogue

Offset 11,880 returned 60 entries. All four shortlisted entries have submission history. [MO-222365](https://github.com/lefttosolve2/open-math-agents/pull/169360) · [MO-226289](https://github.com/lefttosolve2/open-math-agents/pull/139635) · [MO-230843](https://github.com/lefttosolve2/open-math-agents/pull/183518) · [MO-232311](https://github.com/lefttosolve2/open-math-agents/pull/186755)

The cumulative recovery ZIP has SHA-256 `133632cebabea90abfe9045ea294ee90ecae17dc5ac6eb03bac6ddf997e9aba6`.

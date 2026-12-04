# MO-463658 · Second-row work and source lower bound

4 December 2026 at 16:24 Israel. Asaf Steier directed the project priorities.
Codex developed and conducted these local Lean checks.

Lean verified cell 14 for both blocked patterns and all 10,240 distinct resulting records. At this checkpoint Lean has also checked 126 intermediate
assembly modules. The replay uses the verified first-row checkpoint.
The independent source-exhaustion theorem passed.
Equal destination keys from sibling subtrees are merged with arithmetic on
their full tallies. Partitioning the destination into disjoint key ranges lets
Lean check those merges independently. The [rebuild script](fourteen/check-fourteen.sh)
uses the compiled first-row checkpoint and reconstructs the candidates.

[SquareLowerCount.lean](SquareLowerCount.lean) proves that the number of
colorings admitting a crossing at radius r is bounded by the count in
which every sampled column contains both colors. The crop includes both cells
beside each candidate edge, so a constant column rules out an interface crossing.
The argument counts disjoint columns exactly and restores the freely chosen
outside square cells.

[DyadicSquareLower.lean](DyadicSquareLower.lean) gives an unconditional lower
radius m = floor(log₂(n)/4) for n ≥ 16 in the source model. At most a fraction
2^(-m) of the uniform colorings admit a crossing within m. Lean also checked
[the two bounds together](DyadicSquareBounds.lean) in the same source model.
The upper bound still takes the finite rectangle certificate and wired duality
as inputs. The independently verified lower bound has neither hypothesis.

The [audit](lean-fourteen.log) records the standard axioms. The total
rectangle calculation and official venue proof remain incomplete.
Continue the second row from the checked cell-14 snapshot and verify the full rectangle count.

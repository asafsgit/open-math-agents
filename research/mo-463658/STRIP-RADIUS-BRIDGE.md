# MO-463658 · From a grid obstruction to the finite probability event

4 December 2026. Asaf Steier directed the research. Codex developed and checked these Lean proofs.

- `StripArm.lean` extracts a monochromatic walk entirely in random columns from any monochromatic bottom-to-top walk. A true walk starts just above the seam and ends at the top. A false walk is read in reverse and starts just below the seam. The result applies to radius zero as well.
- `StripRadius.lean` maps the walk to the integer lattice and stops at its first visit to distance `r`. Any coloring extension agreeing on the random cells preserves that witness.
- `StripPercolation.lean` connects the witness to the existing `ChildRadius` event. Complementing the coloring for a false arm makes it an open-site event. The combined theorem leaves one candidate root per random column per color for the union bound.

The five new declarations audited in Lean 4.33.1 use only `propext`, `Classical.choice`, and `Quot.sound`, or subsets thereof. Build from this directory with `LEAN_PATH` set to an empty build directory. Compile `FiniteExitCore`, `FiniteExitCounting`, `RectangleExitGeometry`, `RectangleChildTransfer`, `FiniteChildCoordinates`, `FiniteFiberAssignments`, `FiberExitSpaces`, `FiberExitBound`, `StripArm`, `StripRadius`, and `StripPercolation` in that order with `lean -o "$LEAN_PATH/$module.olean" "$module.lean"`.

The theorem takes a monochromatic vertical walk as input. The existing wired-rectangle obstruction argument and these modules still need to be composed in the same model, and the finite probability count must be joined to the square crossing event. The four 13×37 rectangle counts still require a kernel-checkable certificate. The new work is supporting research and carries no upstream proof verdict.

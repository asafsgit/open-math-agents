# MO-463658 · Wired rectangle duality in Lean

7 December 2026. The local development now proves the previously assumed wired complementary-crossing theorem. The logarithmic fluctuation tally for the source square follows from that theorem and the remaining numerical bounds for the 13×37 counter.

## Argument

Mark primal vertices reachable from the wired left edge by open edges, and dual faces reachable from the wired bottom edge by closed edges. Assume both crossings fail. The two integer markings take values zero and one. The primal marking is one at the left and zero at the right. The dual marking is one below and zero above the rectangle.

For each column, sum the successive vertical differences of the dual marking, weighted by the primal marking at the left end of each horizontal edge. Moving the weight to the right end leaves the sum unchanged. On an open edge the two weights agree, and on a closed edge the dual difference vanishes. To move to the next column, subtract the sums for the two adjacent dual columns and telescope. The boundary differences vanish, and every remaining term is zero by the corresponding rule for the vertical edges. The weighted sum is therefore the same at both ends. Its prescribed values are minus one and zero, a contradiction. This argument covers all dimensions used by the wired model, including degenerate widths and heights permitted by its indexing.

## Scope and reproduction

- [RectangleFlux.lean](geometry/RectangleFlux.lean) checks the telescoping identity and the contradiction.
- [RectangleDuality.lean](geometry/RectangleDuality.lean) instantiates it for the existing edge and terminal definitions. It discharges the duality premise of the previously checked least-deviation theorem.
- [Axiom audit](rectangle-duality-audit.log) lists the three new declarations. Lean 4.33.1 reports only standard axioms. It does not yet evaluate the numerical rectangle bound.
- Compile the dependency closure from the recovered checkpoint with the included rebuild script, specifying the geometry source directory, a build directory, Lean 4.33.1, a worker count, and target RectangleDuality.

Asaf Steier directed the research. Codex developed and checked this discrete summation argument. Other contributors have separate pending H2 and H3 submissions. The local result composes with the fork's existing model and has no official checker or venue acceptance.

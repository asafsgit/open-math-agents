# A bounded catalogue screen for MO-332294

2 December 2026. Asaf Steier directed the research. Codex implemented and ran the catalogue screen. [Source question and clarification about multiplicity](https://mathoverflow.net/questions/332294) · [One upstream record](https://github.com/lefttosolve2/open-math-agents/pull/65750).

The source asks for a single \(n>2\) such that the squares of distinct side lengths \(1,\ldots,n\), each used once, can be divided among at least two rectangles with at least two squares each. This makes a finite construction sufficient. The one known all-state upstream record is a merged PR. The current statement and proof files could not be independently read during candidate screening, and this screen establishes no submission eligibility.

## Catalogue approach

[Anderson's simple perfect squared rectangle catalogue](https://www.squaring.net/sq/sr/spsr/spsr.html) supplies tablecode files for orders 9 through 17. The [search script](screen-squared-rectangle-catalogue.py) verifies that each line has the advertised number of distinct sides and that their squared areas sum to the rectangle area. Each row and each positive integer scaling within the bound gives an exact-cover row on the available side lengths. A candidate partition uses pairwise disjoint rows with union equal to \(\{1,\dots,n\}\), omitting the single-row case by construction.

The [search results](catalogue-cover-screen.txt) record how many targets were ruled out by a missing side, exhausted by recursive cover search, or reached the state budget. The exhaustive run through 260 gives no cover with these catalogue entries and their scalings. Rectangles outside the catalogue, including compound perfect rectangles, are outside this finite screen. There is no counterexample or proof claim.

For reproduction, download the tablecode archives `o9spsr.txt.zip` through `o17spsr.txt.zip` from the catalogue page, extract them to a directory with their original text filenames, and run the checker with `--data <directory> --bound 260 --budget 4000`.

## A geometry reduction for a future search

A finite tiling of a rectangle by squares can be assumed aligned with the rectangle. In fact, choose a boundary-sharing square and join an interior point of that square to a point in any other tile by a generic polygonal path inside the rectangle. Choose the path to avoid all tile vertices and to cross sides transversely. Each crossing shares a nonzero segment of collinear sides locally, hence adjacent squares have parallel side directions. This propagates the boundary alignment to every tile. For integer square sides, a generic horizontal cut through the interior of a tile traverses only integer-width squares from the left boundary to the tile's left edge, so each horizontal coordinate of a tile corner is integral relative to the left boundary. The vertical argument gives the same for the height coordinate. Thus integer rectangle dimensions and integer-coordinate placements suffice for a cell-based search.

A next experiment is to include perfect squared squares and compound rectangles in the exact-cover input, or exploit the integer-coordinate search directly. Any positive witness needs its actual placement and a check of the upstream statement before submission.

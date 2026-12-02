# Extended search for MO-332294

2 December 2026, Israel. Asaf Steier directed the project. Codex built and ran the searches. The [source question and comments](https://mathoverflow.net/questions/332294) ask for a partition of the squares of side lengths (1,ldots,n), one of each size, into at least two rectangles with at least two squares apiece. The [merged statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-332294.lean) has these conditions and specifies disjoint interiors and equality of areas. It came from [max-otc’s PR #65750](https://github.com/lefttosolve2/open-math-agents/pull/65750).

| Search | Scope | Result |
| --- | --- | --- |
| Catalogue and integer scalings | Anderson simple perfect squared rectangles of orders 9–17 and Skinner’s 13,302 perfect squared square records | 21,884 distinct sets of side lengths. No cover for any (3le nle500). |
| Catalogue with one square replaced | For each retained layout, substitute a retained squared-square layout for one equal-sized tile, keeping the final sides distinct | 30,624 additional sets, 52,508 in total. No cover for any (3le nle500). |
| Direct geometry | All possible rectangle components of a partition with (3le nle19) | The only usable candidate side set is ({1,4,7,8,9,10,14,15,18}), tiling a (32	imes33) rectangle. No partition exists in this range. |

Both catalogue experiments exhausted the exact-cover search tree at every tested size. Catalogue coverage is limited to the listed inputs and operations. The geometric result is an exhaustive computation with an explicit search argument, pending Lean formalization. The original existential question remains open in this work.

## Geometric search argument

The [previous note](CATALOGUE-SCREEN.md#a-geometry-reduction-for-a-future-search) explains alignment and the integrality of tile coordinates. For a selected set of sizes, add their squared areas, then test every factor pair for the rectangle dimensions, up to swapping axes. Each dimension must be at least the largest selected side.

For a fixed rectangle and consistent partial placement, take the lowest uncovered grid cell, breaking ties toward the left. Any tile covering that cell in a completion has its lower-left corner at the cell. Extending lower or farther left would include an earlier uncovered cell or overlap a tile already placed. Try every remaining side length that fits at that corner over contiguous columns of equal filled height, and recurse. This enumerates all completions. The search found no tileable set with two through eight sizes. Consequently at (nle19) each component can use at most (19-9=10) sizes, because at least one other component requires nine. The search finished all subsets with nine and ten sizes and all their viable dimensions. The [results](extended-search-results.txt) include the one layout, in placement order.

## Reproduction

Use the [Anderson tablecodes](https://www.squaring.net/sq/sr/spsr/spsr.html) extracted under their original names `o9spsr.txt` through `o17spsr.txt`. Extract [Skinner’s 00TABLE](https://www.squaring.net/downloads/00table.zip) as `skinner-00TABLE.txt` in the same directory. The row builder retains one representative catalogue layout per side set. For a positive result, reconstruct and independently check coordinates, including any compound substitutions, before translating the witness to Lean.

```sh
g++ -O3 -std=c++20 search-tiling-cover.cpp -o search-cover
g++ -O3 -std=c++20 enumerate-geometric-tilings.cpp -o enumerate-tilings
python3 build-tiling-rows.py DATA base.txt --bound 500
python3 build-tiling-rows.py DATA compound.txt --bound 500 --substitute-squares
./search-cover base.txt 3 500 200000
./search-cover compound.txt 3 500 200000
./enumerate-tilings 19 200000 > geometry-unsorted.txt
python3 -c 'import sys; print(*sorted(sys.stdin, key=lambda row: max(map(int, row.split()[3:]))), sep="", end="")' < geometry-unsorted.txt > geometry.txt
./search-cover geometry.txt 3 19 200000
```

The next experiment is to extend the direct search with cached skyline states and to prioritize larger catalogue families that can cover constrained small sides.

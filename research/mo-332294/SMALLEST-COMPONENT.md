# Smallest-component search for MO-332294

2 December 2026, Israel. Asaf Steier directed this work. Codex developed and ran the searches. [Original question and author clarification](https://mathoverflow.net/questions/332294) · [Merged formal statement by max-otc](https://github.com/lefttosolve2/open-math-agents/pull/65750).

An exhaustive search proves that the squares with side lengths $1,\ldots,n$ cannot be partitioned as requested for $3\le n\le22$. This improves the [previous bound of 19](EXTENDED-SEARCH.md). The unrestricted existence problem remains open in our work, and the computation awaits Lean formalization.

## Reduction and exhaustive check

The [integer-placement argument](CATALOGUE-SCREEN.md#a-geometry-reduction-for-a-future-search) reduces arbitrary rectangle tilings by these squares to integer dimensions and positions. For a prospective rectangle component, enumerate every factor pair of its total area, up to swapping axes, with both factors at least its largest side.

Computing all tileable subsets of sizes 2–8 gives none, so every component needs at least 9 distinct sides in this range. For $n\le22<3\cdot9$, any partition would have exactly two components. Its smaller component has at most 11 sides. Among subsets of $\{1,\ldots,22\}$ with 2–11 sides, the only tileable one is $\{1,4,7,8,9,10,14,15,18\}$. Its complement cannot tile at any target from 18 through 22. Below 18, two components of nine sides already exceed the number of squares available.

The [new C++ search](search-tiling-pairs.cpp) can stop after enumerating possible smaller components. It tests only the relevant complements at larger sizes. Its placement search fills the bottom-leftmost empty cell, as before, and rejects a partial skyline when some local minimum lacks a fitting unused side. For a plateau lower than both adjacent columns that exist, a tile covering its leftmost cell at that level has to start in the plateau and end within it. An adjacent higher column is already filled at that level. Different such plateaus require distinct tiles, even when their levels differ, since each indicated tile touches the lower edge of the unfilled region at the plateau's level. Thus for every capacity $t$, there must be at least as many unused sides at most $t$ as valleys with maximum allowable sides at most $t$.

The prior [geometry enumerator](enumerate-geometric-tilings.cpp), which has no valley rejection, independently finished all subsets with no more than 11 sides through 22 without exhausting any search budget in those sizes. The [Python grid check](check-small-tiling-complements.py) checked the five complements directly without a skyline or valley filter. Three complements have one candidate dimension pair each. Two have none.

## Reproduction

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic search-tiling-pairs.cpp -o search-pairs
./search-pairs 22 200000
python3 check-small-tiling-complements.py
```

The [search evidence](smallest-component-results.txt) records the completed runs. The next step is to extend the geometric bound and resume the wider catalogue search at the first untested target.

## Catalogue extension

The earlier [row builder and exact-cover search](EXTENDED-SEARCH.md) were rerun with the row bound 800 and the same one-level substitutions. They generated 383,689 distinct masks up to that bound. At this checkpoint every target 501–525 was exhausted with no witness or budget hit. Each target uses only masks with maximum side at most that target. Continue from 526 with the following commands.

```sh
python3 build-tiling-rows.py DATA compound-800.txt --bound 800 --substitute-squares
./search-cover compound-800.txt 526 800 200000
```

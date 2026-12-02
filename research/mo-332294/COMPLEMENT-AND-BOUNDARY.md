# Complement and boundary screens for MO-332294

2 December 2026, Israel. Asaf Steier directed the work. Codex wrote and ran the searches. [Source question](https://mathoverflow.net/questions/332294) · [Formal statement by max-otc](https://github.com/lefttosolve2/open-math-agents/pull/65750).

The exhaustive evidence extends nonexistence of a tiling partition from 22 through 23. The [earlier exhaustive enumerator](search-tiling-pairs.cpp), on subsets of $\{1,\ldots,24\}$ of sizes 2 through 11, found one tileable set $\{1,4,7,8,9,10,14,15,18\}$. Every rectangle in a partition has at least nine squares, so up through 23 a partition would consist of two rectangles and its smaller member would have size at most 11. The [independent grid check](check-tiling-complements-through24.py) establishes that the complement of the one candidate cannot tile for targets 18 through 24. At 23 the complement has just two possible dimensions, $38\times86$ and $43\times76$, and both were exhausted. The balanced 12+12 case at 24 needs its own completed search.

## Necessary bound from opposite edges

Consider a rectangle of integer dimensions $w\le h$ tiled by squares of distinct integer sizes. The tiles touching the left edge have side lengths summing to $h$, and this is also true on the right. A tile counted in both sums must have side $w$ and there is at most one such tile. Thus $2h\le\sum_{s\in S}s+w\,\mathbf{1}_{w\in S}$. When a size exceeds $w$ the dimensions already fail. The [revised exact search](search-tiling-pairs-with-boundary.cpp) uses this condition along with the area and dimensions. Once the minimum component size is established by exhaustive enumeration, it also skips a prospective smaller component whose complement fails the boundary and dimension checks at every applicable target. These are necessary tests at every step, so the search retains every valid partition.

## Catalogue extension

The [catalogue generator](build-tiling-rows.py) at row bound 800 already produced 383,689 distinct rows. The [exact-cover search](search-tiling-cover.cpp) has now exhausted 501–565 with no witness from those rows, extending the documented range of the catalogue method. The catalogue covers only the families and one-level substitutions described in [the earlier screen](EXTENDED-SEARCH.md). Continue from 566 using the same input. The [evidence file](complement-boundary-results.txt) records the checked targets and the geometric enumeration.

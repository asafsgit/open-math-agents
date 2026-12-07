"""Audit parity and record surplus on an exact A377362 prefix."""
import json
from pathlib import Path
import sys

even_count = 0
maximum = 0
previous = None
max_deficit = (-1, 0, 0, 0)
max_even_deficit = (-1, 0, 0, 0)
prefix_samples = {}
for line in Path(sys.argv[1]).open():
    index, value, first_missing = map(int, line.split())
    if index > 1:
        assert previous % 2 == 0 or value % 2 == 0, (index, previous, value)
    even_count += value % 2 == 0
    maximum = max(maximum, value)
    even_deficit = maximum // 2 - even_count
    odd_deficit = (maximum + 1) // 2 - (index - even_count)
    assert 0 <= even_deficit <= odd_deficit + 1
    assert maximum - index == even_deficit + odd_deficit
    max_deficit = max(max_deficit, (maximum - index, index, even_deficit, odd_deficit))
    max_even_deficit = max(max_even_deficit, (even_deficit, index, maximum - index, odd_deficit))
    if index in {100, 1000, 10000, 100000, 1000000}:
        prefix_samples[index] = dict(maximum=maximum, first_missing=first_missing,
                                     even_deficit=even_deficit, odd_deficit=odd_deficit)
    previous = value

print(json.dumps({
    "prefix_samples": prefix_samples,
    "largest_total_deficit": dict(zip(("total", "position", "even", "odd"), max_deficit)),
    "largest_even_deficit": dict(zip(("even", "position", "total", "odd"), max_even_deficit))
}, indent=2))

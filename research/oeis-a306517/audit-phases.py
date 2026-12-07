"""Check finite predictions against the parent and seed tables."""
import argparse
import json
from pathlib import Path

from predecessors import reverse_add, table


def grow(n):
    return 2 * n + 3 * (1 << (n.bit_length() - 1))


def four_steps(n):
    for _ in range(4):
        s = f'{n:b}'
        assert s != s[::-1], f'palindromic phase {n}'
        n = reverse_add(n)
    return n


def audit(finite_scan, seeds, parent):
    fields = {}
    retained = []
    for row in finite_scan.read_text().splitlines():
        key, value = row.split()
        if key == 'retained':
            retained.append(int(value))
        else:
            assert key not in fields
            fields[key] = int(value)
    bound = 1 << fields['max_width']
    expected = [n for _, n in table(seeds) if n < bound]
    assert retained == expected, (set(retained) - set(expected), set(expected) - set(retained))
    parent_count = 0
    for _, n in table(parent):
        for _ in range(4):
            assert four_steps(n) == grow(n), n
            n = grow(n)
        parent_count += 1
    return fields | dict(published_seed_matches=len(expected), parent_checked=parent_count,
                         rounds_per_parent=4)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('finite_scan', type=Path)
    parser.add_argument('seeds', type=Path)
    parser.add_argument('parent', type=Path)
    args = parser.parse_args()
    print(json.dumps(audit(args.finite_scan, args.seeds, args.parent), indent=2))

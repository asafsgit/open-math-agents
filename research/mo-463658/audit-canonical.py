"""Cross-check a small typed histogram and audit exact dyadic matrix weights."""
import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path

DIRECTIONS = ((1, 0), (-1, 0), (0, 1), (0, -1))
ROOT = (0, 0)


def move(point, direction):
    dx, dy = DIRECTIONS[direction]
    return point[0] + dx, point[1] + dy


def adjacent(x, y):
    return abs(x[0] - y[0]) + abs(x[1] - y[1]) == 1


def axes_normalized(steps):
    signs = {}
    return sum((d ^ signs.setdefault(d // 2, d % 2)) << (2 * i)
               for i, d in enumerate(steps))


def induced_steps(points, steps, length):
    if len(steps) == length:
        yield points, steps
    else:
        for d in range(4):
            p = move(points[-1], d)
            if p not in points and not any(adjacent(q, p) for q in points[:-1]):
                yield from induced_steps(points + (p,), steps + (d,), length)


def independent(depth, memory):
    result = Counter()
    for history, old_steps in induced_steps((ROOT,), (), memory):
        code = axes_normalized(old_steps)
        if any(((code >> (2 * i)) & 3) != d for i, d in enumerate(old_steps)):
            continue
        obstacles = set(history[1:])
        obstacles.update(move(p, d) for p in history[1:] for d in range(4))
        obstacles.discard(ROOT)
        for points, steps in induced_steps((ROOT,), (), depth):
            if obstacles.intersection(points):
                continue
            path = set(points)
            closed = set()
            for j, endpoint in enumerate(points[1:], 1):
                for d in range(4):
                    p = move(endpoint, d)
                    if p in obstacles or p in path:
                        continue
                    if any(adjacent(p, points[i]) and
                           (j - i > 2 or (j - i == 2 and d // 2 < steps[j - 1] // 2))
                           for i in range(j - 1)):
                        closed.add(p)

            contacts = defaultdict(list)
            for i, p in enumerate(points[:-1]):
                for d in range(4):
                    q = move(p, d)
                    if q not in obstacles and q not in path and q not in closed:
                        contacts[q].append(i)

            def wins(first, last):
                j = contacts[last][-1]
                gap = j - contacts[first][0]
                return gap > 3 or (gap == 3 and
                                   any(move(points[j], d) == last and d // 2 < steps[j - 1] // 2
                                       for d in range(4)))

            pairs = 0
            used = set()
            for p in contacts:
                if p in used:
                    continue
                for d in range(4):
                    q = move(p, d)
                    if q in contacts and q not in used and (wins(p, q) or wins(q, p)):
                        pairs += 1
                        used.update((p, q))
                        break
            end = axes_normalized(d ^ 1 for d in reversed(steps[-memory:]))
            result[code, depth, len(closed), pairs, end] += 1
    return result


def load(path):
    data = Counter()
    for row in path.read_text().splitlines():
        origin, n, singles, pairs, successor, count = map(int, row.split())
        key = origin, n, singles, pairs, successor
        assert count > 0 and key not in data
        data[key] = count
    return data


def matrix_bounds(data):
    rows = defaultdict(lambda: defaultdict(Fraction))
    for (origin, depth, singles, pairs, successor), count in data.items():
        rows[origin][successor] += Fraction(count * 3**pairs, 2**(depth + singles + 2*pairs))
    assert rows and set(rows) == set().union(*(row.keys() for row in rows.values()))
    weight = dict.fromkeys(rows, 10**12)
    for _ in range(60):
        step = {o: sum(value * weight[t] for t, value in row.items()) for o, row in rows.items()}
        ratios = [step[o] / weight[o] for o in rows]
        low, high = min(ratios), max(ratios)
        if high < 1 or low > 1:
            return low, high, weight
        scale = max(step.values())
        weight = {o: max(1, int(v * 10**12 / scale)) for o, v in step.items()}
    return low, high, weight


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("histogram", type=Path)
    parser.add_argument("--audit-memory", type=int)
    args = parser.parse_args()
    data = load(args.histogram)
    if args.audit_memory:
        depths = {key[1] for key in data}
        assert len(depths) == 1
        assert independent(depths.pop(), args.audit_memory) == data
        print("Independent coordinate enumeration matches every histogram bin.")
    low, high, weight = matrix_bounds(data)
    print(f"Checked {len(weight)} rows with {len(data)} nonzero histogram bins.")
    print(f"Min ratio {low} ({float(low):.9f}); max ratio {high} ({float(high):.9f}).")
    if high < 1:
        for code, value in sorted(weight.items()):
            print(code, value)

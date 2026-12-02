"""Bounded exact-cover search on a supplied set of perfect rectangle tablecodes."""

from argparse import ArgumentParser
from pathlib import Path


def read_rows(directory, bound):
    tiles = {}
    counts = {}
    for path in sorted(directory.glob("o*spsr.txt")):
        order = int(path.stem[1:-4])
        count = 0
        for line in path.read_text(encoding="latin-1").splitlines():
            if not line.strip() or not line.lstrip()[0].isdigit():
                continue
            fields = line.split("*", 1)[0].split()
            k, width, height, *sides = map(int, fields)
            if k != order or len(sides) != k or len(set(sides)) != k:
                raise ArithmeticError(f"unexpected tablecode in {path.name}: {line}")
            if sum(x * x for x in sides) != width * height:
                raise ArithmeticError(f"wrong area in {path.name}: {line}")
            count += 1
            for scale in range(1, bound // max(sides) + 1):
                scaled = tuple(x * scale for x in sides)
                mask = sum(1 << (s - 1) for s in scaled)
                tiles.setdefault(mask, (width * scale, height * scale, scaled))
        counts[order] = count
    return tiles, counts


def exact_cover(tiles, bound, budget):
    caps = [[] for _ in range(bound + 1)]
    for mask in tiles:
        caps[mask.bit_length()].append(mask)
    by_side = [[] for _ in range(bound)]
    for maximum in range(1, bound + 1):
        for mask in caps[maximum]:
            rest = mask
            while rest:
                low = rest & -rest
                by_side[low.bit_length() - 1].append(mask)
                rest ^= low
        if any(not options for options in by_side[:maximum]):
            yield maximum, "absent side", []
            continue
        seen = set()

        def search(uncovered):
            if not uncovered:
                return []
            if uncovered in seen:
                return None
            if len(seen) == budget:
                raise TimeoutError
            seen.add(uncovered)
            choices = None
            rest = uncovered
            while rest:
                low = rest & -rest
                index = low.bit_length() - 1
                options = [tile for tile in by_side[index] if tile & uncovered == tile]
                if not options:
                    return None
                if choices is None or len(options) < len(choices):
                    choices = options
                if len(choices) == 1:
                    break
                rest ^= low
            for tile in choices:
                suffix = search(uncovered ^ tile)
                if suffix is not None:
                    return [tile, *suffix]
            return None

        try:
            full = (1 << maximum) - 1
            answer = None
            # Require at least two blocks rather than a single squared rectangle.
            for tile in by_side[maximum - 1]:
                if tile == full:
                    continue
                suffix = search(full ^ tile)
                if suffix is not None:
                    answer = [tile, *suffix]
                    break
            if answer is not None:
                yield maximum, "cover", [tiles[tile] for tile in answer]
                return
            yield maximum, "exhausted", []
        except TimeoutError:
            yield maximum, "budget", []


def main():
    args = ArgumentParser(description=__doc__)
    args.add_argument("--bound", type=int, default=180)
    args.add_argument("--budget", type=int, default=4000)
    args.add_argument("--data", type=Path, default=Path("."))
    options = args.parse_args()
    tiles, counts = read_rows(options.data, options.bound)
    print("row counts:", sorted(counts.items()), "distinct scaled masks:", len(tiles), flush=True)
    counts_by_status = {}
    for n, status, result in exact_cover(tiles, options.bound, options.budget):
        counts_by_status.setdefault(status, []).append(n)
        if result:
            print("witness", n, result, flush=True)
    for status, ns in counts_by_status.items():
        print(status, len(ns), "range", (min(ns), max(ns)), flush=True)


if __name__ == "__main__":
    main()

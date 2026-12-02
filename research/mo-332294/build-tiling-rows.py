"""Build exact-cover rows from archived rectangle and square tablecodes."""

from argparse import ArgumentParser
from collections import defaultdict
from pathlib import Path


def make_catalogue(directory, bound, substitute):
    files = sorted(directory.glob("o*spsr.txt"))
    square_file = directory / "skinner-00TABLE.txt"
    if square_file.exists():
        files.append(square_file)
    tiles = {}
    for path in files:
        count = 0
        for line in path.read_text(encoding="latin-1").splitlines():
            if not line.strip() or not line.lstrip()[0].isdigit():
                continue
            k, width, height, *sides = map(int, line.split("*", 1)[0].split())
            if k < 2 or len(sides) != k or min(sides) <= 0 or len(set(sides)) != k:
                raise ArithmeticError(f"invalid row in {path.name}: {line}")
            if sum(s * s for s in sides) != width * height:
                raise ArithmeticError(f"area mismatch in {path.name}: {line}")
            for scale in range(1, bound // max(sides) + 1):
                row = tuple(s * scale for s in sides)
                tiles.setdefault(tuple(sorted(row)), (width * scale, height * scale, row))
            count += 1
        print(path.name, count, flush=True)
    if substitute:
        squares = defaultdict(list)
        for w, h, sides in tiles.values():
            if w == h:
                squares[w].append(sides)
        original = list(tiles.values())
        for width, height, outer in original:
            for position, replaced in enumerate(outer):
                for inner in squares.get(replaced, ()):
                    row = outer[:position] + inner + outer[position + 1 :]
                    if len(set(row)) == len(row):
                        tiles.setdefault(tuple(sorted(row)), (width, height, row))
        print("one-level compound rows added", len(tiles) - len(original))
    return sorted(tiles.values(), key=lambda row: max(row[2]))


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--bound", type=int, default=500)
    parser.add_argument("--substitute-squares", action="store_true")
    args = parser.parse_args()
    rows = make_catalogue(args.directory, args.bound, args.substitute_squares)
    with args.output.open("w") as stream:
        for width, height, sequence in rows:
            print(len(sequence), width, height, *sequence, file=stream)
    print("distinct scaled rows", len(rows))


if __name__ == "__main__":
    main()

"""Cross-check a replay step's numeric deposits against its complete successor table."""
from collections import defaultdict
from pathlib import Path
import argparse

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("previous_output", type=Path)
parser.add_argument("input", type=Path)
parser.add_argument("deposits", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()

def lanes(text):
    entries = [tuple(map(int, field.split(","))) for field in text.split(";") if field]
    assert len(entries) == len({index for index, *_ in entries})
    return [(i, side, corner) for i, side, corner in sorted(entries) if side or corner]

def table(path):
    header, *body = path.read_text().splitlines()
    label, side, corner = header.split("\t")
    assert label == "finished"
    rows = []
    for line in body:
        key, ways, values = line.split("\t")
        rows.append((int(key), int(ways), lanes(values)))
    assert all(a[0] < b[0] for a, b in zip(rows, rows[1:]))
    return [int(side), int(corner)], rows

before, inputs = table(args.input)
finished, outputs = table(args.output)
assert table(args.previous_output) == (before, inputs)
checks = defaultdict(int)
scores = defaultdict(lambda: defaultdict(lambda: [0, 0]))
count = 0
for deposit in args.deposits.read_text().splitlines():
    tag, *fields = deposit.split("\t")
    count += 1
    if tag == "finished":
        side, corner = map(int, fields)
        before[0] += side
        before[1] += corner
    else:
        assert tag == "live"
        key, ways, side, corner, value = fields
        key = int(key)
        checks[key] += int(ways)
        for lane, x, y in lanes(value):
            scores[key][lane][0] += x
            scores[key][lane][1] += y

actual = [(key, checks[key], [(lane, x, y) for lane, (x, y) in sorted(scores[key].items()) if x or y])
          for key in sorted(checks)]
assert outputs == actual and finished == before
assert count == 2 * len(inputs)
print(f"{len(inputs):,} exact input rows match the previous saved output.")
print(f"{count:,} deposits reproduce all {len(outputs):,} output rows and retired scores {finished}.")

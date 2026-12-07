"""Cross-check cell-17 literal packets, their bins, and the output row tables."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import sys

topic = Path(sys.argv[1])
row = re.compile(r"\.live (\d+) (\d+) ⟨(\d+), (\d+)⟩ \[([^\]]*)\]")
lane = re.compile(r"\((\d+), ⟨(\d+), (\d+)⟩\)")
table_row = re.compile(r"\((\d+), rowTally (\d+) \[([^\]]*)\]\)")

def get_scores(raw):
    scores = tuple(tuple(map(int, m)) for m in lane.findall(raw))
    assert len({i for i, _, _ in scores}) == len(scores)
    assert all(0 <= i < 17 for i, _, _ in scores)
    assert ", ".join(f"({i}, ⟨{a}, {b}⟩)" for i, a, b in scores) == raw
    return scores

def parse(raw):
    records = [(int(k), int(w), int(s), int(c), get_scores(scores))
               for k, w, s, c, scores in row.findall(raw)]
    assert len(records) == raw.count(".live")
    assert ".finished" not in raw
    return records

stream = []
for line in (topic / "stage17-deposits.tsv").read_text().splitlines():
    action, k, w, s, c, scores = line.split("\t")
    assert action == "live"
    stream.append((int(k), int(w), int(s), int(c),
                   tuple(tuple(map(int, m.split(","))) for m in scores.split(";") if m)))
assert len(stream) == 25600
keys = sorted({record[0] for record in stream})
assert len(keys) == 15104
cuts = keys[128::128]
actual = defaultdict(list)
for packet in range(100):
    tag = f"{packet:02}"
    text = (topic / "replay" / f"FrontierStage17Packet{tag}.lean").read_text()
    literal = text.split(f"def stage17Deposits{tag} ", 1)[1].split(f"def stage17Packet{tag} ", 1)[0]
    part = stream[256 * packet:256 * (packet + 1)]
    assert parse(literal) == part, packet
    groups = defaultdict(list)
    for entry in part:
        groups[bisect_right(cuts, entry[0]) + 1].append(entry)
    bin_literal = text.split(f"def stage17Bins{tag} ", 1)[1].split(f"def stage17Routed{tag} ", 1)[0]
    matched = dict((int(i), parse(content))
                   for i, content in re.findall(r"^  \((\d+), \[(.*)\]\)(?:,|\])?$", bin_literal, re.M))
    assert matched == groups, packet
    for i, records in matched.items():
        actual[i].extend(records)

assert sorted(actual) == list(range(1, 119))
for band in range(118):
    tag = f"{band:02}"
    text = (topic / "replay" / f"FrontierStage17Band{tag}.lean").read_text()
    expected_keys = keys[band * 128:(band + 1) * 128]
    table = text.split(f"def stage17Rows{tag} ", 1)[1].split(f"theorem stage17Band_filter{tag}", 1)[0]
    values = {int(k): (int(w), {i: (s, c) for i, s, c in get_scores(scores)})
              for k, w, scores in table_row.findall(table)}
    assert list(values) == expected_keys, band
    ways = defaultdict(int)
    lanes = defaultdict(lambda: defaultdict(lambda: [0, 0]))
    for key, weight, side, corner, scores in actual[band + 1]:
        assert side == corner == 0
        ways[key] += weight
        for i, s, c in scores:
            lanes[key][i][0] += s
            lanes[key][i][1] += c
    assert set(ways) == set(values), band
    for k, (weight, expected_scores) in values.items():
        assert ways[k] == weight, (band, k)
        assert {i: tuple(score) for i, score in lanes[k].items() if any(score)} == expected_scores, (band, k)

print("Verified 100 literal packets, 25,600 ordered deposits, 118 bins and 15,104 output rows.")

"""Cross-check the finite prefix and record its reach and record surplus."""
import argparse
import json
from math import gcd, log
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("prefix", type=Path)
parser.add_argument("reference", type=Path)
parser.add_argument("--direct-length", type=int, default=3000)
args = parser.parse_args()

published = [tuple(map(int, line.split())) for line in args.reference.read_text().splitlines()
             if line.strip() and not line.startswith("#")]
used = set()
missing = 1
maximum = 0
max_surplus = (0, 1)
summary = {}
with args.prefix.open() as stream:
    for index, line in enumerate(stream, start=1):
        reported_index, value, reported_missing = map(int, line.split())
        assert reported_index == index and value > 0 and value not in used
        if index <= len(published):
            assert published[index - 1] == (index, value)
        if 1 < index <= args.direct_length:
            direct = missing
            while direct in used or any(gcd(previous * direct + 1, earlier) != 1 for earlier in used):
                direct += 1
            assert value == direct, (index, value, direct)
        if index == 1:
            assert value == 1
        used.add(value)
        previous = value
        while missing in used:
            missing += 1
        assert missing == reported_missing
        maximum = max(maximum, value)
        if maximum - index > max_surplus[0]:
            max_surplus = (maximum - index, index)
        if index in (100, 1000, 10000, 100000, 1000000):
            summary[index] = {"maximum": maximum, "first_missing": missing,
                              "record_surplus": maximum - index,
                              "scaled_surplus": (maximum - index) * log(maximum) / maximum}

assert index >= len(published) and index >= args.direct_length
print(json.dumps({"terms": index, "all_positive_values_through": missing - 1,
                  "last_term": previous, "highest_term": maximum,
                  "published_terms_matched": len(published), "direct_gcd_checked": args.direct_length,
                  "largest_prefix_surplus": max_surplus[0], "largest_surplus_index": max_surplus[1],
                  "milestones": summary}, indent=2))

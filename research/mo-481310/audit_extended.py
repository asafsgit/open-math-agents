"""Check a generated greedy prefix and factor every candidate at sampled steps."""
import argparse
import hashlib
import json
import math

from sympy import factorint, isprime


def coprime_to_prefix(product, seen, maximum):
    factors = factorint(product)
    assert math.prod(int(p) ** e for p, e in factors.items()) == product
    assert all(isprime(p) for p in factors)
    return all(not any(seen[multiple] for multiple in range(int(p), maximum + 1, int(p))) for p in factors)


def audit(data, baseline, expected):
    seen = bytearray(2 * expected + 66)
    milestones = {100_000, 1_000_000, 2_000_000, 3_000_000, 4_000_000, expected}
    maximum = even_count = previous = 0
    first_missing = 1
    worst_gap = worst_even = (-1, 0)
    samples = {}
    independent_steps = independent_tests = matched = 0
    digest = hashlib.sha256()
    with open(data, "rb") as rows, open(baseline, "rb") as reference:
        for n, row in enumerate(rows, start=1):
            digest.update(row)
            index, term, reported_missing = map(int, row.split())
            assert index == n and 0 < term < len(seen) and not seen[term]
            old_row = reference.readline()
            if old_row:
                assert row == old_row, n
                matched += 1
            if n > 1:
                assert previous % 2 == 0 or term % 2 == 0
            if n > 1 and n % 49_999 == 0:
                for candidate in range(first_missing, term + 1):
                    if not seen[candidate]:
                        accepted = coprime_to_prefix(previous * candidate + 1, seen, maximum)
                        assert accepted == (candidate == term), (n, candidate)
                        independent_tests += 1
                independent_steps += 1
            seen[term] = 1
            while seen[first_missing]:
                first_missing += 1
            assert first_missing == reported_missing, n
            previous = term
            maximum = max(maximum, term)
            even_count += term % 2 == 0
            surplus = maximum - index
            even_holes = maximum // 2 - even_count
            assert 0 <= even_holes <= surplus - even_holes + 1
            worst_gap = max(worst_gap, (surplus, n))
            worst_even = max(worst_even, (even_holes, n))
            if n in milestones:
                samples[n] = dict(maximum=maximum, first_missing=first_missing,
                                  surplus=surplus, even_holes=even_holes,
                                  scaled_even_holes=even_holes * math.log(maximum) / maximum)
        assert not reference.readline()
    assert n == expected
    return dict(terms=n, all_positive_values_through=first_missing - 1,
                last_term=term, highest_term=maximum,
                first_million_matched=matched, independently_factored_steps=independent_steps,
                independently_factored_candidates=independent_tests,
                largest_surplus=dict(gap=worst_gap[0], position=worst_gap[1]),
                largest_even_deficit=dict(gap=worst_even[0], position=worst_even[1]),
                milestones=samples, tsv_sha256=digest.hexdigest())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("prefix")
    parser.add_argument("baseline")
    parser.add_argument("count", type=int)
    options = parser.parse_args()
    print(json.dumps(audit(options.prefix, options.baseline, options.count), indent=2))

"""Independently factor all reported exceptions and sample other transitions."""
import hashlib
import json
import sys

from sympy import factorint, isprime


def audit(prefix, classification):
    exceptions = {}
    summaries = {}
    with open(classification) as records:
        for row in records:
            key, *numbers = row.split()
            args = tuple(map(int, numbers))
            if key == 'composite':
                step, a, b, cutoff, p, q = args
                assert step not in exceptions and min(p, q) >= cutoff
                assert a * b + 1 == p * q and isprime(p) and isprime(q)
                expected = {p: 2} if p == q else {p: 1, q: 1}
                assert factorint(a * b + 1) == expected
                exceptions[step] = (a, b, cutoff)
            else:
                assert key not in summaries and len(args) == 1
                summaries[key] = args[0]
    assert len(exceptions) == summaries['accepted_composites']
    digest = hashlib.sha256()
    previous = cutoff = samples = found = 0
    with open(prefix, 'rb') as rows:
        for length, row in enumerate(rows, 1):
            digest.update(row)
            index, value, missing = map(int, row.split())
            assert length == index
            if index in exceptions:
                assert exceptions[index] == (previous, value, cutoff)
                found += 1
            elif index % 2003 == 0:
                assert isprime(previous * value + 1)
                samples += 1
            previous, cutoff = value, missing
    assert found == len(exceptions) and length - 1 == summaries['transitions']
    return summaries | {'last_composite_index': max(exceptions), 'verified_exceptions': found,
                        'independent_prime_samples': samples, 'prefix_sha256': digest.hexdigest()}


if __name__ == '__main__':
    print(json.dumps(audit(*sys.argv[1:]), indent=2))

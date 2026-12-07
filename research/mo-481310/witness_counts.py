"""Count the hypothetical prime-witness sets and their overlaps exactly."""
from math import gcd, isqrt, log
import json

MULTIPLIERS = (2, 3, 5, 7)
BOUNDS = (10_000, 100_000, 1_000_000)

def prime_sieve(limit):
    primes = bytearray([1]) * (limit + 1)
    primes[:2] = b"\0\0"
    for p in range(2, isqrt(limit) + 1):
        if primes[p]:
            primes[p * p : limit + 1 : p] = bytes((limit - p * p) // p + 1)
    return primes

def audit(bound, primes):
    groups = {
        m: {b for b in range((bound - 1) // m + 1, bound + 1) if primes[m * b + 1]}
        for m in MULTIPLIERS
    }
    for m, group in groups.items():
        direct_prime_count = sum(primes[p] for p in range(bound + (1 - bound) % m, m * bound + 2, m)
                                 if p > bound)
        assert direct_prime_count == len(group)
    union = set().union(*groups.values())
    pair_overlaps = {f"{m},{k}":len(groups[m] & groups[k]) for m in MULTIPLIERS
                     for k in MULTIPLIERS if m < k}
    sum_sizes = sum(map(len, groups.values()))
    assert sum_sizes - sum(pair_overlaps.values()) <= len(union) <= sum_sizes
    return {"bound": bound, "group_counts": {m: len(g) for m, g in groups.items()},
            "union": len(union), "multiplicity_excess": sum_sizes - len(union),
            "pair_overlaps": pair_overlaps, "scaled_union": len(union) * log(bound) / bound}

if __name__ == "__main__":
    primes = prime_sieve(max(MULTIPLIERS) * max(BOUNDS) + 1)
    print(json.dumps({"multipliers": MULTIPLIERS,
                      "limiting_scaled_union": sum((m - 1) / sum(gcd(k, m) == 1 for k in range(1, m+1))
                                                  for m in MULTIPLIERS),
                      "results": [audit(bound, primes) for bound in BOUNDS]}, indent=2))

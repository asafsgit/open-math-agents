"""Certify selected separated Pascal minor signs on the whole interval [1, 2].

The verifier uses FLINT real balls for rigorous exponential and log enclosures.
"""
from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations
from math import comb, factorial, prod

from flint import arb, ctx


def determinant_terms(rows, cols):
    """Return the signed multiplicity of each positive permutation product."""
    order = len(rows)
    matrix = [[comb(i, j) for j in cols] for i in rows]
    weights = Counter()
    for perm in permutations(range(order)):
        inversions = sum(perm[j] > perm[k] for j in range(order) for k in range(j + 1, order))
        value = prod(matrix[i][j] for i, j in enumerate(perm))
        weights[value] += -1 if inversions % 2 else 1
    return sorted((value, count) for value, count in weights.items() if count)


def as_ball(frac):
    return arb(frac.numerator) / frac.denominator


def certify(weights, taylor_order=20, max_depth=14):
    largest = weights[-1][0]
    entries = [(arb(value) / largest, weight) for value, weight in weights]
    terms = [(ratio, ratio.log(), weight) for ratio, weight in entries]
    remainder = sum(abs(weight) * ratio * abs(log_ratio) ** (taylor_order + 1)
                    for ratio, log_ratio, weight in terms) / factorial(taylor_order + 1)

    pending = [(Fraction(1), Fraction(2), 0)]
    leaves = 0
    deepest = 0
    while pending:
        left, right, depth = pending.pop()
        center = (left + right) / 2
        radius = as_ball((right - left) / 2)
        center_ball = as_ball(center)
        coefficients = [arb(0) for _ in range(taylor_order + 1)]
        for _, log_ratio, weight in terms:
            term = weight * (center_ball * log_ratio).exp()
            coefficients[0] += term
            for j in range(1, taylor_order + 1):
                term *= log_ratio * radius / j
                coefficients[j] += term

        lower = (coefficients[0] - sum(abs(x) for x in coefficients[1:])
                 - remainder * radius ** (taylor_order + 1))
        if lower > 0:
            leaves += 1
            deepest = max(deepest, depth)
            continue
        if depth == max_depth:
            raise ArithmeticError(f"could not certify interval [{left}, {right}]")
        pending.extend([(left, center, depth + 1), (center, right, depth + 1)])
    return leaves, deepest


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, default=7)
    parser.add_argument("--index-bound", type=int, help="exhaust all separated lists using indices up to this bound")
    args = parser.parse_args()
    if not 4 <= args.max_order <= 9:
        parser.error("require 4 <= max-order <= 9")
    if args.index_bound is not None and not 7 <= args.index_bound <= 11:
        parser.error("require 7 <= index-bound <= 11")

    ctx.prec = 256
    for order in range(4, args.max_order + 1):
        if args.index_bound is None:
            choices = (tuple(range(order)) + tuple(range(offset, offset + order))
                       for offset in range(order, order + 4))
        else:
            choices = combinations(range(args.index_bound + 1), 2 * order)
        for indices in choices:
            cols, rows = indices[:order], indices[order:]
            weights = determinant_terms(rows, cols)
            leaves, deepest = certify(weights)
            print(order, cols, rows, len(weights), leaves, deepest, flush=True)


if __name__ == "__main__":
    main()

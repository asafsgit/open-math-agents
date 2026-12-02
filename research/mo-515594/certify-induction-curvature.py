"""Certify ordinary concavity of the discrete Pascal induction factor on [1, 2]."""

from argparse import ArgumentParser
from math import factorial

from flint import arb, arb_series, ctx


def determinant_series(order, shift, entries):
    low, high = min(entries), max(entries)
    previous, current = dict.fromkeys(entries, arb_series([1])), entries
    for size in range(2, order + 1):
        row = {}
        for center in range(low + size - 1, high - size + 2):
            denominator = previous[center]
            if denominator[0].contains(0):
                raise ArithmeticError("undecidable condensation denominator")
            row[center] = (current[center] ** 2 - current[center - 1] * current[center + 1]) / denominator
        previous, current = current, row
    return [current[shift + j] for j in range(-2, 3)]


def certify(order, shift, cells, terms):
    scale = arb(shift + order + 1)
    logs = {
        i: (arb(shift) ** (i - shift) * factorial(shift) / factorial(i)).log()
        for i in range(shift - order - 1, shift + order + 2)
    }
    prefactors = [(arb(shift + order + j) / scale).log() for j in (-1, 0, 1)]
    width = arb(1) / cells
    bound = 8 * factorial(order) ** 6
    for cell in range(cells):
        radius = width / 2 if cell else width
        center = 1 + (2 * cell + 1) * radius if cell else arb(1)
        entries = {i: arb_series([center * ell, radius * ell]).exp() for i, ell in logs.items()}
        d = determinant_series(order, shift, entries)
        square = [d[j] ** 2 for j in range(1, 4)]
        difference = [square[j] - d[j] * d[j + 2] for j in range(3)]
        power = [arb_series([center * ell, radius * ell]).exp() for ell in prefactors]
        series = (
            2 * power[1] * difference[1] * square[0] * square[2]
            - power[0] * difference[0] * square[1] * square[2]
            - power[2] * difference[2] * square[0] * square[1]
        )
        if series.prec != terms:
            raise ArithmeticError("unexpected Taylor truncation")
        # At r=1 the factor is constant in the shift, so the true series
        # constant for cell zero is exactly zero. Divide by z on this cell.
        start = 0 if cell else 1
        if not cell and not series[0].contains(0):
            raise ArithmeticError("r=1 constant failed the exact check")
        remainder = bound * radius ** terms / (1 - radius)
        lower = series[start] - sum(abs(c) for c in series.coeffs()[start + 1:]) - remainder
        if not lower > 0:
            raise ArithmeticError(f"order {order}, shift {shift}, cell {cell} undecided")
    print(order, shift, cells, "positive for 1 < r <= 2, equality at r=1", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, default=6)
    parser.add_argument("--min-order", type=int, default=2)
    parser.add_argument("--cells", type=int, default=128)
    parser.add_argument("--shifts", type=int, default=4)
    parser.add_argument("--terms", type=int, default=72)
    parser.add_argument("--bits", type=int, default=1024)
    args = parser.parse_args()
    if not (2 <= args.min_order <= args.max_order and args.shifts > 0 and args.cells > 1
            and args.terms >= 3 and args.bits >= 128):
        parser.error("require a valid order range, positive shifts, and sufficient series precision")
    ctx.prec = args.bits
    ctx.cap = args.terms
    for order in range(args.min_order, args.max_order + 1):
        for shift in range(order + 2, order + 2 + args.shifts):
            certify(order, shift, args.cells, ctx.cap)


if __name__ == "__main__":
    main()

"""Certify a consecutive Pascal minor for every real exponent in [1, 2]."""

from argparse import ArgumentParser
from math import factorial

from flint import arb, arb_series, ctx


def normalized_logs(order, shift):
    """Return logs of positive geometric rescalings of the Toeplitz entries."""
    central = factorial(shift)
    return {
        index: (arb(shift) ** (index - shift) * central / factorial(index)).log()
        for index in range(shift - order + 1, shift + order)
    }


def determinant_series(order, shift, logs, center, radius):
    # Taylor series in z, with physical exponent equal to center + radius*z.
    previous = {index: arb_series([1]) for index in logs}
    current = {
        index: arb_series([center * value, radius * value]).exp()
        for index, value in logs.items()
    }
    for size in range(2, order + 1):
        new = {}
        for index in range(shift - order + size, shift + order - size + 1):
            denominator = previous[index]
            if denominator[0].contains(0):
                raise ArithmeticError("could not invert the constant term in condensation")
            new[index] = (current[index] ** 2 - current[index - 1] * current[index + 1]) / denominator
        previous, current = current, new
    return current[shift]


def certify(order, shift, subdivisions, terms):
    logs = normalized_logs(order, shift)
    radius = arb(1) / (2 * subdivisions)
    # For physical exponent w on |w-center|=1, every normalized entry has
    # modulus <= 1, because its base is <= 1 and Re(w) >= 0.
    remainder = factorial(order) * radius ** terms / (1 - radius)
    undecided = []
    minimum = None
    for cell in range(subdivisions):
        center = arb(1) + (2 * cell + 1) * radius
        series = determinant_series(order, shift, logs, center, radius)
        if series.prec != terms:
            raise ArithmeticError("Taylor truncation returned an unexpected precision")
        lower = series[0] - sum(abs(coefficient) for coefficient in series.coeffs()[1:]) - remainder
        if not lower > 0:
            undecided.append(cell)
        if minimum is None or lower.lower() < minimum:
            minimum = lower.lower()
    return undecided, minimum


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--order", type=int, default=14)
    parser.add_argument("--shift", type=int)
    parser.add_argument("--subdivisions", type=int, default=128)
    parser.add_argument("--terms", type=int, default=48)
    parser.add_argument("--bits", type=int, default=512)
    args = parser.parse_args()
    shift = args.order if args.shift is None else args.shift
    if not (shift >= args.order >= 2 and args.subdivisions > 0 and args.terms >= 2 and args.bits >= 64):
        parser.error("require shift >= order >= 2, positive subdivisions, >=2 Taylor terms and >=64 bits")
    ctx.prec = args.bits
    ctx.cap = args.terms
    undecided, minimum = certify(args.order, shift, args.subdivisions, args.terms)
    print(f"order {args.order}, shift {shift}, covered {args.subdivisions - len(undecided)}/{args.subdivisions}")
    print("smallest certified lower bound:", minimum.str(10))
    if undecided:
        print("undecided cells:", undecided)
        raise SystemExit(1)


if __name__ == "__main__":
    main()

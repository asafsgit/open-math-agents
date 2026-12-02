"""Certify individual separated Pascal minors using real-ball condensation."""

from argparse import ArgumentParser
from fractions import Fraction

from flint import arb, ctx


def signs_at_exponent(max_order, exponent, margins):
    """Return signs for D_k(k+d), where r=exponent and d ranges over margins."""
    r = arb(exponent.numerator) / exponent.denominator
    # Diagonal scaling reduces the Pascal minor to a Toeplitz determinant.
    # Use the consecutive quotient a_j/a_{j-1}=j**(-r).
    max_shift = max_order + margins - 1
    last = max_shift + max_order - 1
    ratios = [None] + [arb(j) ** (-r) for j in range(1, last + 1)]

    # The result is invariant under positive geometric scaling a_j -> C*z**j.
    # Apply it once globally and use Dodgson's identity for solid minors.
    scale = arb(max_order) ** r
    previous = {s: arb(1) for s in range(last + 1)}
    current = {0: arb(1)}
    for s in range(1, last + 1):
        current[s] = current[s - 1] * ratios[s] * scale

    checks = {}
    for k in range(2, max_order + 1):
        new = {}
        for s in range(k, last - k + 2):
            denominator = previous.get(s)
            # Division is only valid for a ball excluding zero.
            if (denominator is not None and not denominator.contains(0)
                    and s in current and s - 1 in current and s + 1 in current):
                new[s] = (current[s] ** 2 - current[s - 1] * current[s + 1]) / denominator
        for d in range(margins):
            value = new.get(k + d)
            checks[k, d] = (1 if value > 0 else -1 if value < 0 else 0) if value is not None else 0
        previous, current = current, new
        if not any(not v.contains(0) for v in current.values()):
            break
    return checks


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, default=120)
    parser.add_argument("--bits", type=int, default=2048)
    parser.add_argument("--margins", type=int, default=4)
    parser.add_argument("exponents", nargs="*", default=[
        "1.001", "1.01", "1.02", "1.05", "1.1", "1.2", "1.3", "1.4",
        "1.5", "1.6", "1.7", "1.8", "1.9", "1.95", "1.99", "1.999",
    ])
    args = parser.parse_args()
    ctx.prec = args.bits
    for source in args.exponents:
        signs = signs_at_exponent(args.max_order, Fraction(source), args.margins)
        expected = [(k, d) for k in range(2, args.max_order + 1) for d in range(args.margins)]
        bad = [key for key in expected if signs.get(key) == -1]
        unknown = [key for key in expected if not signs.get(key)]
        print(source, "positive", len(expected) - len(bad) - len(unknown),
              "negative", bad[:6], "undecided", len(unknown), unknown[:1], flush=True)


if __name__ == "__main__":
    main()

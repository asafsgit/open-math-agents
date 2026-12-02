"""Test sufficient inequalities for induction on the order of solid Pascal minors."""

from fractions import Fraction

from flint import arb, ctx


def scan(exponent, max_order, margins):
    rational = Fraction(exponent)
    r = arb(rational.numerator) / rational.denominator
    last = 2 * max_order + margins + 3
    entries = [arb(1)]
    for n in range(1, last + 1):
        entries.append(entries[-1] * (arb(max_order) / n) ** r)

    previous = {s: arb(1) for s in range(last + 1)}
    current = dict(enumerate(entries))
    previous_ratio = {}
    failures = {"B concavity": [], "ratio monotonicity": [], "E concavity": [], "E ordinary concavity": []}
    verified = dict.fromkeys(failures, 0)
    undecided = dict.fromkeys(failures, 0)

    def record(test, value, order, center):
        if value > 0:
            verified[test] += 1
        elif value < 0:
            failures[test].append((order, center))
        else:
            undecided[test] += 1

    for order in range(1, max_order + 1):
        centers = range(order, last - order + 1)
        factor = {}
        ratio = {}
        for s in centers:
            product = current[s - 1] * current[s + 1] / current[s] ** 2
            ratio[s] = (arb(s + order) / s) ** r * product
            factor[s] = arb(s + order) ** r * (1 - product)

        for s in range(order + 1, order + margins + 1):
            if order >= 2:
                record("B concavity", 1 - ratio[s], order, s)
            if order >= 3:
                record("ratio monotonicity", previous_ratio[s] - ratio[s], order, s)
            record("E concavity", factor[s] ** 2 - factor[s - 1] * factor[s + 1], order, s)
            record("E ordinary concavity", 2 * factor[s] - factor[s - 1] - factor[s + 1], order, s)

        if order < max_order:
            if any(previous[s].contains(0) for s in centers):
                raise ArithmeticError("condensation denominator contains zero")
            next_row = {
                s: (current[s] ** 2 - current[s - 1] * current[s + 1]) / previous[s]
                for s in centers
            }
            previous, current = current, next_row
        previous_ratio = ratio

    print(exponent, "certified", verified, "negative",
          {key: (len(values), values[:4]) for key, values in failures.items()},
          "undecided", undecided, flush=True)


def main():
    ctx.prec = 2048
    for exponent in ("1.000001", "1.001", "1.01", "1.05", "1.2", "1.5", "1.9", "1.99"):
        scan(exponent, max_order=120, margins=8)


if __name__ == "__main__":
    main()

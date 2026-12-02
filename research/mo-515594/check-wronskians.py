"""Exact Wronskian coefficients for Pascal minors with consecutive columns."""

from argparse import ArgumentParser

from flint import fmpz_mpoly_ctx

RING = fmpz_mpoly_ctx.get(("x", "a"))
X, A = RING.gens()


def cleared_wronskian(order):
    """Return the numerator after t=x+order and r=a+1."""
    columns = []
    falling_product = RING.constant(1)
    for column in range(1, order):
        falling_product *= X + order + 1 - column
        derivative = falling_product.derivative(0)
        numerator = RING.constant(1)
        entries = []
        for depth in range(order - 1):
            numerator = (falling_product * numerator.derivative(0)
                         + (A + 1 - depth) * derivative * numerator)
            entries.append(numerator * falling_product ** (order - 2 - depth))
        columns.append(entries)

    # Transposing a determinant preserves it. Use fraction-free elimination.
    previous = RING.constant(1)
    for i in range(order - 2):
        pivot = columns[i][i]
        if not pivot:
            raise ArithmeticError("unexpected zero pivot")
        for j in range(i + 1, order - 1):
            for k in range(i + 1, order - 1):
                product = pivot * columns[j][k] - columns[j][i] * columns[i][k]
                quotient, remainder = divmod(product, previous)
                if remainder:
                    raise ArithmeticError("inexact polynomial division")
                columns[j][k] = quotient
        previous = pivot
    return columns[-1][-1]


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, default=10)
    args = parser.parse_args()
    for order in range(2, args.max_order + 1):
        numerator = cleared_wronskian(order)
        coefficients = numerator.coeffs()
        constant = numerator[(0, 0)]
        if min(coefficients) <= 0 or constant <= 0:
            raise ArithmeticError(f"positivity test failed at order {order}")
        print(order, numerator.degrees(), len(coefficients),
              min(coefficients), flush=True)


if __name__ == "__main__":
    main()

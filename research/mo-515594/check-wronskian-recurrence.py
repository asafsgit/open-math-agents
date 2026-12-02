"""Compute the reduced Pascal Wronskians by the consecutive-window identity."""

from argparse import ArgumentParser
from math import prod

from flint import fmpz_mpoly_ctx

RING = fmpz_mpoly_ctx.get(("x", "a"))
X, A = RING.gens()


def grow(previous, current, order):
    # The stored order-k polynomial is expressed at t=k+x, r=1+a.
    # In the recurrence for order k+1, the unshifted t argument is k+1+x.
    current_at_t = current.compose(X + 1, A)
    previous_at_t_minus_one = previous.compose(X + 1, A)
    factors = [X + order + 1 - s for s in range(order)]
    product = prod(factors, start=RING.constant(1))
    weighted_sum = sum(
        (A + order - 2 * s) * prod(factors[:s] + factors[s + 1 :], start=RING.constant(1))
        for s in range(order)
    )
    numerator = (product * (current_at_t * current.derivative(0)
                            - current_at_t.derivative(0) * current)
                 + weighted_sum * current_at_t * current)
    polynomial, remainder = divmod(numerator, previous_at_t_minus_one)
    if remainder:
        raise ArithmeticError(f"inexact division at order {order + 1}")
    return polynomial


def verify_order_fourteen(polynomial):
    """Check the continuous sign obstruction and the shifted positive region."""
    degree = polynomial.degrees()[1]
    # Evaluate at x=0, a=1/100 after clearing a positive denominator.
    scaled_value = sum(int(polynomial[0, j]) * 100 ** (degree - j)
                       for j in range(degree + 1))
    negative_count = sum(c < 0 for c in polynomial.coeffs())
    shifted = polynomial.compose(X + 1, A)
    if scaled_value >= 0 or not negative_count:
        raise ArithmeticError("expected the negative Wronskian at t=14, r=101/100")
    if min(shifted.coeffs()) <= 0 or shifted[0, 0] <= 0:
        raise ArithmeticError("order-fourteen shift failed")
    print(14, polynomial.degrees(), len(polynomial.coeffs()),
          "negative coefficients", negative_count,
          "value sign at t=14, r=101/100", -1,
          "all coefficients positive at t=15+x", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, choices=range(2, 15), default=14)
    args = parser.parse_args()
    previous = RING.constant(1)
    current = 1 + A
    for order in range(2, args.max_order + 1):
        if order == 14:
            verify_order_fourteen(current)
        else:
            smallest = min(current.coeffs())
            if smallest <= 0 or current[0, 0] <= 0:
                raise ArithmeticError(f"coefficient positivity failed at order {order}")
            print(order, current.degrees(), len(current.coeffs()), smallest, flush=True)
        if order < args.max_order:
            previous, current = current, grow(previous, current, order)


if __name__ == "__main__":
    main()

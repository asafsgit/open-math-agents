"""Cross-check Pascal asymptotic coefficients using integer-exponent polynomials."""

from fractions import Fraction

import sympy as sp


def check_power(exponent, maximal_order):
    x = sp.Symbol("x")
    previous = current = sp.Poly(1, x)
    for k in range(1, maximal_order + 1):
        degree = (exponent - 1) * k * (k - 1) // 2
        assert current.degree() == degree
        coefficient = current.nth(degree - 1) if degree else 0
        observed = Fraction(int(coefficient), int(current.LC()))
        expected = Fraction((exponent - 1) * k * (k - 1), 12) * (
            k + 1 + Fraction(k - 2, exponent)
        )
        if observed != expected:
            raise ArithmeticError(f"first coefficient at r={exponent}, order {k}")
        if k < maximal_order:
            expr = current.as_expr()
            numerator = sp.Poly(
                (x + k) ** exponent * expr ** 2
                - x ** exponent * expr.subs(x, x - 1) * expr.subs(x, x + 1), x
            )
            previous, current = current, numerator.exquo(previous)
    print(f"power {exponent}, exact coefficient agreement through order {maximal_order}")


if __name__ == "__main__":
    for power in (1, 2, 3):
        check_power(power, 7)

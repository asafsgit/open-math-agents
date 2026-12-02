"""Compute and certify reduced Pascal Wronskians using exact FLINT polynomials."""

from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction
from math import prod
from pathlib import Path

from flint import fmpz_mpoly_ctx, fmpz_poly

RING = fmpz_mpoly_ctx.get(("x", "a"))
X, A = RING.gens()


def shift_x(polynomial, shift):
    columns = defaultdict(dict)
    for (x_degree, a_degree), coefficient in polynomial.to_dict().items():
        columns[a_degree][x_degree] = coefficient
    translated = {}
    linear = fmpz_poly([shift, 1])
    for a_degree, coefficients in columns.items():
        source = fmpz_poly([coefficients.get(j, 0) for j in range(max(coefficients) + 1)])
        for j, coefficient in enumerate(source(linear).coeffs()):
            if coefficient:
                translated[j, a_degree] = coefficient
    return RING.from_dict(translated)


def exact_quotient(numerator, denominator):
    stride = numerator.degrees()[0] + 1

    def pack(polynomial):
        degree_x, degree_a = polynomial.degrees()
        coefficients = [0] * (stride * degree_a + degree_x + 1)
        for (i, j), coefficient in polynomial.to_dict().items():
            coefficients[stride * j + i] = coefficient
        return fmpz_poly(coefficients)

    quotient, remainder = divmod(pack(numerator), pack(denominator))
    if remainder:
        raise ArithmeticError("univariate division returned a remainder")
    result = RING.from_dict({
        (i % stride, i // stride): coefficient
        for i, coefficient in enumerate(quotient.coeffs()) if coefficient
    })
    if result * denominator != numerator:
        raise ArithmeticError("bivariate reconstruction failed")
    return result


def recurrence_parts(previous, current, order, shift=0):
    next_x = shift_x(current, shift + 1)
    previous_at_t_minus_one = shift_x(previous, shift + 1)
    if shift:
        current = shift_x(current, shift)
    factors = [X + order + 1 + shift - j for j in range(order)]
    product = prod(factors)
    weighted_sum = sum(
        (A + order - 2 * j) * prod(factors[:j] + factors[j + 1 :])
        for j in range(order)
    )
    derivative_difference = next_x * current.derivative(0) - next_x.derivative(0) * current
    numerator = product * derivative_difference + weighted_sum * next_x * current
    return numerator, previous_at_t_minus_one


def grow(previous, current, order):
    return exact_quotient(*recurrence_parts(previous, current, order))


def check_last_numerator(previous, current, order, first_shift):
    for shift in range(first_shift, first_shift + 3):
        numerator, denominator = recurrence_parts(previous, current, order - 1, shift)
        if denominator[0, 0] <= 0 or min(denominator.coeffs()) <= 0:
            raise ArithmeticError("denominator positivity could not be certified")
        coefficients = numerator.coeffs()
        negative = sum(c < 0 for c in coefficients)
        print(order, "numerator", numerator.degrees(), "nonzero", len(coefficients),
              "row threshold", order + shift, "negative coefficients", negative, flush=True)
        if not negative and numerator[0, 0] > 0:
            print("minimum numerator coefficient", min(coefficients), flush=True)
            return
    raise ArithmeticError("no positive numerator threshold found")


def read_checkpoint(path):
    with path.open() as source:
        terms = {(i, j): c for i, j, c in (map(int, line.split()) for line in source)}
    return RING.from_dict(terms)


def record(order, polynomial):
    for shift in range(10):
        translated = shift_x(polynomial, shift) if shift else polynomial
        coefficients = translated.coeffs()
        negatives = sum(c < 0 for c in coefficients)
        if not negatives and translated[0, 0] > 0:
            print(order, "bidegree", translated.degrees(), "nonzero", len(coefficients),
                  "row threshold", order + shift, "min", min(coefficients), flush=True)
            return
        print(order, "row threshold", order + shift, "negative coefficients", negatives, flush=True)
    raise ArithmeticError(f"no positive threshold found from order {order} through {order + 9}")


def check_boundary_roots(order, polynomial):
    brackets = {
        18: ((0, ("1", "1.00001", "1.2", "1.5")),
             (1, ("1.001", "1.01", "1.1", "1.2"))),
        19: ((0, ("1.001", "1.01", "1.05", "1.1")),),
    }
    for x, exponents in brackets[order]:
        coefficients = defaultdict(int)
        for (i, j), coefficient in polynomial.to_dict().items():
            coefficients[j] += int(coefficient) * x ** i
        signs = [1 if c > 0 else -1 for _, c in sorted(coefficients.items()) if c]
        changes = sum(left != right for left, right in zip(signs, signs[1:]))
        values = []
        for exponent in exponents:
            a = Fraction(exponent) - 1
            value = sum(c * a.numerator ** j * a.denominator ** (max(coefficients) - j)
                        for j, c in coefficients.items())
            values.append(int(value > 0) - int(value < 0))
        if changes != 2 or values != [1, -1, -1, 1]:
            raise ArithmeticError(f"order-{order} root brackets did not check")
        print("order", order, "t", order + x, "sign variations", changes,
              "exact signs", list(zip(exponents, values)), flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-order", type=int, default=18)
    parser.add_argument("--seed-order", type=int)
    parser.add_argument("--previous", type=Path)
    parser.add_argument("--current", type=Path)
    parser.add_argument("--save-dir", type=Path)
    parser.add_argument("--last-numerator-shift", type=int)
    args = parser.parse_args()
    seeds = (args.seed_order, args.previous, args.current)
    if any(item is not None for item in seeds):
        if any(item is None for item in seeds):
            parser.error("supply seed order and two consecutive seed polynomials together")
        start = args.seed_order
        previous, current = map(read_checkpoint, (args.previous, args.current))
    else:
        start = 2
        previous = current = RING.constant(1)
    if not 2 <= start <= args.max_order:
        parser.error("require 2 <= start order <= maximum order")

    stop = args.max_order if args.last_numerator_shift is None else args.max_order - 1
    if stop < start or (args.last_numerator_shift is not None and args.last_numerator_shift < 0):
        parser.error("require both input orders and a nonnegative final shift")
    for order in range(start, stop + 1):
        record(order, current)
        if order in (18, 19):
            check_boundary_roots(order, current)
        if args.save_dir is not None and order > start:
            path = args.save_dir / f"pascal-order{order}.tsv"
            with path.open("w") as output:
                for (i, j), coefficient in sorted(current.to_dict().items()):
                    output.write(f"{i}\t{j}\t{coefficient}\n")
        if order < stop:
            previous, current = current, grow(previous, current, order)
    if args.last_numerator_shift is not None:
        check_last_numerator(previous, current, args.max_order, args.last_numerator_shift)


if __name__ == "__main__":
    main()

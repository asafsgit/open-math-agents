"""Check the r-reduced polynomial certificate for Pascal minors."""

from argparse import ArgumentParser
from fractions import Fraction
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path


def load_recurrence(path):
    spec = spec_from_file_location("pascal_wronskian_recurrence", path)
    if spec is None or spec.loader is None:
        raise ImportError(f"cannot read recurrence from {path}")
    recurrence = module_from_spec(spec)
    spec.loader.exec_module(recurrence)
    return recurrence


def check_order_sixteen_boundary(polynomial):
    """Isolate the two positive exponent offsets at t=16."""
    coefficients = [int(polynomial[0, degree])
                    for degree in range(polynomial.degrees()[1] + 1)]
    signs = [1 if c > 0 else -1 for c in coefficients if c]
    variations = sum(left != right for left, right in zip(signs, signs[1:]))
    if variations != 2:
        raise ArithmeticError("expected exactly two coefficient sign variations")

    def sign_at(exponent):
        offset = Fraction(exponent) - 1
        numerator, denominator = offset.numerator, offset.denominator
        highest = len(coefficients) - 1
        sign_witness = sum(c * numerator ** degree * denominator ** (highest - degree)
                           for degree, c in enumerate(coefficients))
        return int(sign_witness > 0) - int(sign_witness < 0)

    endpoints = ("1.00009406", "1.00009408", "1.30702", "1.30703")
    signed_endpoints = tuple((endpoint, sign_at(endpoint)) for endpoint in endpoints)
    if tuple(value for _, value in signed_endpoints) != (1, -1, -1, 1):
        raise ArithmeticError("root isolation did not yield the expected signs")
    print("order 16 boundary", variations, "sign variations", signed_endpoints, flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--recurrence", type=Path,
                        default=Path(__file__).with_name("check-wronskian-recurrence.py"))
    parser.add_argument("--max-order", type=int, default=16)
    args = parser.parse_args()
    if args.max_order < 2:
        parser.error("require order at least two")
    recurrence = load_recurrence(args.recurrence)
    previous = current = recurrence.RING.constant(1)
    for order in range(2, args.max_order + 1):
        shift = 1 if order in (14, 16) else 0
        checked = current.compose(recurrence.X + shift, recurrence.A) if shift else current
        smallest = min(checked.coeffs())
        print(order, checked.degrees(), len(checked.coeffs()),
              "row threshold", order + shift,
              "smallest nonzero coefficient", smallest, flush=True)
        if smallest <= 0 or checked[0, 0] <= 0:
            raise ArithmeticError(f"coefficient positivity failed at order {order}")
        if order == 16:
            check_order_sixteen_boundary(current)
        if order < args.max_order:
            previous, current = current, recurrence.grow(previous, current, order)


if __name__ == "__main__":
    main()

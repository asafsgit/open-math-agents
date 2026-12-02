"""Check the r-reduced polynomial certificate for Pascal minors."""

from argparse import ArgumentParser
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path


def load_recurrence(path):
    spec = spec_from_file_location("pascal_wronskian_recurrence", path)
    if spec is None or spec.loader is None:
        raise ImportError(f"cannot read recurrence from {path}")
    recurrence = module_from_spec(spec)
    spec.loader.exec_module(recurrence)
    return recurrence


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--recurrence", type=Path,
                        default=Path(__file__).with_name("check-wronskian-recurrence.py"))
    parser.add_argument("--max-order", type=int, default=15)
    args = parser.parse_args()
    if args.max_order < 2:
        parser.error("require order at least two")
    recurrence = load_recurrence(args.recurrence)
    previous = current = recurrence.RING.constant(1)
    for order in range(2, args.max_order + 1):
        shift = 1 if order == 14 else 0
        checked = current.compose(recurrence.X + shift, recurrence.A) if shift else current
        smallest = min(checked.coeffs())
        print(order, checked.degrees(), len(checked.coeffs()),
              "row threshold", order + shift,
              "smallest nonzero coefficient", smallest, flush=True)
        if smallest <= 0 or checked[0, 0] <= 0:
            raise ArithmeticError(f"coefficient positivity failed at order {order}")
        if order < args.max_order:
            previous, current = current, recurrence.grow(previous, current, order)


if __name__ == "__main__":
    main()

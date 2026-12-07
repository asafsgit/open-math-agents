"""Check the exact MathOverflow 308886 implication on new finite ranges."""
from sympy import factorint, isprime


def lucas_trace(index, argument, modulus):
    """Return the Chebyshev trace P_index(argument) by binary doubling."""
    current, successor = 2, argument % modulus
    for digit in bin(index)[2:]:
        middle = (current * successor - argument) % modulus
        if digit == "0":
            current, successor = (current * current - 2) % modulus, middle
        else:
            current, successor = middle, (successor * successor - 2) % modulus
    return current


def source_iteration(base, multiplier, exponent, number):
    trace = lucas_trace(base // 2, 4, number)
    trace = lucas_trace(multiplier * base // 2, trace, number)
    for _ in range(exponent - 2):
        trace = lucas_trace(base, trace, number)
    return trace


def scan(exponent, upper_base):
    assert (2 ** exponent - 1) * upper_base ** exponent - 1 < 2 ** 64
    checked, zeroes = 0, 0
    for base in range(1202, upper_base + 1, 2):
        if base % 3 == 0:
            continue
        power = base ** exponent
        for multiplier in range(1, 2 ** exponent):
            if multiplier % 3 == 0:
                continue
            number = multiplier * power - 1
            residue = lucas_trace((number + 1) // 4, 4, number)
            if checked < 100 or residue == 0:
                assert residue == source_iteration(base, multiplier, exponent, number)
            checked += 1
            if residue == 0:
                zeroes += 1
                if not isprime(number):
                    print("Composite witness", exponent, base, multiplier, number, factorint(number), flush=True)
                    return False
    print(exponent, 1202, upper_base, checked, zeroes, flush=True)
    return True


def scan_oeis(path):
    """Check the published A337778 terms for the original parameter shape."""
    from itertools import product
    from pathlib import Path

    table = [tuple(map(int, line.split())) for line in Path(path).read_text().splitlines()
             if line and not line.startswith("#")]
    assert [i for i, _ in table] == list(range(1, len(table) + 1))
    assert all(x[1] < y[1] for x, y in zip(table, table[1:]))
    accepted_shape = set()
    parameter_triples = 0
    for _, number in table:
        if number % 8 != 7 or number % 3 == 0:
            continue
        factors = factorint(number + 1)
        if 3 in factors:
            continue
        odd_factors = [(p, power) for p, power in factors.items() if p != 2]
        for exponent in range(3, factors[2] + 1):
            choices = product(*(range(power // exponent + 1) for _, power in odd_factors))
            for powers in choices:
                odd_base = 1
                for (p, _), power in zip(odd_factors, powers):
                    odd_base *= p ** power
                for two_power in range(1, factors[2] // exponent + 1):
                    base = odd_base << two_power
                    multiplier = (number + 1) // base ** exponent
                    if multiplier >= 2 ** exponent:
                        continue
                    accepted_shape.add(number)
                    parameter_triples += 1
                    residue = lucas_trace((number + 1) // 4, 4, number)
                    assert residue == source_iteration(base, multiplier, exponent, number)
                    if residue == 0:
                        assert not isprime(number)
                        print("Composite witness from A337778", number, base, multiplier, exponent,
                              factorint(number), flush=True)
                        return
    print("A337778", len(table), table[-1][1], len(accepted_shape), parameter_triples,
          "zero witnesses", flush=True)

if __name__ == "__main__":
    from argparse import ArgumentParser

    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--oeis", metavar="PATH", help="Local OEIS A337778 b-file")
    args = parser.parse_args()
    for exponent, upper_base in ((3, 250000), (4, 16000), (5, 3500)):
        if not scan(exponent, upper_base):
            raise SystemExit
    if args.oeis:
        scan_oeis(args.oeis)

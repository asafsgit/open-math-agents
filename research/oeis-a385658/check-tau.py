"""Compute least-prime witnesses for A385658 using exact modular arithmetic.

Requires python-flint and SymPy. The optional arguments are the first and
last indices to test.
"""
from argparse import ArgumentParser
from math import isqrt
from flint import fmpz_poly, nmod_poly
from sympy import factorint, primerange


def tau_coefficients(last):
    """Compute tau(1), ..., tau(last) using the eta product's log derivative."""
    divisor_sums = [0] * last
    for d in range(1, last):
        for k in range(d, last, d):
            divisor_sums[k] += d

    coeff = [1]
    for m in range(1, last):
        rhs = -24 * sum(divisor_sums[d] * coeff[m - d] for d in range(1, m + 1))
        quotient, remainder = divmod(rhs, m)
        assert remainder == 0
        coeff.append(quotient)
    return coeff


def tau_by_product(last):
    """Compute the same coefficients by multiplying the truncated eta product."""
    q = fmpz_poly([0, 1])
    product = fmpz_poly([1])
    for k in range(1, last):
        product = (product * (1 - q ** k).pow_trunc(24, last)).truncate(last)
    return [int(product[k]) for k in range(last)]


def irreducible(poly, prime, degree, checkpoints):
    """Apply Rabin's criterion with early elimination of small factors."""
    x = nmod_poly([0, 1], prime) % poly
    frobenius = x
    for k in range(1, degree + 1):
        frobenius = frobenius.pow_mod(prime, poly)
        if k < degree and (k <= 8 or k in checkpoints):
            if poly.gcd(frobenius - x).degree() != 0:
                return False
    return frobenius == x


def least_prime(coeff, n):
    power_coeff = coeff[:n][::-1]
    degree = n - 1
    checkpoints = {degree // q for q in factorint(degree)}
    if degree == 1:
        # A monic linear polynomial stays irreducible modulo every prime.
        return 2

    discriminant = int(fmpz_poly(power_coeff).discriminant())
    for prime in primerange(5, 2 * n * (n + 1)):
        # Frobenius on an irreducible polynomial is a degree-length cycle.
        # Its sign is the quadratic character of the discriminant.
        sign = 1 if degree % 2 else prime - 1
        if pow(discriminant % prime, (prime - 1) // 2, prime) != sign:
            continue
        poly = nmod_poly(power_coeff, prime)
        if irreducible(poly, prime, degree, checkpoints):
            _, factors = poly.factor()
            assert factors == [(poly, 1)], (n, prime, factors)
            return prime
    return 1


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("first", type=int, nargs="?", default=501)
    parser.add_argument("last", type=int, nargs="?", default=510)
    parser.add_argument("--discriminants", action="store_true", help="test the square-discriminant obstruction at odd indices")
    args = parser.parse_args()
    if not 2 <= args.first <= args.last:
        parser.error("require 2 <= first <= last")

    bound = max(args.last, 10)
    tau = tau_coefficients(bound)
    assert tau == tau_by_product(bound)
    assert tau[:10] == [1, -24, 252, -1472, 4830, -6048, -16744, 84480, -113643, -115920]
    assert [least_prime(tau, n) for n in range(2, 11)] == [2, 5, 17, 59, 19, 43, 17, 19, 89]
    if args.discriminants:
        for n in range(args.first | 1, args.last + 1, 2):
            discriminant = int(fmpz_poly(tau[:n][::-1]).discriminant())
            square = discriminant >= 0 and isqrt(discriminant) ** 2 == discriminant
            classification = "square" if square else "negative" if discriminant < 0 else "positive nonsquare"
            print(n, classification, abs(discriminant).bit_length(), flush=True)
        return
    for n in range(args.first, args.last + 1):
        print(n, least_prime(tau, n), flush=True)


if __name__ == "__main__":
    main()

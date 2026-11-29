"""Bounded exploratory searches for MO-356736; NOT a proof of the conjecture."""
from itertools import product
from sympy import isprime


def factors(primes, exponents):
    m = phi = sigma = 1
    for p, e in zip(primes, exponents):
        if e:
            m *= p**e
            phi *= p ** (e - 1) * (p - 1)
            sigma *= (p ** (e + 1) - 1) // (p - 1)
    return m, phi, sigma


def append_prime(primes, bounds, quotients):
    count = hits = 0
    for es in product(*(range(b) for b in bounds)):
        m, phi, sigma = factors(primes, es)
        for q in quotients:
            den = q * (m + phi) - sigma
            num = sigma + q * phi
            if den > 0 and num % den == 0:
                p = num // den
                if p > 2 and m % p and isprime(p):
                    n = m * p
                    if n != 2 and n % 6:
                        assert sigma * (p + 1) == q * (n + phi * (p - 1))
                        print('COUNTEREXAMPLE', n, p, es, q)
                        hits += 1
        count += 1
    print('append-prime bases', count, 'hits', hits)


def power_two():
    ps = [5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43]
    count = hits = 0
    for es in product(*([range(4)] * 6 + [range(2)] * 6)):
        m, phi, sigma = factors(ps, es)
        for q in range(1, 5):
            d = 4 * sigma - q * (2 * m + phi)
            if d > 0 and sigma % d == 0:
                v = sigma // d
                if v > 0 and v & (v - 1) == 0:
                    a = v.bit_length()
                    n = 2**a * m
                    if n != 2:
                        assert (2 ** (a + 1) - 1) * sigma == q * (n + 2 ** (a - 1) * phi)
                        print('COUNTEREXAMPLE', n, a, es, q)
                        hits += 1
        count += 1
    print('power-two bases', count, 'hits', hits)


if __name__ == '__main__':
    power_two()
    append_prime([2, 5, 7, 11, 13, 17, 19, 23, 29, 31], [8] + [4]*5 + [2]*4, range(1, 5))
    append_prime([3, 5, 7, 11, 13, 17, 19, 23, 29, 31], [5]*5 + [2]*5, range(1, 4))

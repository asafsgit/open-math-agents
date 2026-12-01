"""Exploratory high-precision scan of separated Pascal minor signs."""

from mpmath import mp


def main():
    mp.dps = 400
    exponents = ("1.01", "1.05", "1.1", "1.2", "1.33", "1.5", "1.66", "1.8", "1.95")
    for exponent in exponents:
        kernel = [mp.power(mp.factorial(k), -mp.mpf(exponent)) for k in range(65)]
        nonpositive = []
        for order in range(4, 24):
            for offset in range(order, order + 4):
                matrix = mp.matrix([[kernel[offset + i - j] for j in range(order)]
                                    for i in range(order)])
                value = mp.det(matrix)
                if value <= 0:
                    nonpositive.append((order, offset, mp.nstr(value, 12)))
        print(exponent, 80, nonpositive, flush=True)


if __name__ == "__main__":
    main()

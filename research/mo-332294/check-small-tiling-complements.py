"""Independently test complements of known small tilings through n=22."""

from functools import lru_cache
from math import isqrt


def tileable(sides, width, height):
    initial_rows = (0,) * height
    full = (1 << width) - 1
    squares = tuple(sorted(sides, reverse=True))

    @lru_cache(maxsize=None)
    def place(rows, left):
        if not left:
            return all(row == full for row in rows)
        y = next(i for i, row in enumerate(rows) if row != full)
        low_bit = (full ^ rows[y]) & -(full ^ rows[y])
        x = low_bit.bit_length() - 1
        for index, side in enumerate(left):
            if x + side > width or y + side > height:
                continue
            mask = ((1 << side) - 1) << x
            if any(rows[j] & mask for j in range(y, y + side)):
                continue
            next_rows = rows[:y] + tuple(rows[j] | mask for j in range(y, y + side)) + rows[y + side :]
            if place(next_rows, left[:index] + left[index + 1 :]):
                return True
        return False

    return place(initial_rows, squares)


def dimensions(sides):
    area = sum(side * side for side in sides)
    return [(w, area // w) for w in range(max(sides), isqrt(area) + 1) if area % w == 0]


def main():
    small = {1, 4, 7, 8, 9, 10, 14, 15, 18}
    assert tileable(small, 32, 33)
    for n in range(18, 23):
        complement = set(range(1, n + 1)) - small
        pairs = dimensions(complement)
        assert all(not tileable(complement, w, h) for w, h in pairs)
        print(n, sorted(complement), pairs, "no rectangle")


if __name__ == "__main__":
    main()

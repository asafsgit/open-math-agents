"""Count all immediate predecessors of an even binary reverse-and-add target."""
import argparse
from functools import lru_cache
from pathlib import Path


def predecessor_summary(target):
    if target <= 0 or target % 2:
        raise ValueError('expected a positive even target')
    width = target.bit_length() - 1
    if width < 1:
        return 0, None

    @lru_cache(None)
    def inside(i, j, carry_low, carry_high):
        if i > j:
            return (1, 0) if carry_low == carry_high else (0, None)
        digit_low = (target >> i) & 1
        if i == j:
            possible = [bit for bit in (0, 1) if (i != 0 or bit == 1)
                        and 2 * bit + carry_low == digit_low + 2 * carry_high]
            return (1, possible[0] << i) if possible else (0, None)

        digit_high = (target >> j) & 1
        count = 0
        smallest = None
        for bit_low, bit_high in (((1, 1),) if i == 0 else ((0, 0), (1, 0), (0, 1), (1, 1))):
            total = bit_low + bit_high
            low_sum = total + carry_low
            high_incoming = digit_high + 2 * carry_high - total
            if low_sum % 2 != digit_low or high_incoming not in (0, 1):
                continue
            solutions, minimum = inside(i + 1, j - 1, low_sum // 2, high_incoming)
            if not solutions:
                continue
            count += solutions
            predecessor = minimum + (bit_low << i) + (bit_high << j)
            smallest = predecessor if smallest is None else min(smallest, predecessor)
        return count, smallest

    return inside(0, width - 1, 0, 1)


def reverse_add(n):
    return n + int(f'{n:b}'[::-1], 2)


def run_control(bound):
    # Every predecessor of a positive target is smaller than that target.
    expected = {}
    for n in range(1, bound):
        y = reverse_add(n)
        if y <= bound and y % 2 == 0:
            count, low = expected.get(y, (0, n))
            expected[y] = count + 1, low
    for y in range(2, bound + 1, 2):
        assert predecessor_summary(y) == expected.get(y, (0, None)), y


def table(path):
    for row in path.read_text().splitlines():
        if row.strip() and not row.startswith('#'):
            index, number = map(int, row.split())
            yield index, number


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('bfile', type=Path)
    parser.add_argument('--control', type=int, default=200000)
    args = parser.parse_args()
    run_control(args.control)
    print('index\ttarget\tpredecessors\tleast_predecessor')
    for index, target in table(args.bfile):
        count, minimum = predecessor_summary(target)
        if minimum is not None:
            assert minimum < target and reverse_add(minimum) == target
        print(index, target, count, minimum, sep='\t')

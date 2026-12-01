"""Check the padded equations against direct orbit iteration by exhaustive search."""

def reverse_width(value, width):
    return int(f"{value:0{width}b}"[::-1], 2)


def step(value):
    return value + reverse_width(value, value.bit_length())


def certified(value):
    if value % 4 or value >> (value.bit_length() - 2) != 2:
        return False
    fourth = step(step(step(step(value))))
    return fourth == 2 * value + 3 * 2 ** (value.bit_length() - 1)


def padded_successor(seed, width):
    """Eliminate the uniquely determined tracks from the padded equations."""
    boundary = 1 << (width - 1)
    if seed >= boundary or seed < boundary // 2:
        return None
    if seed % 8 != 4 or seed >> (width - 3) != 2:
        return None
    first = seed + reverse_width(seed, width) // 2
    if first >= boundary:
        return None
    second = first + reverse_width(first, width) // 2
    if not boundary <= second < 2 * boundary:
        return None
    low_second = second - boundary
    low_third = low_second + reverse_width(low_second, width) + 1
    if low_third >= boundary:
        return None
    if low_third + reverse_width(low_third, width) + 1 != 2 * seed + boundary // 2:
        return None
    return second


def main():
    pairs = 0
    duplicates = 0
    tested = 0
    for width in range(6, 22):
        triples = {}
        for seed in range((1 << (width - 2)) + 4, 3 << (width - 3), 8):
            tested += 1
            direct = step(step(seed)) if certified(seed) else None
            padded = padded_successor(seed, width)
            assert padded == direct, (seed, padded, direct)
            if padded is not None:
                pairs += 1
                assert padded not in triples
                triples[padded] = seed
                if padded % 8 == 4:
                    assert certified(padded)
                    duplicates += 1
    print(f"{tested} seed-shaped words tested; {pairs} certified predecessor pairs; "
          f"{duplicates} pairs with seed-shaped successors.")


if __name__ == "__main__":
    main()

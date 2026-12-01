#include <cstdint>
#include <iostream>
using UInt = std::uint64_t;

unsigned length(UInt n) { return 64 - __builtin_clzll(n); }
UInt reverse(UInt n) {
    UInt result = 0;
    while (n) {
        result = 2 * result + (n & 1);
        n >>= 1;
    }
    return result;
}
UInt fourth(UInt n) {
    for (unsigned step = 0; step < 4; ++step) n += reverse(n);
    return n;
}
UInt grow(UInt n) { return 2 * n + 3 * (UInt(1) << (length(n) - 1)); }

int main() {
    unsigned certified = 0, in_image = 0, inverse_failures = 0, outside_image = 0;
    UInt smallest_outside = 0;
    for (unsigned bits = 4; bits <= 25; ++bits) {
        const UInt high = UInt(1) << (bits - 1);
        for (UInt n = high; n < high + high / 2 && n <= 20000000; n += 4) {
            if (fourth(n) != grow(n)) continue;
            ++certified;
            if (n % 8 != 0) continue;
            if (bits < 6 || (n >> (bits - 3)) != 5) {
                ++outside_image;
                if (!smallest_outside) smallest_outside = n;
                continue;
            }
            ++in_image;
            const UInt parent = (n - 3 * (high / 4)) / 2;
            if (grow(parent) != n || fourth(parent) != n) ++inverse_failures;
        }
    }
    std::cout << certified << " certified, " << in_image << " in growth image, "
              << inverse_failures << " inverse failures, " << outside_image
              << " ending in 000 outside image; smallest " << smallest_outside << '\n';
    return inverse_failures != 0;
}

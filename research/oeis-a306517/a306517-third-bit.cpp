#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>

using UInt = std::uint64_t;

UInt reverse_bits(UInt n) {
    UInt reversed = 0;
    while (n != 0) {
        reversed = 2 * reversed + (n & 1);
        n >>= 1;
    }
    return reversed;
}

UInt step(UInt n) { return n + reverse_bits(n); }

int main() {
    constexpr UInt limit = 20000000;
    struct Start {
        UInt value;
        UInt first;
        UInt second;
        unsigned width;
    };
    std::vector<Start> starts;
    std::set<UInt> successors;
    UInt tested = 0;
    for (unsigned width = 5; width <= 25; ++width) {
        const UInt high = UInt(1) << (width - 1);
        for (UInt n = high + 4; n < high + high / 2 && n <= limit; n += 8) {
            ++tested;
            const UInt first = step(n);
            const UInt second = step(first);
            if (step(step(second)) == 2 * n + 3 * high) {
                starts.push_back({n, first, second, width});
                successors.insert(second);
            }
        }
    }

    unsigned minimal = 0;
    for (const auto &start : starts) {
        const UInt mask = UInt(1) << (start.width - 3);
        const bool repeated = successors.count(start.value) != 0;
        const bool equal_third_bits = (start.value & mask) == (start.first & mask);
        const bool second_ends_1000 = start.second % 16 == 8;
        if (repeated != equal_third_bits || repeated != second_ends_1000) {
            std::cerr << "Mismatch at " << start.value << '\n';
            return EXIT_FAILURE;
        }
        if (!repeated) ++minimal;
    }
    std::cout << tested << " tested; " << starts.size() << " certified; "
              << minimal << " minimal; " << starts.size() - minimal
              << " with earlier certified starts; zero mismatches\n";
}

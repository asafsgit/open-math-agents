#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2 && argc != 3) {
        std::cerr << "Usage: scan-squarefree upper-bound [lower-bound]\n";
        return 1;
    }
    const uint64_t bound = std::stoull(argv[1]);
    const uint64_t first = argc == 3 ? std::stoull(argv[2]) : 1;
    if (first == 0 || first > bound)
        throw std::invalid_argument("require 1 <= lower bound <= upper bound");
    if (bound > 10000000000000ULL)
        throw std::invalid_argument("upper bound must not exceed 10^13");
    constexpr uint64_t block_size = 1ULL << 28;
    std::vector<uint64_t> bits((block_size >> 6) + 1);
    uint64_t hits = 0;
    for (uint64_t lo = first; lo <= bound; lo += block_size) {
        const uint64_t length = std::min(block_size, bound - lo + 1);
        const uint64_t hi = lo + length + 2;
        std::fill(bits.begin(), bits.end(), 0);
        for (uint64_t s = 2; s * s <= hi; ++s) {
            const uint64_t square = s * s;
            const uint64_t minimum = (lo + square - 1) / square;
            const uint64_t maximum = std::min(square - 1, hi / square);
            for (uint64_t c = minimum; c <= maximum; ++c) {
                const uint64_t offset = square * c - lo;
                bits[offset >> 6] |= 1ULL << (offset & 63);
            }
        }

        for (uint64_t word = 0; word < ((length + 63) >> 6); ++word) {
            const uint64_t current = bits[word], next = bits[word + 1];
            uint64_t matches = current;
            for (unsigned shift = 1; shift <= 3; ++shift)
                matches &= (current >> shift) | (next << (64 - shift));
            while (matches) {
                const uint64_t offset = (word << 6) + __builtin_ctzll(matches);
                const uint64_t n = lo + offset;
                matches &= matches - 1;
                // The only possible failed strict comparison is c(s²-c)=3
                // with s=2 and offset three. Then n is 1 or 9.
                if (offset < length && n != 1 && n != 9) {
                    std::cout << "hit " << n << '\n';
                    ++hits;
                }
            }
        }
    }
    std::cout << "checked [" << first << ", " << bound << "]; " << hits << " hits\n";
}

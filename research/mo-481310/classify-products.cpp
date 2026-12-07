#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>

int main(int argc, char** argv) {
  if (argc != 2) return 2;
  constexpr int bound = 5'100'000;
  std::vector<bool> composite(bound, false);
  std::vector<int> primes;
  for (int p = 2; p < bound; ++p) {
    if (composite[p]) continue;
    primes.push_back(p);
    if (p <= (bound - 1) / p) {
      for (int q = p*p; q < bound; q += p) composite[q] = true;
    }
  }

  std::ifstream input(argv[1]);
  int index, value, missing;
  if (!(input >> index >> value >> missing) || index != 1 || value != 1 || missing != 2) {
    throw std::runtime_error("unexpected first row");
  }
  int previous = value, cutoff = missing, count = 1;
  int small = 0, cubeBound = 0, scanned = 0, semiprime = 0, larger = 0;
  std::uint64_t testedDivisors = 0;
  while (input >> index >> value >> missing) {
    if (index != ++count || value <= 0 || value >= bound || missing < cutoff || missing >= bound) {
      throw std::runtime_error("prefix outside audited range");
    }
    const std::uint64_t product = std::uint64_t(previous)*value + 1;
    const auto square = std::uint64_t(cutoff)*cutoff;
    if (product < square) {
      ++small;
    } else {
      // Eligibility and coverage rule out every prime below cutoff.
      // For these observed inputs cutoff^3 fits in 128 bits.
      const bool belowCube = product < __uint128_t(square)*cutoff;
      if (belowCube) ++cubeBound;
      auto p = std::lower_bound(primes.begin(), primes.end(), cutoff);
      for (; p != primes.end() && std::uint64_t(*p)*(*p) <= product; ++p) {
        ++testedDivisors;
        if (product % *p != 0) continue;
        ++scanned;
        if (belowCube) ++semiprime;
        else ++larger;
        std::cout << "composite\t" << index << '\t' << previous << '\t' << value << '\t'
                  << cutoff << '\t' << *p << '\t' << product / *p << '\n';
        break;
      }
    }
    previous = value;
    cutoff = missing;
  }
  if (!input.eof() || count != 5'000'000) throw std::runtime_error("incomplete prefix");
  std::cout << "transitions\t" << count-1 << '\n' << "below_square\t" << small << '\n'
            << "between_square_and_cube\t" << cubeBound << '\n' << "accepted_composites\t" << scanned << '\n'
            << "semiprimes_below_cube\t" << semiprime << '\n' << "composites_outside_cube\t" << larger << '\n'
            << "tail_divisor_tests\t" << testedDivisors << '\n';
}

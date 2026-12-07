#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>

using Word = std::uint64_t;

int width(Word n) { return n == 0 ? 0 : 64 - __builtin_clzll(n); }

Word reverse(Word n) {
  const int bits = width(n);
  if (!bits) return 0;
  n = ((n >> 1) & 0x5555555555555555ULL) | ((n & 0x5555555555555555ULL) << 1);
  n = ((n >> 2) & 0x3333333333333333ULL) | ((n & 0x3333333333333333ULL) << 2);
  n = ((n >> 4) & 0x0f0f0f0f0f0f0f0fULL) | ((n & 0x0f0f0f0f0f0f0f0fULL) << 4);
  return __builtin_bswap64(n) >> (64 - bits);
}

Word plain_reverse(Word n) {
  Word result = 0;
  while (n) {
    result = result * 2 + (n & 1);
    n >>= 1;
  }
  return result;
}

Word grow(Word n) { return 2*n + 3*(Word(1) << (width(n)-1)); }

bool shape(Word n, int bits, Word prefix, Word suffix) {
  return width(n) == bits && n >> (bits-2) == prefix && (n & 3) == suffix;
}

int main() {
  std::uint64_t candidates = 0, hits = 0, seeds = 0, extensions = 0;
  std::vector<Word> ending100;
  std::unordered_set<Word> secondIterates;
  for (Word n = 0; n < 200'000; ++n) {
    if (reverse(n) != plain_reverse(n)) throw std::runtime_error("bit reversal mismatch");
  }
  for (int length = 4; length <= 30; ++length) {
    const Word first = Word(1) << (length-1);
    const Word end = 3*(first/2);
    for (Word a = first; a < end; a += 4) {
      ++candidates;
      const Word b = a + reverse(a);
      const Word c = b + reverse(b);
      const Word d = c + reverse(c);
      if (d + reverse(d) != grow(a) || a == reverse(a) || b == reverse(b) ||
          c == reverse(c) || d == reverse(d)) continue;
      ++hits;
      if ((a & 7) == 4) {
        ++seeds;
        ending100.push_back(a);
        secondIterates.insert(c);
      }
      if (!shape(b,length,3,1) || !shape(c,length+1,2,0) || !shape(d,length+1,3,1)) {
        std::cout << "shape_counterexample\t" << a << '\t' << b << '\t' << c << '\t' << d << '\n';
        return 1;
      }
      Word x = grow(a);
      Word y = x;
      for (int i = 0; i < 4; ++i) y += plain_reverse(y);
      if (y != grow(x)) throw std::runtime_error("next wrapper mismatch");
      ++extensions;
    }
  }
  std::cout << "max_width\t30\ncandidates\t" << candidates << "\nvalid_four_step_starts\t" << hits
            << "\nstarts_ending_100\t" << seeds << "\nverified_extensions\t" << extensions << '\n';
  for (const auto value : ending100) {
    if (!secondIterates.count(value)) std::cout << "retained\t" << value << '\n';
  }
}

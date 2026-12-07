#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

// Jaeschke, Math. Comp. 61 (1993), 915–926. The first seven prime
// bases decide primality strictly below this bound.
constexpr std::uint64_t kPseudoprimeBound = 341550071728321ULL;

std::uint64_t multiply_mod(std::uint64_t a, std::uint64_t b,
                           std::uint64_t modulus) {
  return (static_cast<unsigned __int128>(a) * b) % modulus;
}

std::uint64_t power_mod(std::uint64_t a, std::uint64_t exponent,
                        std::uint64_t modulus) {
  std::uint64_t result = 1;
  while (exponent != 0) {
    if (exponent % 2 != 0) result = multiply_mod(result, a, modulus);
    exponent /= 2;
    if (exponent != 0) a = multiply_mod(a, a, modulus);
  }
  return result;
}

bool prime_under_bound(std::uint64_t n) {
  if (n >= kPseudoprimeBound) throw std::logic_error("Primality bound exceeded");
  if (n < 2) return false;
  constexpr std::uint64_t bases[] = {2, 3, 5, 7, 11, 13, 17};
  for (const auto base : bases) {
    if (n % base == 0) return n == base;
  }
  std::uint64_t odd_part = n - 1;
  int twos = 0;
  while (odd_part % 2 == 0) {
    odd_part /= 2;
    ++twos;
  }
  for (const auto base : bases) {
    auto x = power_mod(base, odd_part, n);
    if (x == 1 || x == n - 1) continue;
    for (int j = 1; j < twos && x != n - 1; ++j) {
      x = multiply_mod(x, x, n);
    }
    if (x != n - 1) return false;
  }
  return true;
}

class GreedyPrefix {
 public:
  explicit GreedyPrefix(int limit)
      : limit_(limit), smallest_factor_(limit + 2), used_factor_(limit + 2),
        next_(limit + 2) {
    std::iota(next_.begin(), next_.end(), 0);
    for (int i = 2; i <= limit_ + 1; ++i) {
      if (smallest_factor_[i] != 0) continue;
      smallest_factor_[i] = i;
      primes_.push_back(i);
      for (std::int64_t j = std::int64_t{i} * i; j <= limit_ + 1; j += i) {
        if (smallest_factor_[j] == 0) smallest_factor_[j] = i;
      }
    }
    record(1);
  }

  int first_missing() { return first_unused_at_least(1); }

  void load_next(int value, int expected_first_missing) {
    if (value < 1 || value > limit_ || next_[value] != value) {
      throw std::runtime_error("Out-of-range or repeated value in checkpoint");
    }
    record(value);
    if (first_missing() != expected_first_missing) {
      throw std::runtime_error("First-missing value differs in checkpoint");
    }
  }

  int advance() {
    for (int candidate = first_missing(); candidate <= limit_;
         candidate = first_unused_at_least(candidate + 1)) {
      if (admissible(candidate)) {
        record(candidate);
        return candidate;
      }
    }
    throw std::runtime_error("Search bound reached before the next term");
  }

 private:
  int first_unused_at_least(int value) {
    int next_available = value;
    while (next_[next_available] != next_available) {
      next_available = next_[next_available];
    }
    while (next_[value] != value) {
      const int parent = next_[value];
      next_[value] = next_available;
      value = parent;
    }
    return next_available;
  }

  bool admissible(int candidate) const {
    std::uint64_t product = std::uint64_t{static_cast<unsigned>(previous_)} * candidate + 1;
    if (std::gcd(product, small_prime_product_) != 1) return false;
    // Any composite below this square has an already-used prime
    // divisor. If every sieved prime is used, limit + 1 is a safe lower
    // bound on the first unused prime.
    const std::uint64_t unused_prime_lower =
        first_unused_prime_ < primes_.size() ? primes_[first_unused_prime_] : limit_ + 1;
    if (product < unused_prime_lower * unused_prime_lower) {
      return (product > static_cast<std::uint64_t>(limit_) || !used_factor_[product]) &&
             prime_under_bound(product);
    }
    for (const std::uint64_t p : primes_) {
      if (p * p > product) break;
      if (product % p != 0) continue;
      if (used_factor_[p]) return false;
      do {
        product /= p;
      } while (product % p == 0);
    }
    return product > static_cast<std::uint64_t>(limit_) || !used_factor_[product];
  }

  void record(int value) {
    previous_ = value;
    next_[value] = first_unused_at_least(value + 1);
    while (value > 1) {
      const int prime = smallest_factor_[value];
      if (prime <= 47 && !used_factor_[prime]) small_prime_product_ *= prime;
      used_factor_[prime] = true;
      value /= prime;
    }
    while (first_unused_prime_ < primes_.size() && used_factor_[primes_[first_unused_prime_]]) {
      ++first_unused_prime_;
    }
  }

  int limit_;
  int previous_ = 1;
  std::size_t first_unused_prime_ = 0;
  std::uint64_t small_prime_product_ = 1;
  std::vector<int> smallest_factor_;
  std::vector<bool> used_factor_;
  std::vector<int> next_;
  std::vector<int> primes_;
};

int main(int argc, char** argv) {
  if (argc != 2 && argc != 3) {
    std::cerr << "Usage: prefix TERM_COUNT [CHECKPOINT_TSV]\n";
    return 2;
  }
  const int count = std::stoi(argv[1]);
  if (count < 1 || count > 5000000) {
    throw std::invalid_argument("TERM_COUNT must be between 1 and 5000000");
  }
  GreedyPrefix state(2 * count + 64);
  int completed = 1;
  std::cout << "1\t1\t" << state.first_missing() << '\n';
  if (argc == 3) {
    std::ifstream previous(argv[2]);
    if (!previous) throw std::runtime_error("Cannot open checkpoint");
    std::string row;
    int expected_index = 1;
    while (std::getline(previous, row)) {
      std::istringstream input(row);
      int index, value, missing;
      if (!(input >> index >> value >> missing) || index != expected_index || index > count) {
        throw std::runtime_error("Invalid checkpoint row");
      }
      input >> std::ws;
      if (!input.eof()) throw std::runtime_error("Extra checkpoint fields");
      if (index == 1) {
        if (value != 1 || missing != 2) throw std::runtime_error("Invalid checkpoint first row");
      } else {
        state.load_next(value, missing);
        completed = index;
        std::cout << completed << '\t' << value << '\t' << missing << '\n';
      }
      ++expected_index;
    }
    if (!previous.eof() || expected_index == 1) throw std::runtime_error("Incomplete checkpoint");
  }
  for (int n = completed + 1; n <= count; ++n) {
    const int value = state.advance();
    std::cout << n << '\t' << value << '\t' << state.first_missing() << '\n';
  }
}

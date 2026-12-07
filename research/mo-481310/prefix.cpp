#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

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

  int previous() const { return previous_; }
  int first_missing() { return first_unused_at_least(1); }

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
  }

  int limit_;
  int previous_ = 1;
  std::uint64_t small_prime_product_ = 1;
  std::vector<int> smallest_factor_;
  std::vector<bool> used_factor_;
  std::vector<int> next_;
  std::vector<int> primes_;
};

int main(int argc, char** argv) {
  if (argc != 2) {
    std::cerr << "Usage: prefix TERM_COUNT\n";
    return 2;
  }
  const int count = std::stoi(argv[1]);
  if (count < 1 || count > 1000000) throw std::invalid_argument("TERM_COUNT must be between 1 and 1000000");
  GreedyPrefix state(2 * count + 64);
  std::cout << "1\t1\t" << state.first_missing() << '\n';
  for (int n = 2; n <= count; ++n) {
    const int value = state.advance();
    std::cout << n << '\t' << value << '\t' << state.first_missing() << '\n';
  }
}

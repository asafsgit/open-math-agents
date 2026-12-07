// Count prefixes of canonical shortest paths in square-lattice site percolation.
// An off-path vertex can be forced closed by a shortcut or a preferred parent.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

static constexpr int width = 75;
static constexpr int origin = width * (width / 2) + width / 2;
static constexpr std::array<int, 4> delta{1, -1, width, -width};

struct Histories {
  int length;
  std::vector<int> codes;
  std::vector<int> ids;

  explicit Histories(int length) : length(length), ids(1 << (2 * length), -1) {
    for (unsigned code = 0; code < ids.size(); ++code) {
      std::array<int, 7> points{origin};
      std::array<bool, 2> seen{};
      bool valid = true;
      for (int i = 0; i < length && valid; ++i) {
        const int d = (code >> (2 * i)) & 3;
        if (!seen[d / 2] && (d & 1)) valid = false;
        seen[d / 2] = true;
        points[i + 1] = points[i] + delta[d];
        for (int j = 0; j < i; ++j) {
          const int difference = points[j] - points[i + 1];
          if (difference == 0 || std::find(delta.begin(), delta.end(), difference) != delta.end()) {
            valid = false;
          }
        }
      }
      if (valid) {
        ids[code] = static_cast<int>(codes.size());
        codes.push_back(static_cast<int>(code));
      }
    }
  }

  int outputType(const std::array<int, 31>& parents, int depth) const {
    if (depth < length) throw std::logic_error("not enough previous steps");
    std::array<int, 2> flip{-1, -1};
    int code = 0;
    for (int i = 0; i < length; ++i) {
      const int d = parents[depth - i];
      int& sign = flip[d / 2];
      if (sign < 0) sign = d & 1;
      code |= (d ^ sign) << (2 * i);
    }
    const int out = ids[code];
    if (out < 0) throw std::logic_error("invalid geodesic suffix");
    return out;
  }
};

struct Counter {
  int limit;
  const Histories& histories;
  std::array<int, width * width> index;
  std::array<bool, width * width> closed{};
  std::array<int, 31> path{origin};
  std::array<int, 31> parents{};
  std::array<int, width * width> firstContact;
  std::array<int, width * width> lastContact;
  std::vector<std::vector<std::vector<uint64_t>>> histogram;

  Counter(int depth, const Histories& histories, int obstacleType)
      : limit(depth), histories(histories),
        histogram(4 * depth + 1, std::vector<std::vector<uint64_t>>(
            2 * depth + 1, std::vector<uint64_t>(histories.codes.size()))) {
    index.fill(-1);
    firstContact.fill(-1);
    index[origin] = 0;
    const int code = histories.codes[obstacleType];
    int previous = origin;
    for (int i = 0; i < histories.length; ++i) {
      previous += delta[(code >> (2 * i)) & 3];
      closed[previous] = true;
      for (int shift : delta) {
        if (previous + shift != origin) closed[previous + shift] = true;
      }
    }
  }

  bool wins(int first, int last) const {
    if (lastContact[last] - firstContact[first] > 3) return true;
    if (lastContact[last] - firstContact[first] != 3) return false;
    const int endIndex = lastContact[last];
    for (int d = 0; d < (parents[endIndex] / 2) * 2; ++d) {
      if (path[endIndex] + delta[d] == last) return true;
    }
    return false;
  }

  int disjointPairs() {
    std::array<int, 4 * 31> neighbors{};
    int length = 0;
    // The endpoint's unvisited neighbors may be used by the tail. Use only
    // contacts with earlier vertices, which geodesicity excludes from the tail.
    for (int i = 0; i < limit; ++i) {
      for (const int shift : delta) {
        const int p = path[i] + shift;
        if (index[p] >= 0 || closed[p]) continue;
        if (firstContact[p] < 0) {
          firstContact[p] = i;
          neighbors[length++] = p;
        }
        lastContact[p] = i;
      }
    }

    int pairs = 0;
    for (int i = 0; i < length; ++i) {
      const int p = neighbors[i];
      if (firstContact[p] < 0) continue;
      for (const int shift : delta) {
        const int q = p + shift;
        if (firstContact[q] < 0 || (!wins(p, q) && !wins(q, p))) continue;
        firstContact[p] = firstContact[q] = -1;
        ++pairs;
        break;
      }
    }
    for (int i = 0; i < length; ++i) firstContact[neighbors[i]] = -1;
    return pairs;
  }

  void walk(int endpoint, int depth, int knownClosed) {
    if (depth == limit) {
      const int outputType = histories.outputType(parents, depth);
      ++histogram[knownClosed][disjointPairs()][outputType];
      return;
    }

    for (int step = 0; step < 4; ++step) {
      const int next = endpoint + delta[step];
      if (closed[next] || index[next] >= 0) continue;
      bool chord = false;
      for (const int shift : delta) {
        const int neighbor = next + shift;
        if (neighbor != endpoint && index[neighbor] >= 0) chord = true;
      }
      if (chord) continue;

      index[next] = depth + 1;
      path[depth + 1] = next;
      parents[depth + 1] = step ^ 1;
      std::array<int, 4> newlyClosed{};
      int count = 0;
      for (int direction = 0; direction < 4; ++direction) {
        const int alternative = next + delta[direction];
        if (index[alternative] >= 0 || closed[alternative]) continue;
        bool forced = false;
        for (const int shift : delta) {
          const int oldIndex = index[alternative + shift];
          if (oldIndex < 0) continue;
          if (oldIndex <= depth - 2 || (oldIndex == depth - 1 && direction / 2 < step / 2)) {
            forced = true;
          }
        }
        if (forced) {
          closed[alternative] = true;
          newlyClosed[count++] = alternative;
        }
      }
      walk(next, depth + 1, knownClosed + count);
      for (int i = 0; i < count; ++i) closed[newlyClosed[i]] = false;
      index[next] = -1;
    }
  }
};

int main(int argc, char** argv) {
  if (argc != 3 && argc != 5) return 2;
  const int depth = std::stoi(argv[1]);
  const int memory = std::stoi(argv[2]);
  if (memory < 1 || memory > 6 || depth < memory || depth > 30) return 2;
  const Histories histories(memory);
  const int firstType = argc == 5 ? std::stoi(argv[3]) : 0;
  const int endType = argc == 5 ? std::stoi(argv[4]) : static_cast<int>(histories.codes.size());
  if (firstType < 0 || endType <= firstType || static_cast<unsigned>(endType) > histories.codes.size()) return 2;
  for (int obstacle = firstType; obstacle < endType; ++obstacle) {
    Counter counter(depth, histories, obstacle);
    counter.walk(origin, 0, 0);
    for (int closed = 0; closed <= 4 * depth; ++closed) {
      for (int pairs = 0; pairs <= 2 * depth; ++pairs) {
        for (unsigned outputType = 0; outputType < histories.codes.size(); ++outputType) {
          if (const auto count = counter.histogram[closed][pairs][outputType]) {
            std::cout << histories.codes[obstacle] << '\t' << depth << '\t' << closed << '\t'
                      << pairs << '\t' << histories.codes[outputType] << '\t' << count << '\n';
          }
        }
      }
    }
    std::cout.flush();
  }
}

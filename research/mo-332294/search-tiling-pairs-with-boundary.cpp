// Exhaustive search for MO-332294 through a bound of 26.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using Mask = std::uint32_t;
enum class Result { impossible, possible, undecided };

class PlacementSearch {
  public:
    PlacementSearch(int width, int height, int budget)
        : heights(width), height(height), budget(budget) {}

    Result fill(Mask remaining) {
        if (!remaining) return Result::possible;
        if (++visits > budget) return Result::undecided;

        // A local minimum plateau needs a square beginning at its height
        // and contained within the plateau. Different valleys need distinct squares.
        std::array<int, 27> capacities{};
        const int smallest = std::countr_zero(remaining) + 1;
        const int largest = std::bit_width(remaining);
        const int width = heights.size();
        int anchor = 0, anchor_capacity = 0, valley_count = 0;
        int lowest = height;
        for (int left = 0; left < width;) {
            const int y = heights[left];
            int right = left + 1;
            while (right < width && heights[right] == y) ++right;
            if (y < height) {
                if (height - y < smallest) return Result::impossible;
                if ((left == 0 || heights[left - 1] > y) &&
                    (right == width || heights[right] > y)) {
                    const int capacity = std::min({right - left, height - y, largest});
                    if (capacity < smallest) return Result::impossible;
                    ++capacities[capacity];
                    ++valley_count;
                    if (y < lowest) {
                        lowest = y;
                        anchor = left;
                        anchor_capacity = capacity;
                    }
                }
            }
            left = right;
        }
        if (valley_count > std::popcount(remaining)) return Result::impossible;
        for (int capacity = smallest, needed = 0; capacity <= largest; ++capacity) {
            needed += capacities[capacity];
            const Mask fitting = remaining & ((Mask{1} << capacity) - 1);
            if (needed > std::popcount(fitting)) return Result::impossible;
        }

        // The first uncovered cell in bottom-to-top, left-to-right order
        // is the lower-left corner of a tile in any completion.
        Mask options = remaining & ((Mask{1} << anchor_capacity) - 1);
        while (options) {
            const int side = std::bit_width(options);
            const Mask bit = Mask{1} << (side - 1);
            options ^= bit;
            std::fill_n(heights.begin() + anchor, side, lowest + side);
            const auto outcome = fill(remaining ^ bit);
            std::fill_n(heights.begin() + anchor, side, lowest);
            if (outcome != Result::impossible) return outcome;
        }
        return Result::impossible;
    }

  private:
    std::vector<int> heights;
    int height, budget, visits = 0;
};

int main(int argc, char **argv) {
    const int n = argc > 1 ? std::stoi(argv[1]) : 22;
    const int budget = argc > 2 ? std::stoi(argv[2]) : 200000;
    if (n < 3 || n > 26 || budget < 1) throw std::runtime_error("invalid bound");
    const Mask limit = Mask{1} << n;
    std::vector<int> area(limit), side_sum(limit);
    for (Mask set = 1; set < limit; ++set) {
        const int side = std::countr_zero(set) + 1;
        area[set] = area[set & (set - 1)] + side * side;
        side_sum[set] = side_sum[set & (set - 1)] + side;
    }
    std::vector<std::vector<int>> widths(area.back() + 1);
    for (int w = 1; w * w <= area.back(); ++w)
        for (int h = w; w * h <= area.back(); ++h)
            widths[w * h].push_back(w);
    auto fits_dimensions = [&](Mask set, int width) {
        const int maximum = std::bit_width(set);
        if (width < maximum) return false;
        const int height = area[set] / width;
        // At most one tile has side equal to the width and can meet both vertical edges.
        const int shared_side = width == maximum ? width : 0;
        return 2 * height <= side_sum[set] + shared_side;
    };
    auto any_dimensions = [&](Mask set) {
        return std::any_of(widths[area[set]].begin(), widths[area[set]].end(),
                           [&](int w) { return fits_dimensions(set, w); });
    };
    auto tile = [&](Mask set) {
        auto result = Result::impossible;
        for (int w : widths[area[set]]) {
            if (!fits_dimensions(set, w)) continue;
            PlacementSearch search(w, area[set] / w, budget);
            const auto outcome = search.fill(set);
            if (outcome == Result::possible) return outcome;
            if (outcome == Result::undecided) result = outcome;
        }
        return result;
    };
    std::vector<Mask> feasible, undecided;
    int minimum = 2;
    for (int count = 2; count <= n / 2; ++count) {
        std::size_t considered = 0;
        const auto start_feasible = feasible.size();
        const auto start_undecided = undecided.size();
        for (Mask set = (Mask{1} << count) - 1; set < limit;) {
            // Establish the lower bound without assumptions about the eventual partition.
            // Afterwards a set with no plausible complement cannot be its smaller block.
            bool relevant = count == minimum;
            if (!relevant && any_dimensions(set)) {
                const int first = std::max({std::bit_width(set), 2 * count, count + minimum});
                for (int target = first; target <= n && !relevant; ++target)
                    relevant = any_dimensions(((Mask{1} << target) - 1) ^ set);
            }
            if (relevant) {
                ++considered;
                const auto result = tile(set);
                if (result == Result::possible) feasible.push_back(set);
                if (result == Result::undecided) undecided.push_back(set);
            }
            const Mask low_bit = set & (~set + 1);
            const Mask raised = set + low_bit;
            set = raised | (((raised ^ set) / low_bit) >> 2);
        }
        const auto found = feasible.size() - start_feasible;
        const auto uncertain = undecided.size() - start_undecided;
        if (count == minimum && !found && !uncertain) ++minimum;
        std::cerr << "size " << count << ", tileable " << found << ", undecided " << uncertain << ", tested " << considered << '\n';
    }
    if (3 * minimum <= n) {
        std::cerr << "pair search requires a bound below three times the minimum block size\n";
        return 2;
    }
    bool complete = true;
    for (int target = 3; target <= n; ++target) {
        const Mask universe = (Mask{1} << target) - 1;
        auto fits = [&](Mask set) {
            return !(set & ~universe) && 2 * std::popcount(set) <= target &&
                   target - std::popcount(set) >= minimum;
        };
        bool uncertain = false;
        for (Mask set : undecided) {
            if (fits(set) && tile(universe ^ set) != Result::impossible)
                uncertain = true;
        }
        bool found = false;
        for (Mask set : feasible) {
            if (!fits(set)) continue;
            const auto complement = tile(universe ^ set);
            if (complement == Result::undecided) uncertain = true;
            if (complement == Result::possible) {
                found = true;
                std::cout << target << " cover masks " << set << ' ' << (universe ^ set) << '\n';
            }
        }
        if (!found) std::cout << target << (uncertain ? " undecided\n" : " exhausted\n");
        if (uncertain && !found) complete = false;
    }
    return complete ? 0 : 1;
}

// Enumerate rectangle tilings of subsets of consecutive, distinct integer squares.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using Mask = std::uint32_t;

class PlacementSearch {
  public:
    PlacementSearch(int width, int height, int budget)
        : heights(width), height(height), budget(budget) {}

    bool fill(Mask remaining) {
        if (!remaining) return true;
        if (++visits > budget) return false;
        auto low = std::min_element(heights.begin(), heights.end());
        int y = *low;
        auto end = std::find_if(low, heights.end(), [y](int x) { return x != y; });
        int room = std::min({static_cast<int>(end - low), height - y, static_cast<int>(std::bit_width(remaining))});
        Mask options = remaining & ((Mask{1} << room) - 1);
        while (options && visits <= budget) {
            int s = std::bit_width(options);
            Mask bit = Mask{1} << (s - 1);
            options ^= bit;
            std::fill_n(low, s, y + s);
            placement.push_back({static_cast<int>(low - heights.begin()), y, s});
            if (fill(remaining ^ bit)) return true;
            placement.pop_back();
            std::fill_n(low, s, y);
        }
        return false;
    }

    struct Square { int x, y, side; };
    std::vector<Square> placement;
    int visits = 0;

  private:
    std::vector<int> heights;
    const int height, budget;
};

int main(int argc, char **argv) {
    int n = argc > 1 ? std::stoi(argv[1]) : 20;
    int budget = argc > 2 ? std::stoi(argv[2]) : 200000;
    if (n < 3 || n > 24 || budget < 1) throw std::runtime_error("bounds");
    std::vector<int> area(Mask{1} << n);
    for (Mask set = 1; set <= area.size() - 1; ++set) {
        const int small = std::countr_zero(set) + 1;
        area[set] = area[set & (set - 1)] + small * small;
    }
    std::vector<std::vector<int>> widths(area.back() + 1);
    for (int w = 1; w * w <= area.back(); ++w)
        for (int h = w; w * h <= area.back(); ++h)
            widths[w * h].push_back(w);
    int undecided = 0, rectangles = 0;
    std::vector<int> tileable_by_count(n + 1);
    int minimum = 2;
    for (int count = 2; count <= n - minimum; ++count) {
        for (Mask set = (Mask{1} << count) - 1; set < area.size();) {
            const int side = std::bit_width(set);
            for (int width : widths[area[set]]) {
                if (width < side) continue;
                int height = area[set] / width;
                PlacementSearch search(width, height, budget);
                if (search.fill(set)) {
                    ++tileable_by_count[count];
                    ++rectangles;
                    std::cout << count << ' ' << width << ' ' << height;
                    for (auto tile : search.placement) std::cout << ' ' << tile.side;
                    std::cout << '\n';
                    break;
                }
                if (search.visits > budget) ++undecided;
            }
            Mask low_bit = set & (~set + 1);
            Mask raised = set + low_bit;
            set = raised | (((raised ^ set) / low_bit) >> 2);
        }
        if (count == minimum && tileable_by_count[count] == 0 && !undecided)
            ++minimum;
        std::cerr << "tile count " << count << ", tileable sets " << tileable_by_count[count]
                  << ", undecided dimensions so far " << undecided << '\n';
    }
    std::cerr << "minimum tile count at least " << minimum << "; tiling rows " << rectangles
              << "; undecided dimensions " << undecided << "\n";
    return undecided > 0;
}

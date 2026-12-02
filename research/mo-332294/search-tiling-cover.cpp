// Bounded search over exact-cover rows of catalogued perfect squared rectangles.
#include <algorithm>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

struct Rectangle {
    int width;
    int height;
    int maximum;
    std::vector<int> sides;
};

struct Node {
    int left, right, up, down, column, rectangle;
};

class ExactCover {
  public:
    ExactCover(int size, const std::vector<Rectangle> &rectangles, int budget)
        : nodes(size + 1), counts(size + 1), budget(budget) {
        for (int i = 0; i <= size; ++i)
            nodes[i] = {i - 1, i + 1, i, i, i, -1};
        nodes[0].left = size;
        nodes[size].right = 0;
        for (int i = 0; i < static_cast<int>(rectangles.size()); ++i) {
            const auto &r = rectangles[i];
            if (r.maximum > size) break;
            if (r.sides.size() == static_cast<std::size_t>(size)) continue;
            const int first = nodes.size();
            for (int c : r.sides) {
                const int inserted = nodes.size();
                const int at = nodes[c].up;
                nodes.push_back({inserted - 1, inserted + 1, at, c, c, i});
                nodes[at].down = inserted;
                nodes[c].up = inserted;
                ++counts[c];
            }
            nodes[first].left = nodes.size() - 1;
            nodes.back().right = first;
        }
    }

    bool search() {
        if (nodes[0].right == 0) return true;
        if (++visited > budget) return false;
        int c = nodes[0].right;
        for (int i = nodes[c].right; i != 0; i = nodes[i].right) {
            if (counts[i] < counts[c]) c = i;
            if (!counts[c]) return false;
        }
        cover(c);
        for (int r = nodes[c].down; r != c && visited <= budget; r = nodes[r].down) {
            selected.push_back(nodes[r].rectangle);
            for (int j = nodes[r].right; j != r; j = nodes[j].right)
                cover(nodes[j].column);
            if (search()) return true;
            for (int j = nodes[r].left; j != r; j = nodes[j].left)
                uncover(nodes[j].column);
            selected.pop_back();
        }
        uncover(c);
        return false;
    }

    int visited = 0;
    std::vector<int> selected;
  private:
    std::vector<Node> nodes;
    std::vector<int> counts;
    int budget;

    void cover(int c) {
        nodes[nodes[c].left].right = nodes[c].right;
        nodes[nodes[c].right].left = nodes[c].left;
        for (int i = nodes[c].down; i != c; i = nodes[i].down) {
            for (int j = nodes[i].right; j != i; j = nodes[j].right) {
                nodes[nodes[j].up].down = nodes[j].down;
                nodes[nodes[j].down].up = nodes[j].up;
                --counts[nodes[j].column];
            }
        }
    }

    void uncover(int c) {
        for (int i = nodes[c].up; i != c; i = nodes[i].up) {
            for (int j = nodes[i].left; j != i; j = nodes[j].left) {
                ++counts[nodes[j].column];
                nodes[nodes[j].down].up = j;
                nodes[nodes[j].up].down = j;
            }
        }
        nodes[nodes[c].right].left = c;
        nodes[nodes[c].left].right = c;
    }
};

int main(int argc, char **argv) {
    if (argc != 5) throw std::runtime_error("usage: PROGRAM ROWS FIRST LAST BUDGET");
    std::ifstream input(argv[1]);
    if (!input) throw std::runtime_error("missing rows file");
    int order, width, height;
    std::vector<Rectangle> rows;
    while (input >> order >> width >> height) {
        if (order < 2) throw std::runtime_error("singleton rectangle");
        std::vector<int> sides(order);
        for (auto &side : sides) {
            if (!(input >> side) || side <= 0) throw std::runtime_error("invalid side");
        }
        int maximum = *std::max_element(sides.begin(), sides.end());
        if (!rows.empty() && rows.back().maximum > maximum)
            throw std::runtime_error("rows must be sorted by their largest side");
        rows.push_back({width, height, maximum, std::move(sides)});
    }
    const int first = std::stoi(argv[2]), last = std::stoi(argv[3]), budget = std::stoi(argv[4]);
    if (first < 3 || last < first || budget < 1) throw std::runtime_error("invalid range or budget");
    for (int n = first; n <= last; ++n) {
        ExactCover cover(n, rows, budget);
        if (cover.search()) {
            std::cout << n << " cover " << cover.visited << '\n';
            for (int i : cover.selected) {
                const auto &r = rows[i];
                std::cout << r.sides.size() << ' ' << r.width << ' ' << r.height;
                for (int s : r.sides) std::cout << ' ' << s;
                std::cout << '\n';
            }
            return 0;
        }
        std::cout << n << (cover.visited > budget ? " budget " : " exhausted ")
                  << cover.visited << std::endl;
    }
}

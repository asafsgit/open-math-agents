#include <array>
#include <iostream>

using Polynomial = std::array<int, 9>;

int degree(const Polynomial& f) {
    for (int i = 8; i >= 0; --i) {
        if (f[i]) return i;
    }
    return -1;
}

Polynomial derivative(const Polynomial& f, int p) {
    Polynomial g{};
    for (int i = 1; i <= 8; ++i) g[i-1] = i*f[i] % p;
    return g;
}

int gcd_degree(Polynomial f, Polynomial g, int p,
               const std::array<int, 7>& inverse) {
    int d = degree(g);
    while (d >= 0) {
        for (int i = degree(f); i >= d; --i) {
            if (f[i] == 0) continue;
            const int mul = f[i]*inverse[g[d]] % p;
            for (int j = 0; j <= d; ++j)
                f[i-d+j] = (f[i-d+j] + p*p - mul*g[j]) % p;
        }
        std::swap(f, g);
        d = degree(g);
    }
    return degree(f);
}

int main() {
    for (int p : {5, 7}) {
        std::array<int, 7> inverse{};
        for (int i = 1; i < p; ++i)
            for (int j = 1; j < p; ++j)
                if (i*j%p == 1) inverse[i] = j;
        std::array<int, 4> counts{}, even_counts{};
        int choices = 1;
        for (int i = 2; i <= 7; ++i) choices *= p;
        for (int lead = 1; lead < p; ++lead) {
            for (int code = 0; code < choices; ++code) {
                Polynomial f{};
                f[8] = lead;
                int digits = code;
                for (int i = 2; i <= 7; ++i) {
                    f[i] = digits % p;
                    digits /= p;
                }
                const Polynomial df = derivative(f, p);
                if (gcd_degree(df, derivative(df,p), p,inverse) != 0
                    || gcd_degree(f, df, p,inverse) != 1) continue;
                std::array<int,7> fibers{};
                for (int v = 1; v < p; ++v) {
                    f[0] = p-v;
                    fibers[v] = gcd_degree(f,df,p,inverse);
                }
                for (int special = 0; special < 4; ++special) {
                    bool good = true;
                    for (int j = 0; j < 4; ++j)
                        if (j != special && fibers[(j-special+p)%p] != 2) good = false;
                    if (good) {
                        ++counts[special];
                        if (f[3]==0 && f[5]==0 && f[7]==0) ++even_counts[special];
                    }
                }
            }
        }
        std::cout << "p=" << p << " counts";
        for (int x : counts) std::cout << ' ' << x;
        std::cout << " even";
        for (int x : even_counts) std::cout << ' ' << x;
        std::cout << '\n';
    }
}

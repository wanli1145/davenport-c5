// Classify zero-sum multisets of lengths 19, 24, 29 over F_5^3 with
// no nonempty zero-sum of length <= 5. See README.md for completeness.
// c++ -std=c++17 -O3 scan.cpp -o scan
// ./scan 19 [--all]   (default skips the 6+6+7 partitions)
// ./scan 24
// ./scan 29
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace {
using Mask = __uint128_t;
constexpr Mask bit(int x) { return Mask(1) << x; }
constexpr Mask all = bit(125) - 1;
constexpr int group_size = 124 * 120 * 100; // GL_3(F_5)
int first(Mask v) {
    return uint64_t(v) ? __builtin_ctzll(uint64_t(v)) : 64 + __builtin_ctzll(uint64_t(v >> 64));
}
int pop(Mask v) {
    return __builtin_popcountll(uint64_t(v)) + __builtin_popcountll(uint64_t(v >> 64));
}

// Encode (x,y,z) as x + 5y + 25z. Rotate each digit separately.
struct Shift {
    Mask a, b, c;
    int x, y, z;
    Mask operator()(Mask v) const {
        v = ((v & a) << x) | ((v & ~a) >> (5 - x));
        v = ((v & b) << y) | ((v & ~b) >> (25 - y));
        return ((v & c) << z) | ((v & ~c) >> (125 - z));
    }
} sh[125];
int sum[125][125], diff[125][125], neg[125], mul[5][125], cross[125][125], dot[125][125];
void init() {
    Mask mx[5]{}, my[5]{}, mz[5]{};
    for (int i = 0; i < 125; ++i) {
        int x=i%5, y=(i/5)%5, z=i/25;
        for (int j = 0; j < 125; ++j) {
            int a=j%5, b=(j/5)%5, c=j/25;
            sum[i][j] = (x+a)%5 + 5*((y+b)%5) + 25*((z+c)%5);
            diff[i][j] = (x-a+5)%5 + 5*((y-b+5)%5) + 25*((z-c+5)%5);
            dot[i][j] = (x*a+y*b+z*c)%5;
            cross[i][j] = (y*c-z*b+20)%5 + 5*((z*a-x*c+20)%5) + 25*((x*b-y*a+20)%5);
        }
        for (int j = 0; j < 5; ++j) {
            mul[j][i] = x*j%5 + 5*(y*j%5) + 25*(z*j%5);
            if (x+j < 5) mx[j] |= bit(i);
            if (y+j < 5) my[j] |= bit(i);
            if (z+j < 5) mz[j] |= bit(i);
        }
        neg[i] = mul[4][i];
    }
    for (int i = 0; i < 125; ++i) {
        int x=i%5, y=(i/5)%5, z=i/25;
        sh[i] = {mx[x], my[y], mz[z], x, y*5, z*25};
        for (int j = 0; j < 125; ++j)
            if (sh[i](bit(j)) != bit(sum[i][j])) std::abort();
    }
}

// t[k] is the set of negatives of all sums of at most k current positions.
// Empty subsets are included. Adding c copies is legal iff for every
// j=1,...,c the element jx is absent from t[5-j].
struct DP {
    Mask t[5] = {1,1,1,1,1};
    bool can(int x, int c) const {
        for (int j = 1; j <= c; ++j)
            if (t[5-j] & bit(mul[j][x])) return false;
        return true;
    }
    DP add(int x, int c) const {
        DP next = *this;
        const auto &shift = sh[neg[x]];
        for (int j = 0; j < c; ++j) {
            next.t[4] |= shift(next.t[3]);
            next.t[3] |= shift(next.t[2]);
            next.t[2] |= shift(next.t[1]);
            next.t[1] |= bit(neg[x]);
        }
        return next;
    }
};

// All nonempty rank <= 2 examples have a linear image in the plane z=0
// containing 1. Enumerate in increasing order with repetitions, without
// any condition on total sum. Stop with an error on reaching length 13.
long long planar_nodes = 0;
int planar_max = 0;
void plane(const DP &dp, int len, int low) {
    ++planar_nodes;
    if (len >= 13) std::abort();
    planar_max = std::max(planar_max, len);
    for (int x = low; x < 25; ++x)
        if (dp.can(x, 1)) plane(dp.add(x, 1), len+1, x);
}

struct Stats {
    long long nodes = 0, leaves = 0, classes = 0, emitted = 0;
    long long predicted_leaves = 0, multisets = 0;
    void report(const char *label) const {
        if (leaves != predicted_leaves) std::abort();
        std::fprintf(stderr, "%s nodes %lld leaves %lld classes %lld out %lld "
                     "basis_check %lld multisets %lld\n", label, nodes, leaves, classes,
                     emitted, predicted_leaves, multisets);
    }
    void collect(const Stats &s) {
        nodes += s.nodes;
        leaves += s.leaves;
        classes += s.classes;
        emitted += s.emitted;
        predicted_leaves += s.predicted_leaves;
        multisets += s.multisets;
    }
} stats;

int n, a[29], m[29]; // a[0..2] are the chosen basis, m stores multiplicities.
bool output_all = false;
Mask allowed[5];

// Try every support basis with the same multiplicities as the chosen basis.
// For equal canonical codes count the stabilizer. Fractional orbit counts
// or a mismatch with the number of raw leaves cause an error.
bool canonical(int d) {
    constexpr int inv[5] = {0,1,3,2,4};
    int bases = 0, stabilizer = 0;
    for (int i = 0; i < d; ++i) if (m[i] == m[0])
    for (int j = 0; j < d; ++j) if (m[j] == m[1])
    for (int k = 0; k < d; ++k) if (m[k] == m[2]) {
        int det = dot[cross[a[i]][a[j]]][a[k]];
        if (!det) continue;
        ++bases;
        // Rows of the inverse of the matrix of basis columns.
        int x = mul[inv[det]][cross[a[j]][a[k]]];
        int y = mul[inv[det]][cross[a[k]][a[i]]];
        int z = mul[inv[det]][cross[a[i]][a[j]]];
        int w[29], len = 3;
        for (int p = 0; p < d; ++p) if (p != i && p != j && p != k) {
            int v = a[p];
            w[len++] = (4-m[p])*125 + dot[x][v] + 5*dot[y][v] + 25*dot[z][v];
        }
        std::sort(w+3, w+d);
        int p = 3;
        for (; p < d; ++p) {
            int current = (4-m[p])*125 + a[p];
            if (w[p] < current) return false;
            if (w[p] > current) break;
        }
        if (p == d) ++stabilizer;
    }
    if (!stabilizer || bases % stabilizer || group_size % stabilizer) std::abort();
    stats.predicted_leaves += bases / stabilizer;
    stats.multisets += group_size / stabilizer;
    return true;
}

// For length 19, find two disjoint 6-blocks. pre[i][k] lists sums of
// at most k positions from the first i. Equal positions are interchangeable.
int v19[19];
Mask pre[20][6];
bool disjoint(int i, int r, int goal, unsigned chosen) {
    if (r == 0) {
        if (goal != 0) std::abort();
        Mask t[6] = {1,1,1,1,1,1};
        for (int j = 0; j < 19; ++j) if (!(chosen & (1u << j))) {
            int x = v19[j];
            if (t[5] & bit(neg[x])) return true; // no shorter zero-sum exists
            for (int k = 5; k > 0; --k) t[k] |= sh[x](t[k-1]);
        }
        return false;
    }
    for (int j = i-1; j >= r-1; --j) {
        int g = diff[goal][v19[j]];
        if ((pre[j][r-1] & bit(g)) && disjoint(j, r-1, g, chosen | (1u << j)))
            return true;
        while (j > 0 && v19[j-1] == v19[j]) --j;
    }
    return false;
}
bool three(int d) {
    int len = 0;
    for (int i = 0; i < d; ++i)
        for (int j = 0; j < m[i]; ++j) v19[len++] = a[i];
    if (len != 19) std::abort();
    for (int k = 0; k <= 5; ++k) pre[0][k] = 1;
    for (int j = 0; j < 19; ++j) {
        pre[j+1][0] = 1;
        for (int k = 1; k <= 5; ++k) pre[j+1][k] = pre[j][k] | sh[v19[j]](pre[j][k-1]);
    }
    return disjoint(19, 6, 0, 0);
}

void leaf(int d) {
    ++stats.leaves;
    if (!canonical(d)) return;
    ++stats.classes;
    int u[29], len = 0, total = 0;
    Mask t[5] = {1,1,1,1,1};
    for (int i = 0; i < d; ++i) {
        int x = a[i];
        for (int j = 0; j < m[i]; ++j) {
            if (len >= n || (t[4] & bit(neg[x]))) std::abort();
            for (int k = 4; k > 0; --k) t[k] |= sh[x](t[k-1]);
            u[len++] = x;
            total = sum[total][x];
        }
    }
    if (len != n || total) std::abort();
    if (!output_all && n == 19 && three(d)) return;
    ++stats.emitted;
    std::sort(u, u+len);
    for (int j = 0; j < len; ++j) std::printf("%d%c", u[j], j+1 == len ? '\n' : ' ');
}

// Remaining r positions must sum to goal. New distinct elements are sorted
// by decreasing multiplicity then increasing code. For multiplicity cap,
// the next code must be >= low. Lower multiplicities reset this bound.
void dfs(const DP &dp, int d, int r, int goal, int cap, int low, Mask freev) {
    ++stats.nodes;
    freev &= ~dp.t[4];
    if (r == 1) {
        if ((cap > 1 || goal >= low) && (freev & bit(goal))) {
            a[d] = goal;
            m[d] = 1;
            leaf(d+1);
        }
        return;
    }
    // Sum capacities of unused elements, ignoring new conflicts between them.
    int capacity = pop(freev & allowed[cap] & (all << low));
    for (int h = 1; h < cap; ++h) capacity += pop(freev & allowed[h]);
    if (capacity < r) return;
    for (int k = std::min(cap, r); k >= 1; --k) {
        Mask rest = freev & allowed[k] & (all << (k == cap ? low : 1));
        if (k == 1) {
            // From now on only singletons are allowed, in increasing order.
            while (pop(rest) >= r) {
                int x = first(rest);
                rest &= rest-1;
                a[d] = x;
                m[d] = 1;
                dfs(dp.add(x, 1), d+1, r-1, diff[goal][x], 1, 1, rest);
            }
        } else {
            while (rest) {
                int x = first(rest);
                rest &= rest-1;
                if (!dp.can(x, k)) continue;
                a[d] = x;
                m[d] = k;
                int g = diff[goal][mul[k][x]];
                if (k == r) {
                    if (!g) leaf(d+1);
                } else {
                    dfs(dp.add(x, k), d+1, r-k, g, k, x+1, freev ^ bit(x));
                }
            }
        }
    }
}
} // namespace

int main(int argc, char **argv) {
    if ((argc != 2 && argc != 3) ||
        (std::strcmp(argv[1], "19") && std::strcmp(argv[1], "24") && std::strcmp(argv[1], "29")) ||
        (argc == 3 && std::strcmp(argv[2], "--all"))) {
        std::fprintf(stderr, "usage: scan {19|24|29} [--all]\n");
        return 2;
    }
    n = std::atoi(argv[1]);
    output_all = argc == 3;
    init();
    plane(DP().add(1, 1), 1, 1);
    std::fprintf(stderr, "length %d planar_nodes %lld planar_max %d\n", n, planar_nodes, planar_max);
    Stats total;
    a[0] = 1;
    a[1] = 5;
    a[2] = 25;
    for (int i = 4; i; --i) for (int j = i; j; --j) for (int k = j; k; --k) {
        stats = {};
        m[0] = i;
        m[1] = j;
        m[2] = k;
        // Multiplicity upper bound i on the first axis, j on the rest
        // of the first plane, k outside the plane.
        for (int h = 1; h <= 4; ++h)
            allowed[h] = h <= k ? all : h <= j ? bit(25)-1 : h <= i ? bit(5)-1 : 0;
        DP dp = DP().add(1, i).add(5, j).add(25, k);
        dfs(dp, 3, n-i-j-k, neg[i+5*j+25*k], i, 1, all ^ bit(1) ^ bit(5) ^ bit(25));
        char tag[4] = {char('0'+i), char('0'+j), char('0'+k), 0};
        stats.report(tag);
        total.collect(stats);
    }
    total.report("total");
    return std::fflush(stdout) || std::ferror(stdout) ? 1 : 0;
}

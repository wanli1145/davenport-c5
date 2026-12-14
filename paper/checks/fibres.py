"""Check all two extra terms at modulus 6, and higher-degree examples.
Enumerate position masks and add integer moments including the empty set.
"""
from itertools import combinations, product
from math import prod


def check(moduli, directions, orders, t, extras):
    points = list(product(*(range(n) for n in moduli)))
    groups = sum(orders)-len(orders)
    tests = [J for r in range(t+1)
             for J in combinations(range(groups+t+1), r)]
    buckets = {x: [] for x in points}
    for counts in product(*(range(n) for n in orders)):
        mask, start = 0, 0
        for count, n in zip(counts, orders):
            mask |= ((1 << count)-1) << start
            start += n-1
        want = tuple(-sum(k*v[j] for k,v in zip(counts,directions)) % m
                     for j,m in enumerate(moduli))
        buckets[want].append(mask)
    assert all(len(row)*len(points)==prod(orders) for row in buckets.values())
    position_sums = {}
    for want, masks in buckets.items():
        for J in tests:
            low = sum(1 << i for i in J if i < groups)
            position_sums[want,low] = sum(u & low == low for u in masks)
    queries = []
    for J in tests:
        low = sum(1 << i for i in J if i < groups)
        high = sum(1 << (i-groups) for i in J if i >= groups)
        queries.append((low, [(s, (-1)**s.bit_count()) for s in range(1 << (t+1))
                              if s & high == high]))
    count = 0
    for a in (product(points, repeat=t+1) if extras is None else extras):
        targets = [tuple(sum(x[i] for j,x in enumerate(a) if s >> j & 1) % m
                         for i,m in enumerate(moduli)) for s in range(1 << (t+1))]
        for low, terms in queries:
            assert sum(sign * position_sums[targets[s],low] for s,sign in terms)==0
        count += 1
    print('fibre test', moduli, 'degree', t, 'choices', count,
          'moments', count*len(tests), 'OK')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Do not run with -O')
    check((6,6,6), [(1,0,0),(0,1,0),(0,0,1),(1,1,1)], (6,)*4, 1, None)
    check((4,), [(1,)]*3, (4,)*3, 2, None)
    check((2,3), [(1,0)]*3+[(0,1)]*3, (2,)*3+(3,)*3, 2, None)

"""Exhaustive small-case checks via GF(2) elimination, without a lifting argument."""
from itertools import combinations, combinations_with_replacement
from math import comb


def projections(length, t):
    # Bit s indexes the subset with mask s.
    all_bits = (1 << (1 << length))-1
    masks = []
    for j in range(length):
        span = 1 << j
        masks.append((all_bits // ((1 << span)+1)) << span)
    for d in range(1,t+1):
        for group in combinations(masks,d):
            bits = all_bits
            for mask in group:
                bits &= mask
            yield bits


def separator(word, n, columns):
    # Set of nonempty zero sums, represented by a bit vector.
    by_sum = [1]+[0]*(n-1)
    for j, value in enumerate(word):
        by_sum = [x | (by_sum[(i-value)%n] << (1 << j))
                  for i,x in enumerate(by_sum)]
    target = valid = by_sum[0] ^ 1
    # A separator exists iff the constant one is in the span of
    # the positive-degree monomials on these nonempty zero sums.
    basis = {}
    for col in columns:
        x = col & valid
        while x:
            pivot = x.bit_length()
            if pivot not in basis:
                basis[pivot] = x
                break
            x ^= basis[pivot]
    while target:
        pivot = target.bit_length()
        if pivot not in basis:
            return False
        target ^= basis[pivot]
    return True


def check(n, t):
    h, r = divmod(t, 2)
    length = n*(h+1)+r
    columns = tuple(projections(length, t))
    count = 0
    for word in combinations_with_replacement(range(n),length):
        if separator(word,n,columns):
            raise AssertionError((n,t,word))
        count += 1
    lower = (1,)*(n*(h+1)-1)+(0,)*r
    if count != comb(n+length-1,length) or not separator(lower,n,tuple(projections(length-1,t))):
        raise AssertionError((n,t,'lower or count'))
    print('cyclic', n, 'degree', t, 'threshold', length, 'multisets', count, 'lower OK', flush=True)


if __name__ == '__main__':
    for t in range(4):
        check(6,t)
    check(10,1)

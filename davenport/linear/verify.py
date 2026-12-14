#!/usr/bin/env python3
"""Check integer identities independently from cover.cpp. Python 3.10+, no dependencies."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations, zip_longest
from pathlib import Path

ROOT = Path(__file__).resolve().parent
EXPECTED = {19: 101822, 24: 5764, 29: 3}


def require(value, why):
    if not value:
        raise ValueError(why)


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def zero(seq, mask):
    return all(sum(seq[i] // q for i in indices(mask)) % 5 == 0 for q in (1, 5, 25))


def parse(seq, blocks):
    """Check the short certificate before constructing any weights."""
    n = len(seq)
    t = (n-14)//5
    whole = (1 << n)-1
    require(n in EXPECTED and all(0 < x < 125 for x in seq), 'bad S')
    require(zero(seq, whole), 'S is not zero-sum')
    for b in blocks:
        require(0 < b < whole and zero(seq, b), 'bad zero-sum block')
    free, cover = blocks[:t-1], blocks[t-1:]
    rest = whole
    for b in free:
        require(b & rest == b, 'removed blocks overlap')
        rest ^= b
    r = len(cover)//2
    require(r in (1, 2, 3) and len(cover) == 2*r+1, 'bad cover size')
    for b in cover:
        require(b & rest == b and b != rest, 'not proper in residual S')
    for i in indices(rest):
        require(sum((b >> i) & 1 for b in cover) == r, 'wrong multiplicity')
    return t, whole, free, rest, cover


def weights(parsed, j):
    """Give a signed list for the original sequence minus its j-th entry."""
    t, whole, free, rest, cover = parsed
    # Delete one position within the residual S. Positive blocks avoid it.
    bit = (1 << j) if (1 << j) & rest else (rest & -rest)
    terms = [(b, 1) if not b & bit else (rest ^ b, -1) for b in cover]
    # Include each removed block once and subtract the unions.
    for a in free:
        terms = terms + [(a, 1)] + [(b | a, -w) for b, w in terms]
    # If the requested deletion was in a removed block, change the deletion.
    return [(whole ^ b, (-1)**t * w) if b & (1 << j) else (b, w) for b, w in terms]


def moments(seq, t, j, terms, known):
    """Direct signed sums for the actual positional monomials, including repeats of values."""
    require(sum(w for _, w in terms) == 1, 'bad total weight')
    sums = {}
    for mask, weight in terms:
        require(0 < mask < (1 << len(seq)) and not mask & (1 << j), 'bad support')
        if mask not in known:
            require(zero(seq, mask), 'column not zero-sum')
            positions = list(indices(mask))
            known[mask] = [J for k in range(1, t+1) for J in combinations(positions, k)]
        for J in known[mask]:
            sums[J] = sums.get(J, 0) + weight
    require(not any(sums.values()), 'nonzero moment')


def run(n, full, show):
    hist, removed = Counter(), Counter()
    checks = 0
    with (ROOT.parent / 'enumeration' / f'S{n}.txt').open() as data, (ROOT / f'S{n}.cert').open() as cert:
        for line, (s, c) in enumerate(zip_longest(data, cert), 1):
            try:
                require(s is not None and c is not None, 'line count mismatch')
                if show and show[1] != line:
                    continue
                seq = list(map(int, s.split()))
                require(len(seq) == n, 'wrong length')
                parsed = parse(seq, list(map(int, c.split())))
                t, whole, free, rest, cover = parsed
                hist[len(cover)] += 1
                removed[tuple(sorted(a.bit_count() for a in free))] += 1
                if full or show:
                    known = {}
                    for j in ([show[2]] if show else range(n)):
                        require(0 <= j < n, 'deletion index out of range')
                        terms = weights(parsed, j)
                        moments(seq, t, j, terms, known)
                        checks += 1
                        if show:
                            print(f'S = {seq}\nomit index {j}, value {seq[j]}')
                            for b, w in terms:
                                print(f'{w:+d}', *indices(b))
                            return
            except Exception as exc:
                raise ValueError(f'S{n}, line {line}, {exc}') from exc
    require(not show, 'line out of range')
    require(hist.total() == EXPECTED[n], 'unexpected number of records')
    print(f'S{n} count={hist.total()} cover_sizes={dict(sorted(hist.items()))} '
          f'removed_sizes={dict(sorted(removed.items()))} direct_checks={checks}', flush=True)


if __name__ == '__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('--full', action='store_true', help='expand and check every integer moment for all deletions')
    p.add_argument('--show', nargs=3, type=int, metavar=('N', 'LINE', 'INDEX'),
                   help='check and display weights for one input line (1-based) and deletion index (0-based)')
    args = p.parse_args()
    for n in ([args.show[0]] if args.show else EXPECTED):
        run(n, args.full, args.show)

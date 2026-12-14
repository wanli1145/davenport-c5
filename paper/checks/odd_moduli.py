"""Exact signed subset sums for the article's examples. Python 3, no packages."""
from itertools import combinations, product
from math import gcd

def check(m,t):
    dirs=[(1,0,0),(0,1,0),(0,0,1),(1,1,1)]
    extra=[(0,1,1),(1,0,1),(1,1,0)]
    if t==2:
        dirs.append((1,2,3))
        extra=[(0,1,-2),(1,0,1),(1,0,2),(1,3,4)]
    S=[v+(b,) for v in dirs for b in range(1,m)]
    S.extend(v+(b,) for v,b in zip(extra,[0]*t+[1,3]))
    n=len(S)
    assert tuple(sum(col)%m for col in zip(*S))==(0,0,0,4)
    if m==9:
        def g(a):
            return {2:1,7:1,4:1,5:1,1:-2,8:-2}.get(a%9,0)
    else:
        assert all(m%j for j in range(2,m))
        def g(a):return 1-m*(a%m==0)
    assert g(4)==g(2)==1
    assert all(g(x)==g(-x) for x in range(m))
    for ell in range(2,m+1):
        if m%ell or any(ell%i==0 for i in range(2,ell)):continue
        assert all(sum(g(x+j*(m//ell)) for j in range(ell))==0 for x in range(m))
    counts=[sum((sum(x*y for x,y in zip(f,v))-v[3])%m==0 for v in S)
            for f in product(range(m),repeat=3)]
    assert counts[0]==t and min(counts[1:])>=t+1
    # Short zero-sum exclusion by direct dynamic programming on positions.
    reach=[set() for _ in range(m+1)]
    reach[0].add((0,0,0))
    for v in S:
        for size in range(m,0,-1):
            reach[size].update(tuple((x+y)%m for x,y in zip(u,v)) for u in reach[size-1])
            assert (0,0,0) not in reach[size]
    # Independently recompute Lambda(x_J) including the empty and full sets.
    dim=m**4
    perms=[[sum(((a+b)%m)*m**j for j,(a,b) in enumerate(zip(state[::-1],v[::-1])))
            for state in product(range(m),repeat=4)] for v in S]
    total=0
    for order in range(t+1):
        for J in combinations(range(n),order):
            dp=[0]*dim
            dp[0]=1
            for i,perm in enumerate(perms):
                old=dp
                dp=[0]*dim if i in J else old.copy()
                for k,val in enumerate(old):
                    if val:dp[perm[k]]-=val
            assert sum(dp[b]*g(4-2*b) for b in range(m))==0
            total+=1
    print(f'm={m} t={t} n={n} min_nonzero={min(counts[1:])} short_free=True moments={total} OK',flush=True)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Do not run with -O')
    for pair in [(7,2),(9,1),(13,1)]:check(*pair)

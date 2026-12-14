"""Exact sanity checks on the upper witness and all lower-bound mass identities."""
from math import comb
from collections import defaultdict
from itertools import combinations

def trial(m,t):
    e=[tuple(int(i==j) for i in range(3)) for j in range(3)]
    g=(1,1,1)
    f=[tuple(1-y for y in x) for x in e]
    S=sum(([x]*(m-1) for x in e+[g]),[])+f
    E=[set(range(i*(m-1),(i+1)*(m-1))) for i in range(4)]
    F=list(range(4*(m-1),4*(m-1)+3))
    rows=[(E[(i+1)%3]|E[(i+2)%3]|{F[i]}) for i in range(3)]
    rows += [E[3]|{min(E[i]),F[i]} for i in range(3)]
    rows += [set(F).union(*(v-{min(v)} for v in E[:3]))]
    omit=min(E[3]); whole=set(range(len(S)))
    B=[(whole-r,-1) if omit in r else (r,1) for r in rows]
    for _ in range(1,t):
        A=set(range(len(S),len(S)+m)); S += [e[0]]*m
        B=B+[(A,1)]+[(A|b,-w) for b,w in B]
    assert len(S)-1==(t+3)*m-2 and all(omit not in b and b for b,w in B)
    B.append((set(),-1))
    assert len(B)==len(set(tuple(sorted(b)) for b,w in B))==2**(t+2)
    cells=defaultdict(int); moments=defaultdict(int)
    for b,w in B:
        sums=[sum(S[i][k] for i in b) for k in range(3)]
        assert not any(a%m for a in sums)
        j,u,v=[x//m for x in sums]; cells[j,u,v]+=(-1)**j*w
        for r in range(t+1):
            for z in combinations(sorted(b),r): moments[z]+=w
    assert not any(moments.values())
    for j in range(t+1):
        b=comb(t,j); c=comb(t-1,j-1) if j else 0
        assert [cells[j,u,v] for u,v in [(1,1),(1,0),(0,1),(0,0)]]==[b+c,-c,-c,c-b]
if __name__=='__main__':
    if not __debug__: raise RuntimeError("Do not run with -O")
    for m in range(2,8):
        for t in range(1,5):trial(m,t)
    print('24 exact checks passed, 2<=m<=7, 1<=t<=4')

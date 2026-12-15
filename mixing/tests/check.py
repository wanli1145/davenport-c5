"""Exact tests of block rounding, interval endpoints and grids.
No search over free lists is made. Standard library only."""
from fractions import Fraction as Q
from itertools import product
from random import Random
import json
if not __debug__: raise RuntimeError('Run with assertions enabled')
rng=Random(271828)
zero=(0,0,0)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,q): return tuple(x*q for x in a)
def sub(a,b): return add(a,mul(b,-1))
def norm(a): return sum(map(abs,a))
def vecsum(V):
    s=zero
    for v in V: s=add(s,v)
    return s
def dot(a,b): return sum(x*y for x,y in zip(a,b))

def dependence(vectors):
    A=[list(map(Q,row)) for row in zip(*vectors)]
    i=0
    piv=[]
    for j in range(4):
        t=next((r for r in range(i,3) if A[r][j]),None)
        if t is None: continue
        A[t],A[i]=A[i],A[t]
        A[i]=mul(A[i],1/A[i][j])
        for r in range(3):
            if i!=r: A[r]=sub(A[r],mul(A[i],A[r][j]))
        piv.append(j)
        i+=1
    free=next(j for j in range(4) if j not in piv)
    v=[Q(0)]*4
    v[free]=Q(1)
    for i,j in enumerate(piv):v[j]=-A[i][free]
    assert vecsum(mul(b,x) for b,x in zip(vectors,v))==zero
    return v

def test(V,mod,alpha,f,stats):
    # Signed changes encode the symmetric difference between two selections.
    def res(s): return tuple(x%m for x,m in zip(s,mod))
    g=mod[0]*mod[1]*mod[2]
    assert res(vecsum(V))==zero
    pending=list(range(len(V)))
    blocks=[]
    while pending:
        seen={zero:0}
        v=zero
        for i,j in enumerate(pending[:g],1):
            v=res(add(v,V[j]))
            if v in seen:
                k=seen[v]
                blocks.append(pending[k:i])
                del pending[k:i]
                break
            seen[v]=i
        else: raise AssertionError('block construction failed')
    assert sorted(i for b in blocks for i in b)==list(range(len(V)))
    B=[vecsum(V[i] for i in block) for block in blocks]
    assert all(1<=len(block)<=g for block in blocks) and all(res(b)==zero for b in B)
    x=[alpha]*len(B)
    target=mul(vecsum(V),alpha)
    while True:
        I=[i for i,q in enumerate(x) if 0<q<1]
        if len(I)<=3:break
        I=I[:4]
        d=dependence([B[i] for i in I])
        step=min(((1-x[i])/v if v>0 else -x[i]/v) for i,v in zip(I,d) if v)
        for i,v in zip(I,d): x[i]+=step*v
        assert all(0<=q<=1 for q in x)
        stats['dependence_steps']+=1
    assert vecsum(mul(b,q) for b,q in zip(B,x))==target
    stats['fractional_blocks'][len(I)]+=1
    for i in I:x[i]=int(dot(f,B[i])>=0)
    chosen=[i for block,q in zip(blocks,x) if q for i in block]
    s=vecsum(V[j] for j in chosen)
    e=sub(s,target)
    assert res(s)==zero and norm(e)<=3*g*max(map(norm,V)) and dot(f,e)>=0
    if dot(f,e)>0:stats['strict_sign']+=1
    stats['mixes']+=1

stats=dict(mixes=0,dependence_steps=0,fractional_blocks=[0]*4,strict_sign=0,
           interval_cases=0,sharp_failure=None,axis_grids=0)
for mod in ((1,1,1),(2,1,1),(2,3,1),(2,2,2),(3,2,2)):
    for _ in range(65):
        V=[tuple(rng.randint(-5,5) for j in range(3)) for i in range(rng.randint(10,39))]
        V.append(tuple((-x)%m for x,m in zip(vecsum(V),mod)))
        f=tuple(rng.randint(-3,3) for _ in range(3))
        for a in (Q(1,2),Q(2,7),Q(5,6)):
            for sign in [-1,1]:test(V,mod,a,mul(f,sign),stats)
for n in range(101):
    for x,e in product(range(n+1),range(-(n//2),n//2+1)):
        if (2*x<=n and e<=0) or (2*x>n and e>=0):
            assert 0<=x-e<=n
            stats['interval_cases']+=1
n,x,e=10,5,-6
assert 2*x<=n and e<=0 and x-e>n
stats['sharp_failure']=[n,x,e,x-e]
for p in (101,503,1009,2003,4001,8009):
    for r in range(1,p.bit_length()):
        X=[0]
        for k in range(1,r+1):X.append(X[-1]+(p>>k))
        assert len(set(product(X,X)))==(r+1)**2
        stats['axis_grids']+=1
print(json.dumps(stats,sort_keys=True,indent=2))


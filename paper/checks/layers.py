"""Check the degree of exact layer averages in the compression lemma.
Uses Newton interpolation on the surviving cube for an independent degree test.
"""
from math import comb
from itertools import product

def check(p,q,m):
    n=q*m
    N=n+q-1
    def mean(j,a):
        return (comb(N-j,a-j) if a>=j else 0)*pow(comb(N,a),-1,p)%p
    for j in range(N+1):
        vals=[(mean(j,k)-mean(j,n+k))%p for k in range(q)]
        if j<q and any(vals):raise AssertionError((p,q,m,j,'low'))
        if j>=q:
            d=j%q
            exact=[-comb(k,d)*pow(comb(q-1,d),-1,p)%p for k in range(q)]
            if vals!=exact:raise AssertionError((p,q,m,j,'all'))
        # coefficient of e_i in a symmetric Boolean function is Delta^i f(0)
        for i in range(q):
            if i>j-q and vals[0]:raise AssertionError((p,q,m,j,i,'degree'))
            vals=[(b-a)%p for a,b in zip(vals,vals[1:])]
    return (N+1)*q

cases=[(p,p**a,m) for p,a,m in product((2,3,5,7,11,13),(0,1,2,3),range(1,12)) if p**a<=32]
print('Cases, including some q smaller than the p-part of n:',len(cases))
print('Exact layer comparisons:',sum(check(*args) for args in cases))
print('PASS')

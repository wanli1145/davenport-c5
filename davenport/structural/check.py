"""Independent exact check of the affine-cover certificates. Requires Python 3."""
from itertools import product, zip_longest
from pathlib import Path
from hashlib import sha256

here = Path(__file__).resolve().parent
F = range(5)

def require(condition, *message):
    if not condition:
        raise ValueError(*message)

def coordinates(x):
    return (x%5, x//5%5, x//25)

# Each byte stores the contribution of a position to the cover of one point.
# Their sum has no carries, since at most 29 bytes in [0,1] are added per point.
def counter(x, b, residues):
    a,c,d = coordinates(x)
    return int.from_bytes(bytes((a*i+c*j+d*k-b)%5 in residues
                       for i,j,k in product(F,repeat=3)), 'little')

zeros = {(x,b):counter(x,b,{0}) for x in range(125) for b in F}
units = {(x,b):counter(x,b,{1,4}) for x in range(125) for b in F}

def verify(n):
    t=(n-14)//5
    seq=here.parent/'enumeration'/f'S{n}.txt'
    cert=here/f'C{n}.txt'
    for path in [seq,cert]:
        print(path.name, sha256(path.read_bytes()).hexdigest())
    total=weak=points=0
    with seq.open() as src,cert.open() as off:
        for raw,line in zip_longest(src,off):
            total+=1
            require(raw is not None and line is not None,n,total,'file lengths')
            v=list(map(int,raw.split()))
            b=list(map(int,line.strip()))
            require(len(v)==len(b)==n and all(0<x<125 for x in v),n,total,'size or data')
            require(all(sum(axis)%5==0 for axis in zip(*map(coordinates,v))),n,total,'total vector')
            require(all(y in F for y in b) and sum(b)%5!=0,n,total,'offsets')
            a=sum(zeros[pair] for pair in zip(v,b)).to_bytes(125,'little')
            if min(a)>t: continue
            require(min(a)==t,n,total,'insufficient cover')
            weak+=1
            c=sum(units[pair] for pair in zip(v,b)).to_bytes(125,'little')
            for j,num in enumerate(a):
                if num==t:
                    require(2*c[j]==n-t and c[j]%2==1,n,total,j,'unbalanced')
                    points+=1
    require(total>0,n,'empty input')
    print(f'n={n}, t={t}, rows={total}, strict={total-weak}, balanced={weak}, balanced_points={points}')

if __name__=='__main__':
    for n in (19,24,29):
        verify(n)

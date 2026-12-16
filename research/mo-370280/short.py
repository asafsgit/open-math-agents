from math import gcd
from sympy import primerange
B=512
T=[(1,0),(1,1)]
while len(T)<=B:
    u,v=T[-1]
    a,b=T[-2]
    T.append((2*u+6*v-a,2*u+2*v-b))
P=list(primerange(2,15001))
M=1
for p in P:M*=p
hits=[]
for i,(a,b) in enumerate(T):
    for j,(u,v) in enumerate(T[:i+1]):
        if i==j:continue
        g=gcd(a-u,b+v)
        assert g
        while (d:=gcd(g,M))>1:g//=d
        if g>1:hits.append((i,j,g))
from sympy import factorint
def check(g):
    assert 0<g<2**64
    for p in factorint(g):
        assert p<=15000 or p%12 in (1,11), p
for i,j,g in hits: check(g)
print('off diagonal', B*(B+1)//2, len(hits))
for i in range(1,19): check(T[i][1])
print('diagonal 1..18')

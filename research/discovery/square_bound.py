"""Exact trial division for H2 and rational checks of constants. Python 3.9+."""
from fractions import Fraction as F
from math import isqrt, gcd
B=90000
N=40*B
s=bytearray(b'\1')*(N+1)
s[:2]=bytes(2)
for d in range(2,isqrt(N)+1):
    if s[d]: s[d*d::d]=bytes((N-d*d)//d+1)
P=[p for p in range(2,B+1) if s[p]]
R=[r for r in range(59,N+1,30) if s[r]]
def pair(p):
    seen={}
    for r in R:
        if r>=p*p: break
        if (-r)%p in seen: return (seen[-r%p],r)
        seen[r%p]=r
def prime(n):
    assert n < B*B
    return n>=2 and all(n%d for d in P if d*d<=n)
terms=[1,2]
for t in range(3,60):
    if all(gcd(t,a+b)==1 for a in terms for b in terms if a<b): terms.append(t)
cases=0
miss=[]
last=0
for p in P:
    if p in [3,5]:
        assert p not in terms
        continue
    if not prime(p*p+4): continue
    cases+=1
    ab=pair(p)
    if not ab:
        miss.append(p)
        ab=next((a,b) for a in terms for b in terms if a<b<p*p and (a+b)%p==0)
    else:
        assert all(r>=59 and r%30==29 and s[r] for r in ab)
    a,b=ab
    assert a<b<p*p and (a+b)%p==0
    last=max(last,b)
print('Eligible primes below',B,'=',cases,'prefix needed',miss,'largest witness',last)
# e<3 and 3^20 < B^2, so log x>20. log 29<4.
assert 3**20<B**2 and B**2>=8*10**9
c=F(1,8)-F(1,160*20)-F(4,B*B)
C=10*F(B+1,B-1)/c
assert C<81
print('Upper bound coefficient',C,'< 81')

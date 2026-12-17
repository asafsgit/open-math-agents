from short import T, B, factorint
from math import prod
from sympy import isprime
def trace(n,m):
    def mul2(x,y):
        a,b=x
        d,e=y
        return (2*(a*d+3*b*e)%m,2*(a*e+b*d)%m)
    x,y=(1,0),(1,1)
    for bit in bin(n)[2:]:
        u,v=mul2(x,y)
        mid=((u-1)%m,(v-1)%m)
        z=x if bit=='0' else y
        u,v=mul2(z,z)
        even=((u-1)%m,v)
        x,y=(even,mid) if bit=='0' else (mid,even)
    return x
for i,t in enumerate(T):
    assert trace(i,1009)==tuple(x%1009 for x in t)
counts=[0]*5
from functools import cache
from math import gcd
@cache
def certify(n):
    if n<2**64:
        assert isprime(n)
        return
    f=factorint(n-1)
    assert prod(p**e for p,e in f.items())==n-1
    for p in f:
        certify(p)
        assert any(pow(a,n-1,n)==1 and gcd(pow(a,(n-1)//p,n)-1,n)==1
                   for a in range(2,1000))
for b in range(19,65):
    h=T[b][1]
    f=factorint(h)
    assert prod(p**e for p,e in f.items())==h
    for r in f:
        certify(r)
        if r<=15000 or r%12 not in (5,7):continue
        counts[0]+=1
        for a in range(1,B+1):
            for e in (-1,1):
                for d in (-1,1):
                    k=a*e+b*d
                    if abs(k)>B-a or (b*r+k)%a:continue
                    q=(b*r+k)//a
                    if q<=15000 or q%12!=1:continue
                    counts[1]+=1
                    if q<2**64 and not isprime(q):continue
                    counts[2]+=1
                    counts[4]+=int(trace(r,q)==(1,q-1))
                    if trace(q,r)!=(1,1):continue
                    counts[3]+=1
                    print(b,a,r,q,trace(r,q),isprime(q))
                    assert trace(r,q)!=(1,q-1)
print(counts)
r,q=5742722759551,367534256611201
certify(r)
certify(q)
assert abs(q-64*r)<=511
assert trace(r*q,r)==(1,r-1)
assert trace(r*q,q)!=(1,q-1)
print(q-64*r,r*q,trace(r*q,q))

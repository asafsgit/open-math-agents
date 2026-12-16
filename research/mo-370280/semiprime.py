from math import prod
from sympy import isprime
from math import gcd
from sympy import primerange, factorint
def T(n,c):
    def dbl(x,y):
        a,b=x
        d,e=y
        return (2*(a*d+c*b*e),2*(a*e+b*d))
    x,y=(1,0),(1,1)
    for bit in bin(n)[2:]:
        a,b=dbl(x,y)
        mid=(a-1,b-1)
        z=x if bit=='0' else y
        a,b=dbl(z,z)
        even=(a-1,b)
        x,y=(even,mid) if bit=='0' else (mid,even)
    return x
for c in (3,5,7,11,13):
    count=nontrivial=0
    for p in primerange(3,15001):
        if c==p:continue
        s=1 if pow(c,(p-1)//2,p)==1 else -1
        if s==1 and (p%4!=1 or pow(4-c,(p-1)//2,p)!=1):continue
        count+=1
        a,b=T(p,c)
        g=gcd(a-1,b-s)
        assert g and g%p==0
        factors=factorint(g)
        assert all(q<2**64 and isprime(q) for q in factors) and prod(q**e for q,e in factors.items())==g
        for q in factors:
            if q<=p or q==c:continue
            nontrivial+=1
            if pow(c,(q-1)//2,q)!=(-s)%q:continue
            if s<0 and (q%4!=1 or pow(4-c,(q-1)//2,q)!=1):continue
            u,v=T(q,c)
            print('check',p,q,c,(u-1)%p,(v+s)%p)
            assert (u-1)%p or (v+s)%p
    print(c,count,nontrivial)

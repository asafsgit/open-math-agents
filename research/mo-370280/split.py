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
from short import hits
targets={q for i,j,g in hits for q in factorint(g) if q%12==1}
tested=set()
for i,j,g in hits:
    for q in factorint(g):
        if q not in targets:continue
        for b,l in [(i,j),(j,i)]:
            if b<=64:continue
            for delta in (-1,1):
                for k in (b,-b):
                    for sign in (-1,1):
                        num=k+sign*l
                        if num%(2*delta):continue
                        a=num//(2*delta)
                        h=k-a*delta
                        if not (1<=a<=512 and abs(h)<=512-a):continue
                        assert abs(a*delta-h)==l and abs(-a*delta-h)==b
                        if (a*q-h)%b:continue
                        r=(a*q-h)//b
                        if r<=15000 or r%12 not in (5,7) or not isprime(r):continue
                        tested.add((q,r))
                        assert trace(r,q)!=(1,q-1) or trace(q,r)!=(1,1)
print(sorted(targets),sorted(tested))
# Independent linear recurrence for the remaining pairs.
def linear(n,p):
    x,y=(1,0),(1,1)
    for _ in range(1,n):
        u,v=y
        x,y=y,((2*u+6*v-x[0])%p,(2*u+2*v-x[1])%p)
    return y
for q,r in sorted(tested):
    assert linear(r,q)==trace(r,q)
    assert linear(q,r)==trace(q,r)
    print(q,r,linear(r,q),linear(q,r))

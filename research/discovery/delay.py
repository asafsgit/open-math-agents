from collections import Counter
from math import isqrt
B=10000
primes=[p for p in range(2,B+1) if all(p%d for d in range(2,isqrt(p)+1))]
todo=set(primes)
F,M=0,1
for r in primes:
    if r in (2,5):continue
    buckets=Counter((-p*pow(10,-len(str(p)),r))%r for p in sorted(todo))
    if not buckets:break
    a=min(buckets,key=lambda a:(-buckets[a],a))
    F+=M*((a-F)*pow(M,-1,r)%r)
    M*=r
    todo={p for p in todo if (F*10**len(str(p))+p)%r}
assert not todo and F>B
assert all(any((F*10**len(str(p))+p)%r==0 for r in primes if M%r==0) for p in primes)
print(B,len(primes),len(str(F)),len(str(M)),sum(M%r==0 for r in primes))

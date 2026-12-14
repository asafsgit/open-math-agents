"""Candidate feasibility only. Independent of any OEIS sequence table."""
from math import isqrt
N=10000
a=bytearray([1])*(N*N+5)
a[:2]=b'\0\0'
for d in range(2,isqrt(len(a)-1)+1):
    if a[d]:
        a[d*d::d]=bytes(len(a[d*d::d]))
R=[i for i in range(59,100*N,30) if a[i]]
assert all((r-2)%3==0 and (r-4)%5==0 and r-4>25 for r in R)
def witness(p):
    seen={}
    for r in R:
        if r>=p*p:break
        if (-r)%p in seen:return seen[(-r)%p],r
        seen[r%p]=r
ps=[p for p in range(7,N+1) if a[p] and a[p*p+4]]
found={p:witness(p) for p in ps}
for p,pair in found.items():
    if pair:
        x,y=pair
        assert x<y<p*p and (x+y)%p==0
print('tested',len(ps),'missing',[p for p in ps if not found[p]])
print('first examples',[(p,found[p]) for p in ps if found[p]][:4])
# Direct greedy prefix for p = 7. Once a candidate fails, the blocking pair persists.
from math import gcd
terms=[1,2]
for n in range(3,14):
    if all(gcd(n,x+y)==1 for x in terms for y in terms if x<y): terms.append(n)
assert terms==[1,2,4,7,13] and (1+13)%7==0
assert [p for p in ps if not found[p]]==[7]
print('p=7 prefix',terms,'pair 1,13')

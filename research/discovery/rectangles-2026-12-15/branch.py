from replay import *
F.append([128,127,121,116,109,104,97,91,87,82,77,73,69,66,63,60,58,55,53,51,49,47,45,43,41,40,38,37,36,35,34,33])
P=[(76,17),(56,25),(55,24),(40,36)]
def init(L):
    S,D=check(8,L)
    assert D[1]==1298*10**7
    rows=json.load(open('ilpoli.json'))
    C={h:dict(zip(sorted(blocks(3)),r)) for h,r in enumerate(rows,16)}
    B={h:max(sum(C[h][p] for p in v) for v in L) for h in C}
    for h in reversed(range(1,16)):
        k=7-(h.bit_length()-1)
        B[h]=2*B[2*h]+B[2*h+1]
        U,W=C[2*h],C[2*h+1]
        def cost(u,p):return u[p] if p[1] else 0
        C[h]={p:min(cost(U,x)+cost(U,y)+cost(W,z)+cost(W,w) for x,y,z,w in cuts(k,*p)) for p in blocks(k)}
    assert B[1]==10000000079
    assert sum(C[1][p] for p in [(20,18),(20,18),(29,12),(19,17),(26,12),(21,10),(46,4)])==9994836557
    return C,B,S,D
import random
L=leaves()
assert len(L)==5616
C,B,S,D=init(L)
R,H=check(4,L)
assert H[1]==9937478529
assert all(c>=0 for c in R[1].values())
from math import comb
from itertools import accumulate
def limit(k):
    n=[2**k]
    for j in range(1,k+1):
        n.extend([sum(comb(k,i) for i in range(j,k+1))]*(2**(j-1)))
    return list(accumulate(n))
def pref(v,k):
    stars=sorted((a for a,b in v for _ in range(b)),reverse=True)
    return all(x<=y for x,y in zip(accumulate(stars),limit(k)))
@cache
def cost7(p):
    if not p[1]:return (0,)*5
    return (C[1][p],min(area((z,w)) for x,y,z,w in cuts(7,*p)),score(*p),p[0]*p[1],min(sum(S[1][q] for q in (x,y,z,w) if q[1]) for x,y,z,w in cuts(7,*p)))
def good(v):
    return all(a<=b for a,b in zip(map(sum,zip(*(cost7(p) for p in v))),[B[1],729,4054,2187,3*D[1]])) and pref(v,7)
def children(cut):
    return [[p for p in vs if p[1]] for vs in [[rect(i,j) for i,j in cut],[rect(a-i,b-j) for (a,b),(i,j) in zip(P,cut)],[q for (a,b),(i,j) in zip(P,cut) for q in (rect(a-i,j),rect(i,b-j))]]]
def sample():
    random.seed(42)
    for t in range(200000):
        cut=[(random.randint(max(0,i-6),min(a,i+6)),random.randint(max(0,j-4),min(b,j+4))) for (a,b),(i,j) in zip(P,[(19,0),(46,21),(29,12),(20,18)])]
        v=children(cut)
        if max(map(area,v[:2]))<=1853 or max(map(area,v))>2187:continue
        if all(p in C[1] for s in v for p in s) and all(map(good,v)):yield cut,v
cases=list(sample())
assert len(cases)==len(set(tuple(c) for c,_ in cases))==850
with open("data","w") as f:
 print(len(C[2]),file=f)
 for p in C[2]:
    assert S[1][p]%10**7==0
    print(*p,C[2][p],C[3][p],S[1][p]//10**7,R[1][p],file=f)
 print(B[2],B[3],H[1],*limit(6),file=f)
 for cut,v in cases:
    vs=max(v[:2],key=area)
    print(*sum(cut,()),len(vs),*sum(vs,()),file=f)
with open('mixed','w') as f:
 for line in open('data').readlines()[:len(C[2])+2]:f.write(line)
 for gap,cut,vs in sorted((B[1]-sum(C[1][p] for p in v[2]),cut,v[2]) for cut,v in cases):
    if gap<=10000000:print(*sum(cut,()),len(vs),*sum(vs,()),file=f)
# Cross-check one eliminated case by direct labeled fifth cuts.
# Only Table C.1, the two pure budgets and mixed volume are used.
cut=[(19,0),(40,25),(30,14),(26,19)]
assert any(c==cut for c,_ in cases)
state=children(cut)[0]
assert state==[(40,25),(30,14),(26,19)]
def options(a,b):
    for i in range(a+1):
        for j in range(b+1):
            x,y,z,w=rect(i,j),rect(a-i,b-j),rect(a-i,j),rect(i,b-j)
            if all(not q[1] or q in R[1] for q in (x,y,z,w)):
                yield R[1].get(x,0),R[1].get(y,0),i*(b-j)+j*(a-i)
choices=[list(options(*p)) for p in state]
# For the third block compute minimum mixed area over all choices
# within the two residual budgets. This loop needs no symmetry.
@cache
def minarea(u,v):
    return min((z for x,y,z in choices[2] if x<=u and y<=v),default=10**6)
m=min(z+w+minarea(H[1]-x-a,H[1]-y-b) for x,y,z in choices[0]
      for a,b,w in choices[1] if x+a<=H[1] and y+b<=H[1])
print('Spot check',state,'minimum mixed area:',m)
assert m==732

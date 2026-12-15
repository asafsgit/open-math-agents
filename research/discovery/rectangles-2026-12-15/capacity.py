"""Necessary six-test bound via weighted histories. No floating point in replay."""
from functools import cache
from itertools import product
from collections import Counter
# Karpelevitch Table C.1
F=[[1],[2],[4,3],[8,7,5,4],[16,15,12,10,9,7],[32,31,27,24,22,19,17,15,14,12,11],[64,63,58,54,50,46,42,38,36,33,31,29,27,25,24,22,21,20,19]]
def rect(a,b):return max(a,b),min(a,b)
def blocks(k):return [(a,b) for b,r in enumerate(F[k],1) for a in range(b,r+1)]
def area(v):return sum(a*b for a,b in v)
@cache
def cuts(k,a,b):
    ans=set()
    for i,j in product(range(a//2+1),range(b+1)):
        x,y,z,w=rect(i,j),rect(a-i,b-j),rect(a-i,j),rect(i,b-j)
        assert area([x,y,z,w])==a*b
        if any(d and (d>len(F[k-1]) or c>F[k-1][d-1]) for c,d in (x,y,z,w)):continue
        if area([z,w])<=3**(k-1):ans.add((min(x,y),max(x,y),min(z,w),max(z,w)))
    return sorted(ans)
# Pure orientations need both signs in exact multicomponent enumeration.
@cache
def possible(k,v):
    if not v:return True
    if k==0 or area(v)>3**k:return False
    def rec(j,children):
        if j==len(v):return True
        for x,y,z,w in cuts(k,*v[j]):
            for r,t in ((x,y),(y,x)):
                nxt=[]
                for u,extra in zip(children,[(r,),(t,),(z,w)]):
                    q=u+tuple(c for c in extra if c[1])
                    if area(q)>3**(k-1) or not possible(k-1,tuple(sorted(c for c in q if c!=(1,1)))):break
                    nxt.append(q)
                else:
                    if rec(j+1,nxt):return True
        return False
    return rec(0,[(),(),()])
def leaves():
    B=sorted(blocks(3)[1:],key=lambda p:p[0]*p[1],reverse=True)
    def rec(v,i):
        yield v+((1,1),)*(27-area(v))
        for j in range(i,len(B)):
            q=v+(B[j],)
            if area(q)<=27 and possible(3,q):yield from rec(q,j)
    return list(rec((),0))
def score(a,b):return 2*a*b-a-b
if __name__=='__main__':
    L=leaves()
    print(len(L),flush=True)
    assert len(L)==5616
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    index={}; objective=Counter();rows=[];rhs=[]
    def ix(h,p):return index.setdefault((h,p),len(index))
    lam=ix(0,0)
    def add(r,b=0):rows.append(r);rhs.append(b)
    for h in range(1,16):
        k=6-(h.bit_length()-1)
        for p in blocks(k):
            u=ix(h,p)
            if h==1:add([(lam,-1),(u,-1)],-score(*p))
            if h>=8:continue
            for x,y,z,w in cuts(k,*p):
                add([(u,1)]+[(ix(g,q),-1) for g,q in ((2*h,x),(2*h,y),(2*h+1,z),(2*h+1,w)) if q[1]])
        if h>=8:
            u=ix(h,None);objective[u]=2**(3-(h-8).bit_count())
            for v in L:add([(u,-1)]+[(ix(h,q),n) for q,n in Counter(v).items()])
    print(len(index),len(rows),flush=True)
    I,J,D=zip(*((i,j,d) for i,r in enumerate(rows) for j,d in r))
    A=coo_matrix((D,(I,J)),shape=(len(rows),len(index))).tocsr()
    import json
    for m in [8]:
        objective[lam]=m
        sol=linprog([objective[i] for i in range(len(index))],A,rhs,method='highs')
        if not sol.success: print(sol.message);break
        print(m,sol.fun,sol.x[lam],flush=True)
        json.dump([[round(sol.x[ix(h,p)]*10**7) for p in blocks(3)] for h in range(8,16)],open(str(m)+'.json','w'))

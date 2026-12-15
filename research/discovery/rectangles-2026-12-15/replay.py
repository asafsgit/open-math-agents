from capacity import *
import json

def check(m,L):
    rows=json.load(open(str(m)+'.json'))
    assert len(rows)==8 and all(len(r)==18 and all(isinstance(x,int) and x>=0 for x in r) for r in rows)
    C={h:dict(zip(blocks(3),r)) for h,r in enumerate(rows,8)}
    B={h:max(sum(C[h][p] for p in v) for v in L) for h in C}
    for h in reversed(range(1,8)):
        k=6-(h.bit_length()-1)
        B[h]=2*B[2*h]+B[2*h+1]
        U,W=C[2*h],C[2*h+1]
        def cost(u,p):return u[p] if p[1] else 0
        C[h]={p:min(cost(U,x)+cost(U,y)+cost(W,z)+cost(W,w) for x,y,z,w in cuts(k,*p)) for p in blocks(k)}
    scale=10**7
    lam=max(0,max(scale*score(*p)-c for p,c in C[1].items()))
    print(m,B[1],lam,(B[1]+m*lam)//scale,flush=True)
    return C,B
if __name__=='__main__':
    L=leaves()
    print('leaf multisets',len(L),flush=True)
    assert len(L)==5616
    from math import comb
    from itertools import accumulate
    C,B=check(8,L)
    scale=10**7
    assert B[1]==1298*scale
    assert all(c>=score(*p)*scale for p,c in C[1].items())
    # Aigner star expansion, Karpelevitch section 2.1 and Lemma A.1.
    N=[64]
    for j in range(1,7):
        N.extend([sum(comb(6,i) for i in range(j,7))]*(2**(j-1)))
    assert len(N)==64 and sum(N)==729
    v=[(64,1),(18,18),(18,17)]
    stars=sorted((a for a,b in v for _ in range(b)),reverse=True)
    assert all(x<=y for x,y in zip(accumulate(stars),accumulate(N)))
    assert all(p in blocks(6) for p in v)
    E=area(v)
    V=sum(a+b for a,b in v)
    costs=[C[1][p] for p in v]
    assert all(c%scale==0 for c in costs)
    print('rectangles',v,'star prefixes pass, Table C.1 passes')
    print('E, V, score',E,V,2*E-V)
    print('charges',[c//scale for c in costs],'total',sum(costs)//scale,'budget',B[1]//scale)
    assert E<=729 and 2*E-V<=1298 and sum(costs)>B[1]

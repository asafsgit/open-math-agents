"""Exact polynomial certificate search for the zero-weight norm deficit."""
import json
from pathlib import Path
from math import comb
from fractions import Fraction
import sympy as sp
from sympy.polys.rings import ring

x,y=sp.symbols('x y')
z=(3-3*x-3*y-x*y)/(3+x+y-x*y)
t=(x,y,z)
c=[sp.cancel((3-u*u)/(3+u*u)) for u in t]
s=[sp.cancel(2*u/(3+u*u)*(4*v*v-1)) for u,v in zip(t,c)]
B=[[1,2*c[2],2*c[1]],[2*c[2],1,2*c[0]],[2*c[1],2*c[0],1]]
BS=[sp.cancel(sum(a*b for a,b in zip(row,s))) for row in B]
r=[sp.cancel(BS[-1]/w) for w in BS]
R,X,Y=ring('x,y',sp.ZZ)
def lift(expressions):
    fractions=[sp.fraction(sp.cancel(item)) for item in expressions]
    den=sp.Poly(1,x,y)
    for _,d in fractions:den=den.lcm(sp.Poly(d,x,y))
    den=den.clear_denoms()[1]
    nums=[sp.Poly(n,x,y).mul(den.exquo(sp.Poly(d,x,y))).as_expr() for n,d in fractions]
    return [R.from_expr(n) for n in nums],R.from_expr(den.as_expr())
rr,rd=lift(r)
bb,bd=lift([a for row in B for a in row])
ss,sd=lift(s)
print('common denominators',[(str(d),float(d.as_expr().subs({x:sp.Rational(1,5),y:sp.Rational(1,5)}))) for d in (rd,bd,sd)],flush=True)
Z=[[rr[i]*bb[3*i+j] for j in range(3)] for i in range(3)]
m=[sum(Z[i][j] for i in range(3)) for j in range(3)]
M=sum(w*a for w,a in zip(ss,m))
Q=sum(w*a**3 for w,a in zip(ss,m))
variance=sum((3*Z[i][0]-m[0])**2 for i in range(3))
v=[9*bd*rr[i]*m[i]*M for i in range(3)]+[Q]
direct=12*M*Q*variance-4*sum(w*w for w in v)+sum(v)**2
print('raw degrees',direct.degrees(),'terms',len(direct),flush=True)
cont, factors=sp.factor_list(direct.as_expr(),x,y)
print('factors',cont,[(sp.Poly(p,x,y).degree_list(),i) for p,i in factors],flush=True)
Path(__file__).with_name('norm-factors.txt').write_text(str((cont,factors))+'\n')

def box(f):
    # Map x=u, y=3(1-u)v/(3+u); clear a positive denominator.
    F=R.from_expr(f)
    n=F.degree(Y)
    A=[(3*(1-X))**i for i in range(n+1)]
    D=[(3+X)**i for i in range(n+1)]
    return sum((a*X**i*Y**j*A[j]*D[n-j] for (i,j),a in F.items()),R.zero)

def bernstein(f):
    n,m=f.degrees()
    # Separable change of basis to tensor-product Bernstein coefficients.
    trans=[[sum(Fraction(f.get((i,j),0)*comb(k,i),comb(n,i))
           for i in range(k+1)) for j in range(m+1)] for k in range(n+1)]
    return [[sum(a[j]*Fraction(comb(l,j),comb(m,j)) for j in range(l+1))
             for l in range(m+1)] for a in trans]

def midpoint_split(rows, axis):
    if axis==1:
        left,right=midpoint_split([list(row) for row in zip(*rows)],0)
        return [list(row) for row in zip(*left)],[list(row) for row in zip(*right)]
    mids=[rows]
    while len(mids[-1])>1:
        a=mids[-1]
        mids.append([[(x+y)/2 for x,y in zip(l,r)] for l,r in zip(a,a[1:])])
    return [r[0] for r in mids],[r[-1] for r in reversed(mids)]

certificate=[]
for f,expo in factors:
    if expo%2==0:
        # Even factors still need nonvanishing for a strict deficit.
        pass
    # Orient at an exact interior parameter, both arguments 1/5.
    sample=f.subs({x:sp.Rational(1,5),y:sp.Rational(1,5)})
    sign=int(sp.sign(sample))
    assert sign
    bb=bernstein(box(sign*f))
    waiting=[(bb,0)]
    checked=0
    deepest=0
    fail=False
    while waiting:
        patch, depth=waiting.pop()
        flat=[a for row in patch for a in row]
        if min(flat)>=0 and max(flat)>0:
            checked+=1
            deepest=max(depth,deepest)
            continue
        if max(flat)<=0 or depth==16:
            fail=True
            break
        waiting.extend((half,depth+1) for half in midpoint_split(patch,depth%2))
    row=dict(degrees=sp.Poly(f,x,y).degree_list(),exponent=expo,
             sign=sign,patches=checked,max_depth=deepest,certified=not fail)
    certificate.append(row)
    print(row,flush=True)
print('overall sample sign',sp.sign(cont)*sp.prod(row['sign']**row['exponent'] for row in certificate))
Path(__file__).with_name('bernstein-results.json').write_text(json.dumps(certificate,indent=2)+'\n')

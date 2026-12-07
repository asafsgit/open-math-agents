"""Build a rational numerator for the zero-weight norm deficit."""
from pathlib import Path
import pickle
import sympy as sp

x,y=sp.symbols('x y')
z=(3-3*x-3*y-x*y)/(3+x+y-x*y)
t=(x,y,z)
cosines=[sp.factor((3-u*u)/(3+u*u)) for u in t]
sines=[sp.factor(2*u/(3+u*u)*(4*c*c-1)) for u,c in zip(t,cosines)]
B=sp.Matrix([[1,2*cosines[2],2*cosines[1]],
             [2*cosines[2],1,2*cosines[0]],[2*cosines[1],2*cosines[0],1]])
R=[sp.factor(1/s) for s in B*sp.Matrix(sines)]
print('R',R,flush=True)
means=[sp.factor(sum(R[i]*B[i,j] for i in range(3))/3) for j in range(3)]
print('means',means,flush=True)
D=sp.factor(sum(s*m**3 for s,m in zip(sines,means))/(3*sum(s*m for s,m in zip(sines,means))))
print('D term counts',*[len(sp.Poly(u,x,y).terms()) for u in sp.fraction(D)],flush=True)
C=[sp.factor(r*m) for r,m in zip(R,means)]
d0=[sp.factor(R[i]*B[i,0]-means[0]) for i in range(3)]
from sympy.polys.fields import field
F,X,Y=field('x,y',sp.QQ)
D=F.from_expr(D)
C=[F.from_expr(u) for u in C]+[D]
d0=[F.from_expr(u) for u in d0]
# Four times the denominator-scaled squared-norm deficit.
delta=4*D*sum(v*v for v in d0)-4*sum(v*v for v in C)+sum(C)**2
num,den=delta.as_expr().as_numer_denom()
print('Delta degrees',sp.Poly(num,x,y).degree_list(),sp.Poly(den,x,y).degree_list(),flush=True)
for side,poly in [('num',num),('den',den)]:
    fs=sp.factor_list(poly,x,y)
    print(side,fs[0],[(sp.Poly(p,x,y).degree_list(),expo) for p,expo in fs[1]],flush=True)
    Path(__file__).with_name('zero-weight-'+side+'.txt').write_text(str(fs)+'\n')

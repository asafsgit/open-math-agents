"""Exact coefficient-certificate search; an inconclusive cone is not a counterexample."""
import sympy as s,itertools,json
v=s.symbols('a b c d e f')
def F(x):return sum(x[i]*x[j]*(x[i]-x[j])**2 for i in range(len(x)) for j in range(i))
x=v[:3];y=v[3:];z=[sum(x[i]*y[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)]
P=s.Poly(s.expand(F(z)-F(x)*F(y)),*v)
results=[]
for px in itertools.permutations(range(3)):
 for py in itertools.permutations(range(3)):
  xx=[0]*3;yy=[0]*3
  for j in range(3):xx[px[j]]=sum(v[:j+1]);yy[py[j]]=sum(v[3:4+j])
  pp=s.Poly(P.as_expr().subs(dict(zip(v,xx+yy)),simultaneous=True).expand(),*v)
  neg=[(list(m),int(c)) for m,c in pp.terms() if c<0]
  results.append(dict(x_order=px,y_order=py,terms=len(pp.terms()),negative=neg))
print(json.dumps(results,indent=2))

"""Search exact monomial-square certificates; a failed search is inconclusive."""
import sympy as s, json
from pathlib import Path
from scipy.optimize import linprog
v=s.symbols('a b c d e f')
def F(x):return sum(x[i]*x[j]*(x[i]-x[j])**2 for i in range(len(x)) for j in range(i))
root=Path(__file__).parent
results=[]
for item in json.loads((root/'order-cones.json').read_text()):
 if not item['negative']: continue
 px,py=item['x_order'],item['y_order']; x=[0]*3;y=[0]*3
 for j in range(3):x[px[j]]=sum(v[:j+1]);y[py[j]]=sum(v[3:4+j])
 z=[sum(x[i]*y[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)]
 coeff=s.Poly(s.expand(F(z)-F(x)*F(y)),*v).as_dict()
 pos={a:int(c) for a,c in coeff.items() if c>0};neg={a:-int(c) for a,c in coeff.items() if c<0}
 # Equal-weight square endpoints, whose midpoint is the negative monomial.
 edges=[]
 for m in neg:
  for a in pos:
   b=tuple(2*mi-ai for mi,ai in zip(m,a))
   if b in pos and a<b:edges.append((m,a,b))
 A=[[int(a==aa or a==b) for m,aa,b in edges] for a in pos]
 E=[[2*int(m==mm) for mm,a,b in edges] for m in neg]
 r=linprog([1]*len(edges),A_ub=A,b_ub=list(pos.values()),A_eq=E,b_eq=list(neg.values()),bounds=(0,None),method='highs') if edges else None
 exact=False;terms=[]
 if r is not None and r.success:
  terms=[(m,a,b,s.Rational(float(t)).limit_denominator(100000)) for (m,a,b),t in zip(edges,r.x) if t>1e-8]
  rem=dict(coeff)
  for m,a,b,t in terms:
   rem[m]=rem.get(m,0)+2*t;rem[a]-=t;rem[b]-=t
  exact=all(c>=0 for c in rem.values())
 result={'x_order':px,'y_order':py,'exact_certificate':exact,'squares':[[list(m),list(a),list(b),str(t)] for m,a,b,t in terms]}
 results.append(result);print(px,py,exact,len(terms),flush=True)
(root/'sos-probe.json').write_text(json.dumps(results,indent=2)+'\n')

"""Exact validation of rational LP certificates after a two-way gap split."""
import sympy as s,json
from scipy.optimize import linprog
from pathlib import Path
v=s.symbols('a b c d e f');root=Path(__file__).parent
F=lambda x:sum(x[i]*x[j]*(x[i]-x[j])**2 for i in range(len(x)) for j in range(i))
def solve(expr):
 coeff=s.Poly(s.expand(expr),*v).as_dict();pos={a:int(c) for a,c in coeff.items() if c>0};neg={a:-int(c) for a,c in coeff.items() if c<0}
 if not neg:return []
 edges=[]
 for m in neg:
  for a in pos:
   b=tuple(2*mi-ai for mi,ai in zip(m,a))
   if b in pos and a<b:edges.append((m,a,b))
 if not edges:return None
 r=linprog([1]*len(edges),A_ub=[[int(a==aa or a==b) for m,aa,b in edges] for a in pos],b_ub=list(pos.values()),A_eq=[[2*int(m==mm) for mm,a,b in edges] for m in neg],b_eq=list(neg.values()),bounds=(0,None),method='highs')
 if not r.success:return None
 terms=[(m,a,b,s.Rational(float(t)).limit_denominator(100000)) for (m,a,b),t in zip(edges,r.x) if t>1e-8]
 rem=dict(coeff)
 for m,a,b,t in terms:rem[m]=rem.get(m,0)+2*t;rem[a]-=t;rem[b]-=t
 if not all(c>=0 for c in rem.values()):return None
 return [[list(m),list(a),list(b),str(t)] for m,a,b,t in terms]
out=[]
for item in json.loads((root/'sos-probe.json').read_text()):
 if item['exact_certificate']:continue
 px,py=item['x_order'],item['y_order'];x=[0]*3;y=[0]*3
 for j in range(3):x[px[j]]=sum(v[:j+1]);y[py[j]]=sum(v[3:4+j])
 z=[sum(x[i]*y[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)];expr=s.expand(F(z)-F(x)*F(y))
 pair=(0,2) if px[2]==1 else (3,5)
 certs=[solve(expr.subs(v[k],v[pair[0]]+v[pair[1]])) for k in pair]
 print(px,py,[None if t is None else len(t) for t in certs],flush=True)
 out.append({'x_order':px,'y_order':py,'pair':pair,'certificates':certs})
(root/'split-sos-probe.json').write_text(json.dumps(out,indent=2)+'\n')

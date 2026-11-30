"""Generate a complete degree-two certificate; every identity is rechecked by Lean.
LP is only a search aid. Exact rational residual coefficients must be nonnegative.
"""
import sympy as s,json,itertools
from pathlib import Path
root=Path(__file__).parent;v=s.symbols('a b c d e f');names='a b c d e f'
F=lambda x:sum(x[i]*x[j]*(x[i]-x[j])**2 for i in range(len(x)) for j in range(i))
def ls(x):
 if isinstance(x,s.Add) and len(x.args)>8:
  terms=list(x.as_ordered_terms());n=len(terms)//2
  return '('+ls(s.Add(*terms[:n],evaluate=False))+' + '+ls(s.Add(*terms[n:],evaluate=False))+')'
 return str(x).replace('**','^')
def app(name,x):return name+' '+' '.join('('+ls(a)+')' for a in x)
def poly(px,py):
 x=[0]*3;y=[0]*3
 for j in range(3):x[px[j]]=sum(v[:j+1]);y[py[j]]=sum(v[3:4+j])
 return x,y

def target(x,y):
 z=[sum(x[i]*y[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)]
 return app('gap',x+y),s.expand(F(z)-F(x)*F(y))

def mono(exps):return s.prod(t**e for t,e in zip(v,exps))
def certificate(expr,squares):
 rem=s.Poly(expr,*v).as_dict();terms=[]
 for m,a,b,t in squares:
  m,a,b=tuple(m),tuple(a),tuple(b);t=s.Rational(t)
  rem[m]=rem.get(m,0)+2*t;rem[a]-=t;rem[b]-=t
  common=tuple(min(ai,bi) for ai,bi in zip(a,b))
  aa=tuple((ai-ci)//2 for ai,ci in zip(a,common));bb=tuple((bi-ci)//2 for bi,ci in zip(b,common))
  assert all((ai-ci)%2==0 for ai,ci in zip(a,common))
  terms.append(t*mono(common)*(mono(aa)-mono(bb))**2)
 assert all(c>=0 for c in rem.values())
 terms.append(s.horner(s.Add(*(c*mono(a) for a,c in rem.items() if c)),*v))
 cert=s.Add(*terms,evaluate=False);assert s.expand(cert-expr)==0
 return ls(cert)

out='''import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096
noncomputable section
namespace MO512339DegreeTwo
-- F is the source's moment expression, in its nonnegative pair-sum form.
def f3 (a b c : ℝ) := a*b*(a-b)^2+a*c*(a-c)^2+b*c*(b-c)^2
'''
w=s.symbols('p q r s t');out+='def f5 (p q r s t : ℝ) := '+ls(F(w))+'\n'
out+='''def gap (a b c d e f : ℝ) := f5 (a*d) (a*e+b*d) (a*f+b*e+c*d) (b*f+c*e) (c*f) - f3 a b c * f3 d e f
theorem gap_swap (a b c d e f : ℝ) : gap a b c d e f = gap d e f a b c := by unfold gap f3 f5; ring
theorem gap_reverse (a b c d e f : ℝ) : gap a b c d e f = gap c b a f e d := by unfold gap f3 f5; ring
''' 
hyps=' '.join(f'(h{k} : 0 ≤ {k})' for k in v)

def emit_cert(name,x,y,squares,private=False):
 global out
 goal,expr=target(x,y);cert=certificate(expr,squares)
 out+=f'{"private " if private else ""}theorem {name} ({names} : ℝ) {hyps} : 0 ≤ {goal} := by\n'
 out+=f'  have hid : {goal} = {cert} := by unfold gap f3 f5; ring\n  rw [hid]\n  positivity\n'

sos={(tuple(i['x_order']),tuple(i['y_order'])):i for i in json.loads((root/'sos-probe.json').read_text())}
split={(tuple(i['x_order']),tuple(i['y_order'])):i for i in json.loads((root/'split-sos-probe.json').read_text())}
def orbit(key):
 px,py=key;rev=lambda p:tuple(2-i for i in p)
 return [key,(rev(px),rev(py)),(py,px),(rev(py),rev(px))]
keys=list(itertools.product(itertools.permutations(range(3)),repeat=2))
reps={min(orbit(key)) for key in keys}
print('Representative cones',len(reps),flush=True)
for px,py in sorted(keys,key=lambda k:(k not in reps,k)):
 if True:
  x,y=poly(px,py);name='cone_'+''.join(map(str,px))+'_'+''.join(map(str,py));key=(px,py)
  if key not in reps:
   rep=min(orbit(key));idx=orbit(key).index(rep);repname='cone_'+''.join(map(str,rep[0]))+'_'+''.join(map(str,rep[1]));goal,_=target(x,y)
   out+=f'theorem {name} ({names} : ℝ) {hyps} : 0 ≤ {goal} := by\n'
   if idx==1:out+='  rw [gap_reverse]\n'
   elif idx==2:out+='  rw [gap_swap]\n'
   else:out+='  rw [gap_swap, gap_reverse]\n'
   args='a b c d e f ha hb hc hd he hf' if idx==1 else 'd e f a b c hd he hf ha hb hc'
   out+=f'  exact {repname} {args}\n'
  elif key not in sos:emit_cert(name,x,y,[])
  elif sos[key]['exact_certificate']:emit_cert(name,x,y,sos[key]['squares'])
  else:
   info=split[key];i,j=info['pair'];assert all(c is not None for c in info['certificates'])
   for k,cert in zip((i,j),info['certificates']):
    xx=[t.subs(v[k],v[i]+v[j]) for t in x];yy=[t.subs(v[k],v[i]+v[j]) for t in y]
    emit_cert(name+'_split'+str(k),xx,yy,cert,True)
   goal,_=target(x,y)
   out+=f'theorem {name} ({names} : ℝ) {hyps} : 0 ≤ {goal} := by\n  rcases le_total {v[i]} {v[j]} with h | h\n'
   for k,l in ((j,i),(i,j)):
    args=[str(t) if t!=v[k] else f'({v[k]} - {v[l]})' for t in v]
    hs=[f'h{t}' if t!=v[k] else '(sub_nonneg.mpr h)' for t in v]
    out+=f'  · have hcert := {name}_split{k} '+' '.join(args+hs)+'\n    convert hcert using 1 <;> congr 1 <;> ring\n'
  out+=f'#print axioms {name}\n'

# Six disjoint-up-to-boundary sorting cases, with adjacent order witnesses.
def branches(vals):
 a,b,c=vals
 return f'''rcases le_total {a} {b} with h01 | h10
· rcases le_total {b} {c} with h12 | h21
  · @012
  · rcases le_total {a} {c} with h02 | h20
    · @021
    · @201
· rcases le_total {a} {c} with h02 | h20
  · @102
  · rcases le_total {b} {c} with h12 | h21
    · @120
    · @210'''
rawx=list(v[:3]);rawy=list(v[3:]);goal,_=target(rawx,rawy)
out+=f'theorem degree_two_nonneg ({names} : ℝ) {hyps} : 0 ≤ {goal} := by\n'
xb=branches('abc');lines=[]
for line in xb.splitlines():
 if '@' not in line:lines.append(line);continue
 prefix,pxs=line.split('@');px=tuple(map(int,pxs));yb=branches('def')
 for n,yl in enumerate(yb.splitlines()):
  yp=prefix+yl if n==0 else ' '*len(prefix)+yl
  if '@' not in yp:lines.append(yp);continue
  pre,pys=yp.split('@');py=tuple(map(int,pys));args=[];hs=[]
  for order,vals,offset in ((px,rawx,0),(py,rawy,3)):
   args += [str(vals[order[0]]),f'({vals[order[1]]} - {vals[order[0]]})',f'({vals[order[2]]} - {vals[order[1]]})']
   # y-case hypotheses shadow x names, so use distinct y labels.
   pref='h' if offset==0 else 'g'
   hs += [f'h{vals[order[0]]}', f'(sub_nonneg.mpr {pref}{order[0]}{order[1]})',f'(sub_nonneg.mpr {pref}{order[1]}{order[2]})']
  name='cone_'+pxs+'_'+pys
  lines.append(pre+f'have hcert := {name} '+' '.join(args+hs))
  lines.append(' '*len(pre)+'convert hcert using 1 <;> congr 1 <;> ring')
# Replace y-case h labels when they appear on rcases lines containing d/e/f.
for i,line in enumerate(lines):
 if 'rcases le_total' in line and any(' '+t+' ' in line for t in 'def'):
  line=line.replace('with h','with g').replace(' | h',' | g')
 lines[i]=line
out+='\n'.join('  '+line for line in lines)+'\n#print axioms degree_two_nonneg\n'
z=[sum(rawx[i]*rawy[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)]
out+=f'theorem degree_two ({names} : ℝ) {hyps} : '+app('f3',rawx)+' * '+app('f3',rawy)+' ≤ '+app('f5',z)+' :=\n  sub_nonneg.mp (degree_two_nonneg a b c d e f ha hb hc hd he hf)\n#print axioms degree_two\n'
out+='theorem f3_moments (a b c : ℝ) : f3 a b c = (a+b+c)*(a^3+b^3+c^3)-(a^2+b^2+c^2)^2 := by unfold f3; ring\n#print axioms f3_moments\n'
out+='theorem f5_moments (p q r s t : ℝ) : f5 p q r s t = (p+q+r+s+t)*(p^3+q^3+r^3+s^3+t^3)-(p^2+q^2+r^2+s^2+t^2)^2 := by unfold f5; ring\n#print axioms f5_moments\nend MO512339DegreeTwo\n'
(root/'DegreeTwo.lean').write_text(out)
print('Generated',len(out),'characters')

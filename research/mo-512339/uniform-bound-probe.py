"""Exact special-family upper bounds; not a universal inequality proof."""
import sympy as s,json
from pathlib import Path
n,m,t,j=s.symbols('n m t j', positive=True, integer=True)
# x=(1,t,...,t), n tail entries; y=x. Ordinary convolution.
xmom=lambda r:1+n*t**r
zmom=lambda r:1+s.summation((2*t+j*t*t)**r,(j,0,n-1))+s.summation((j*t*t)**r,(j,1,n))
fx=s.expand(xmom(1)*xmom(3)-xmom(2)**2)
fz=s.expand(zmom(1)*zmom(3)-zmom(2)**2)
assert s.expand(fx-n*t*(1-t)**2)==0
ratio=s.factor((fz/fx**2).subs({n:m**4,t:m**-3}))
lim=s.limit(ratio,m,s.oo)
# Independent exact array checks at modest integer n, t rational.
checks=[]
for N in [1,2,4,8]:
 T=s.Rational(1,3);x=[1]+[T]*N
 z=[sum(x[i]*x[k-i] for i in range(N+1) if 0<=k-i<=N+0) for k in range(2*N+1)]
 F=lambda x:sum(x)*sum(a**3 for a in x)-sum(a*a for a in x)**2
 assert F(z)==fz.subs({n:N,t:T})
 checks.append(N)
result={'family':'x=y=(1,t,...,t), n tail entries; n=m^4, t=m^-3, integer m>=2','Fx':str(s.factor(fx)),'Fz':str(s.factor(fz)),'ratio':str(ratio),'ratio_minus_one':str(s.factor(ratio-1)),'limit':str(lim),'array_checks_n':checks,'samples':{str(M):str(ratio.subs(m,M)) for M in [2,3,5,10,100]},'scope':'Necessary upper bound C<=1 for any constant uniform in degree; not a disproof of positive degree-dependent constants or a proof C=1 works.'}
Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))

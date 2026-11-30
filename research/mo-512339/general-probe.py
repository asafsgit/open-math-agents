"""Bounded numerical falsification attempt for the stronger uniform C=1 claim."""
import numpy as np,json
from scipy.optimize import minimize
from pathlib import Path
rng=np.random.default_rng(512340)
def F(x):
 return float(np.sum((x[:,None]*x[None,:])*(x[:,None]-x[None,:])**2)/2)
def unpack(v):
 a=np.r_[v,0.];a=np.exp(a-max(a));return a/sum(a)
def obj(v,n):
 x,y=unpack(v[:n]),unpack(v[n:]);a,b,c=F(x),F(y),F(np.convolve(x,y))
 if min(a,b,c)<=1e-100:return 1e6
 return np.log(c)-np.log(a)-np.log(b)
out=[]
for n in [3,5,10,20]:
 best=None
 for _ in range(12):
  r=minimize(obj,rng.uniform(-8,8,2*n),args=(n,),method='L-BFGS-B',bounds=[(-25,25)]*(2*n),options={'maxiter':250})
  if best is None or r.fun<best.fun:best=r
 x,y=unpack(best.x[:n]),unpack(best.x[n:]);out.append({'n':n,'sampled_ratio':float(np.exp(best.fun)),'x':x.tolist(),'y':y.tolist(),'optimizer_success':bool(best.success)})
 print(n,float(np.exp(best.fun)),flush=True)
Path(__file__).with_suffix('.json').write_text(json.dumps({'seed':512340,'starts_per_degree':12,'iterations_limit':250,'logit_bounds':[-25,25],'results':out,'scope':'Numerical only: no certified lower bound, no boundary exhaustion, no proof of C=1.'},indent=2)+'\n')

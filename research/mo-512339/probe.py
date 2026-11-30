"""Numerical exploration only; not a proof or certified lower bound."""
import json
import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(512339)
def F(x):
 return sum(float(x[i]*x[j]*(x[i]-x[j])**2) for i in range(len(x)) for j in range(i))
def unpack(v):
 a=np.r_[v,0.];a=np.exp(a-max(a));return a/sum(a)
def obj(v,n):
 x,y=unpack(v[:n]),unpack(v[n:]);a,b,c=F(x),F(y),F(np.convolve(x,y))
 if min(a,b,c)<=0:return 1e6
 return np.log(c)-np.log(a)-np.log(b)
results=[]
for n in [1,2,3]:
 best=None
 for _ in range(40):
  v=rng.uniform(-8,8,2*n)
  r=minimize(obj,v,args=(n,),method='L-BFGS-B',bounds=[(-20,20)]*(2*n),options={'maxiter':400})
  if best is None or r.fun<best.fun:best=r
 x,y=unpack(best.x[:n]),unpack(best.x[n:])
 results.append(dict(n=n,ratio=float(np.exp(best.fun)),x=x.tolist(),y=y.tolist(),fx=F(x),fy=F(y),fz=F(np.convolve(x,y)),success=bool(best.success)))
print(json.dumps(results,indent=2))

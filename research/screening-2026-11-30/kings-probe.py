"""Exploratory finite MILP, not a formal proof or novelty claim."""
import json
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint
results = []
for n in [3, 4, 5, 6]:
    size = n*n
    matrix = np.zeros((size,size))
    for i in range(n):
        for j in range(n):
            vertex = i*n+j
            matrix[vertex,vertex] = 4
            for di in [-1,0,1]:
                for dj in [-1,0,1]:
                    if di or dj:
                        matrix[vertex,((i+di)%n)*n+(j+dj)%n] += 1
    result = milp(-np.ones(size), integrality=np.ones(size),
                  bounds=Bounds(0,1), constraints=LinearConstraint(matrix,-np.inf,8),
                  options={"time_limit":10})
    witness = np.rint(result.x).astype(int) if result.x is not None else None
    results.append(dict(n=n, status=int(result.status),
        count=None if witness is None else int(sum(witness)),
        valid=None if witness is None else bool(np.all((witness==0)|(witness==1)) and np.all(matrix.astype(int)@witness<=8)),
        solver_bound=getattr(result,"mip_dual_bound",None),
        rows=None if witness is None else ["".join(map(str,row)) for row in witness.reshape(n,n)]))
print(json.dumps(results,indent=2))

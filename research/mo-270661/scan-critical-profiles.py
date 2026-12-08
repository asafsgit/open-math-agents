"""Enumerate good reductions of normalized degree-eight critical profiles."""
from itertools import combinations, product
import json


def multiply(a, b, p):
    c = [0] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            c[i+j] = (c[i+j] + ai*bj) % p
    return c


def disjoint(a, b, p):
    slope = (a[1]-b[1]) % p
    if slope == 0:
        return a[0] != b[0]
    root = (b[0]-a[0])*pow(slope, -1, p) % p
    return (root*root + a[1]*root + a[0]) % p != 0


def reduce_quadratic(f, q, p):
    c, b = q[:2]
    r0 = r1 = 0
    for a in reversed(f):
        r0, r1 = (a-c*r1) % p, (r0-b*r1) % p
    return r0, r1


def screen(p):
    qs = [(c, b, 1) for c, b in product(range(1,p), range(p))
          if (b*b-4*c) % p != 0]
    counts = [0]*4
    examples = [None]*4
    profiles = 0
    for triple in combinations(qs, 3):
        if not all(disjoint(a,b,p) for a,b in combinations(triple,2)):
            continue
        derivative = [0,1]
        for q in triple:
            derivative = multiply(derivative, q, p)
        if derivative[p-1] != 0:
            continue
        profiles += 1
        primitive = [0] + [v*pow(i+1,-1,p)%p if i+1 != p else 0
                           for i,v in enumerate(derivative)]
        remainders = [reduce_quadratic(primitive,q,p) for q in triple]
        powers = [reduce_quadratic([0]*p+[1],q,p) for q in triple]
        for scale,free in product(range(1,p),range(p)):
            if any((scale*a[1]+free*b[1])%p for a,b in zip(remainders,powers)):
                continue
            values = {(scale*a[0]+free*b[0])%p for a,b in zip(remainders,powers)}
            for j in range(4):
                if values == {(k-j)%p for k in range(4) if k!=j}:
                    counts[j] += 1
                    if examples[j] is None:
                        f = [scale*v%p for v in primitive]
                        f[0], f[p] = j, free
                        examples[j] = f
    return dict(prime=p, profiles=profiles, counts=counts, examples=examples)


if __name__ == '__main__':
    print(json.dumps([screen(p) for p in (5,7)], indent=2))

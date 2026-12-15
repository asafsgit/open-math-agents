"""Exact boundary-state screen for MO-407140. Python 3, standard library."""
from itertools import product
from math import gcd
from fractions import Fraction
def norm(t):
    d={}
    return tuple(d.setdefault(x,len(d)) for x in t)
def proper(t):
    return all(t[j]!=t[j-1] for j in range(len(t)))
states=sorted({norm(t) for t in product(range(4),repeat=5) if proper(t)},key=lambda t:(max(t),t))
assert len(states)==10 and sum(max(t)==2 for t in states)==5
# Attach a fresh vertex to the consecutive boundary triple i-1,i,i+1.
# Sum over all possible colors of old i, now interior.
def row(t,i):
    return [states.index(norm(t[:i]+(x,)+t[i+1:])) for x in range(4)
            if x not in (t[i-1],t[i],t[(i+1)%5])]
rows=[[row(t,i) for t in states] for i in range(5)]
def move(v,i):
    return tuple(sum(v[k] for k in r) for r in rows[i])
def project(v):
    g=gcd(*v)
    return tuple(x//g for x in v)
def score(v):
    return Fraction(sum(v),sum(v[:5]))
# Begin with a triangulated pentagon, diagonals 02 and 03.
start=tuple(int(t[0]!=t[2] and t[0]!=t[3]) for t in states)
if __name__=='__main__':
    d={start:()}; seen=set(d)
    for depth in range(14):
        if not d:break
        v=max(d,key=score)
        print(depth,len(d),len(seen),score(v),d[v],v,flush=True)
        if score(v)>4 or len(seen)>180000:break
        nxt={}
        for v,w in d.items():
            for i in range(5):
                u=project(move(v,i))
                if u not in seen:
                    seen.add(u);nxt[u]=w+(i,)
        d=nxt

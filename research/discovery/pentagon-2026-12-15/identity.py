from pentagon import *
from itertools import combinations
# Test on every noncrossing partition of boundary vertices, including
# those with adjacent equalities that vanish on proper boundary assignments.
parts={norm(t) for t in product(range(5),repeat=5)}
parts={p for p in parts if not any(p[a]==p[c]!=p[b]==p[d]
    for a,b,c,d in combinations(range(5),4))}
assert len(parts)==42
for p in parts:
    v=tuple(int(all(p[a]!=p[b] or t[a]==t[b]
        for a,b in combinations(range(5),2))) for t in states)
    for i in range(5):
        w=move(v,i)
        rot=lambda j: states.index(norm(states[j][-i:]+states[j][:-i]))
        assert 3*sum(w[:5])-sum(w[5:])==5*v[rot(4)]+10*v[rot(8)]
print('42 noncrossing partitions x 5 positions verified')
print('Ordered states:',states)

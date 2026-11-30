"""Test all pairs of new real points for each seven-point subset of the seed."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from extend_palasti import points, centers, line, dist, general_position


def circumcenter(p, q, r):
    a,b,c = line(p,q,0,0)
    d,e,f = line(p,r,0,0)
    det = a*e-b*d
    return Fraction(c*e-b*f,det), Fraction(a*f-c*d,det)


def pair_extensions(seed):
    base = Counter(dist(p,q) for p,q in combinations(seed,2))
    target = len(seed)+2
    assert len(seed)-2 > 2*(target-1-len(base))

    # At most two new distance classes. If fewer than three of the seven
    # edges to a new vertex have old lengths, five or more edges use
    # those two classes, so some old triple has this vertex as circumcenter.
    candidates = set()
    for triple in combinations(seed,3):
        candidates.add(circumcenter(*triple))
        for radii in product(base, repeat=3):
            candidates.update(centers(triple,radii))
    edges = {}
    for s in candidates-set(seed):
        extra = Counter(dist(s,p) for p in seed)
        if len(base+extra) <= target-1 and general_position(seed+[s]):
            edges[s] = extra
    for p,q in combinations(edges,2):
        counts = base+edges[p]+edges[q]+Counter([dist(p,q)])
        if sorted(counts.values()) == list(range(1,target)) and general_position(seed+[p,q]):
            yield p,q


if __name__ == "__main__":
    control = points[:6]
    pairs = list(pair_extensions(control))
    assert any(set(pair) == set(points[6:]) for pair in pairs)
    print("Positive control recovered the two omitted Palasti points.",flush=True)
    for i in range(len(points)):
        seed = points[:i]+points[i+1:]
        print("Omitted seed index",i,"valid pairs",list(pair_extensions(seed)),flush=True)

"""Exact one-point extension test of Palasti's planar eight-point configuration.

Figure 1 of Burt et al., arXiv:1509.07220. A pair (u,v) denotes
(sqrt(3)*u/2,v/2); distances below are four times squared distances.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product

points = [(0, 2), (2, 0), (4, 0), (5, 5), (3, 9), (1, 7), (3, 7), (2, 4)]


def norm(point):
    u, v = point
    return 3 * u * u + v * v


def dist(p, q):
    return norm((p[0] - q[0], p[1] - q[1]))


def area(p, q, r):
    return (q[0]-p[0])*(r[1]-p[1]) - (q[1]-p[1])*(r[0]-p[0])


def circle_det(p, q, r, s):
    # Expansion of the lifted determinant after subtracting row p.
    return (area(p,q,r)*(norm(s)-norm(p)) -
            area(p,q,s)*(norm(r)-norm(p)) +
            area(p,r,s)*(norm(q)-norm(p)))


def general_position(ps):
    return (all(area(*c) for c in combinations(ps, 3)) and
            all(circle_det(*c) for c in combinations(ps, 4)))


def line(p, q, dp, dq):
    # Subtract the two squared-distance equations to cancel the quadratic term.
    return 6*(q[0]-p[0]), 2*(q[1]-p[1]), dp-dq+norm(q)-norm(p)


def centers(triple, radii):
    p, q, r = triple
    dp, dq, dr = radii
    a, b, c = line(p, q, dp, dq)
    d, e, f = line(p, r, dp, dr)
    det = a*e - b*d
    u, v = c*e - b*f, a*f - c*d
    if norm((u-det*p[0], v-det*p[1])) == dp*det*det:
        yield Fraction(u,det), Fraction(v,det)


if __name__ == "__main__":
    assert general_position(points)
    counts = Counter(dist(p,q) for p,q in combinations(points,2))
    assert sorted(counts.values()) == list(range(1,8))
    # An extension has only one new distance. It can hit at most three
    # old points since the seed has no four concyclic. At least five
    # old points must therefore be at distances from the seven old classes.
    candidates = {s for triple in combinations(points,3)
                  for radii in product(counts,repeat=3)
                  for s in centers(triple,radii)} - set(points)
    matches = [s for s in sorted(candidates)
               if sorted((counts+Counter(dist(s,p) for p in points)).values())
               == list(range(1,9))]
    valid = [s for s in matches if general_position(points+[s])]
    print("Seed distance counts:", sorted(counts.items()))
    print("Distinct non-seed three-circle candidates:",len(candidates))
    print("Candidates with required multiplicities:",matches)
    print("Valid ninth points:",valid)

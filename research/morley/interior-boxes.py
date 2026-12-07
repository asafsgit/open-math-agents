"""Outward-rounded interval exclusions for Tran's regular-Morley criterion (53)."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from typing import NamedTuple
import json

SCALE=1 << 40

class Interval(NamedTuple):
    lo:int
    hi:int

    def __add__(self, other):
        return Interval(self.lo+other.lo, self.hi+other.hi)

    def __neg__(self):
        return Interval(-self.hi,-self.lo)

    def __sub__(self,other):
        return self+-other

    def __mul__(self,other):
        products=[a*b for a in self for b in other]
        return Interval(min(products)//SCALE,-(-max(products)//SCALE))

    def square(self):
        if self.lo<=0<=self.hi:
            return Interval(0,-(-max(self.lo*self.lo,self.hi*self.hi)//SCALE))
        return self*self

    def away_from_zero(self):
        return self.lo>0 or self.hi<0

    def midpoint(self):
        return (self.lo+self.hi)//2

def point(n,d=1):
    return Interval(n*SCALE//d,-(-n*SCALE//d))

ZERO=point(0)
ONE=point(1)
THREE=point(3)
HALF=point(1,2)
NINE=point(9)
pairs=tuple(combinations(range(4),2))

def total(xs):
    return sum(xs,ZERO)

def det(a):
    n=len(a)
    if n==1:return a[0][0]
    if n==2:return a[0][0]*a[1][1]-a[0][1]*a[1][0]
    if n==3:
        u,v,w=a
        return u[0]*(v[1]*w[2]-v[2]*w[1])+u[1]*(v[2]*w[0]-v[0]*w[2])+u[2]*(v[0]*w[1]-v[1]*w[0])
    return total((a[0][i] if i%2==0 else -a[0][i])*det(minor(a,0,i)) for i in range(n))

def minor(a,i,j):
    return [[p for l,p in enumerate(row) if l!=j] for k,row in enumerate(a) if k!=i]

def adj(a):
    return [[det(minor(a,j,i)) if (i+j)%2==0 else -det(minor(a,j,i))
             for j in range(len(a))] for i in range(len(a))]

def product(a,b):
    return [[total(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def cubic(z):
    return (THREE*z-z.square()*z)*HALF

def symmetric(off):
    mat=[[ONE if i==j else ZERO for j in range(4)] for i in range(4)]
    for (i,j),q in zip(pairs,off):
        mat[i][j]=mat[j][i]=q
    return mat

def gram_values(box):
    # phi is decreasing on [1,2], so use exact endpoint enclosures.
    return [Interval(cubic(Interval(q.hi,q.hi)).lo,cubic(Interval(q.lo,q.lo)).hi) for q in box]

def test(box):
    h=symmetric(gram_values(box))
    cof=adj(h)
    if min(c.hi for row in cof for c in row)<=0:
        return "cofactor"
    if total(a*b for a,b in zip(h[0],cof[0])).away_from_zero():
        return "determinant"
    c=adj(symmetric(box))
    g=product(product(c,h),c)
    if any(g[i][j].lo>=0 for i,j in pairs):
        return "regularity sign"
    if any((NINE*g[i][j].square()-g[i][i]*g[j][j]).away_from_zero() for i,j in pairs):
        return "regularity equality"
    return None

def cover(initial,limit):
    todo=[initial]
    discarded=Counter()
    untested=[]
    checked=0
    while todo and checked<limit:
        box=todo.pop()
        checked+=1
        reason=test(box)
        if reason:
            discarded[reason]+=1
            continue
        i=max(range(6),key=lambda i:box[i].hi-box[i].lo)
        b=box[i]
        if b.hi-b.lo<=1:
            untested.append(box)
            continue
        t=b.midpoint()
        todo.extend((box[:i]+(Interval(b.lo,t),)+box[i+1:],
                     box[:i]+(Interval(t,b.hi),)+box[i+1:]))
    return dict(checked=checked,discarded=discarded,undecided=len(todo)+len(untested))

def around(values,radius):
    return tuple(Interval(point(n-radius,1000).lo,point(n+radius,1000).hi) for n in values)

# Broad neighborhoods chosen outside the all-95-degree regime in Tran.
# A positive control keeps the exact regular root in its enclosing box.
centers=[(1510,1820,1820,1820,1820,1820),
         (1590,1730,1840,1810,1880,1900),
         (1650,1660,1870,1870,1850,1840),
         (1600,1800,1790,1810,1770,1840),
         (1834,1834,1834,1834,1834,1834)]
result={"denominator":SCALE,"radius_milli":4,"boxes":[]}
for center in centers:
    stats=cover(around(center,4),1600)
    result["boxes"].append(dict(center_milli=center,**stats))
assert result["boxes"][-1]["undecided"]>0,"Known regular root must survive"
Path(__file__).with_name('interior-boxes.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result))

# Additional tests start at genuine tetrahedra of integer coordinates. The
# floating-point inverse only selects a candidate interval; the exact Gram
# enclosure below must verify it before a neighborhood is used.
from itertools import product as cartesian
from math import acos,cos,isqrt,sqrt

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def minus(a,b):
    return tuple(x-y for x,y in zip(a,b))

def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])

def face_normals(verts):
    normals=[]
    for i in range(4):
        p,q,r=[v for j,v in enumerate(verts) if i!=j]
        n=cross(minus(q,p),minus(r,p))
        vol=dot(n,minus(verts[i],p))
        if not vol:return None
        normals.append(n if vol>0 else tuple(-x for x in n))
    return normals

def exact_h(a,b):
    # h=(a.b)/sqrt(aa*bb). Isolate the positive denominator.
    n=dot(a,b)
    sq=dot(a,a)*dot(b,b)
    side=SCALE*isqrt(sq*SCALE*SCALE)
    # The exact scaled expression lies between these two outward values.
    l=n*SCALE**3//(side+SCALE)
    u=-(-n*SCALE**3//side)
    if n<0:
        l=n*SCALE**3//side
        u=-(-n*SCALE**3//(side+SCALE))
    return Interval(l,u)

def witness_boxes():
    made=0
    for p,q,s in cartesian(range(1,5),range(1,5),range(1,4)):
        verts=[(0,0,0),(4,0,0),(1,3,0),(p,q,s)]
        normals=face_normals(verts)
        dots=[dot(normals[i],normals[j])/sqrt(dot(normals[i],normals[i])*dot(normals[j],normals[j])) for i,j in pairs]
        qs=[2*cos(acos(-h)/3) for h in dots]
        if min(qs)>1.69:
            continue
        box=[]
        for q,(i,j) in zip(qs,pairs):
            mid=round(q*100000)
            b=Interval(point(mid-2,100000).lo,point(mid+2,100000).hi)
            h=exact_h(normals[i],normals[j])
            assert cubic(Interval(b.hi,b.hi)).hi<h.lo
            assert cubic(Interval(b.lo,b.lo)).lo>h.hi
            box.append(b)
        reason=test(tuple(box))
        if reason and reason.startswith("regularity"):
            yield dict(vertices=verts,bd_scale=SCALE,box=box,reason=reason)
            made+=1
        if made==5:return

result["geometric_witnesses"]=list(witness_boxes())
assert len(result["geometric_witnesses"])==5
Path(__file__).with_name('interior-boxes.json').write_text(json.dumps(result,indent=2)+'\n')
print("Exact box exclusions around feasible tetrahedral shapes",len(result["geometric_witnesses"]))

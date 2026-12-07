"""Exact Bernstein verification for the zero-weight norm residual factor."""
from fractions import Fraction
from math import comb
from pathlib import Path
import sympy as sp

x,y=sp.symbols('x y')
constant,factors=sp.sympify(Path(__file__).with_name('zero-weight-num.txt').read_text())
assert constant==1 and sorted(power for _,power in factors)==[1,12,12]
f,= [p for p,k in factors if k==1]
difference=sp.Poly(f-f.subs(x,0),x,y).exquo(sp.Poly(x,x,y)).as_expr()
square=243*(y-3)**2*(y+1)**2*(y*y+6*y-3)**2
assert sp.expand(f.subs(x,0)-square)==0
assert 4*sp.Rational(13,14)**3-3*sp.Rational(13,14)<sp.Rational(1,2)
assert sp.Rational(11,13)**2 < sp.Rational(3,4)

def certify(g,xa,xb,ya,yb):
    p=sp.Poly(g.subs({x:xa+(xb-xa)*x,y:ya+(yb-ya)*y},simultaneous=True),x,y)
    n,m=p.degree_list()
    data={power:Fraction(value) for power,value in p.terms()}
    return min(sum(data.get((i,j),0)*Fraction(comb(k,i),comb(n,i))*
                   Fraction(comb(l,j),comb(m,j))
                   for i in range(k+1) for j in range(l+1))
               for k in range(n+1) for l in range(m+1))

# Splitting under a rational height lets the bottom-edge square handle a
# boundary tangency without subdivision near its irrational root.
for numerator in range(2,8):
    cutoff=sp.Rational(numerator,16)
    p=certify(f,0,sp.Rational(1,3),0,cutoff)
    q=certify(difference,0,sp.Rational(1,3),cutoff,sp.Rational(1,2))
    print(str(cutoff),float(p),float(q))
    if min(p,q)>0:
        print("Strict rational certificate",str(cutoff),str(p),str(q))
        break
else:
    raise SystemExit('No rectangle split certified')

"""Input-only numerator and denominator polynomials for one recurrence coefficient."""
from math import comb, factorial
import sympy as s

x, n = s.symbols('x n')

def hasse(p, k):
    return s.Poly.from_dict({(i-k,): c*comb(i,k) for (i,),c in p.terms() if i>=k},
                            x, domain=s.ZZ)

def certificate(f, b, m, power):
    """Evaluate the returned pair at a nonzero root of f of multiplicity m."""
    if not 0 <= power < m <= f.degree():
        raise ValueError('Need 0 <= power < multiplicity <= order')
    h = [hasse(f,m+i) for i in range(m)]
    z = []
    for j in range(m):
        zj = h[0]**j * hasse(b,j)
        for i in range(1,j+1):
            zj -= h[i] * h[0]**(i-1) * z[j-i]
        z.append(zj)
    X = s.Poly(x,x,domain=s.ZZ)
    den = factorial(m-1)*X**(m-1)*h[0]**m
    num = s.Poly(0,x,domain=s.ZZ)
    for j in range(m):
        k=m-1-j
        signed = s.Poly(s.prod(n-i for i in range(k)),n).nth(power)
        num += signed*(factorial(m-1)//factorial(k))*X**j*h[0]**(m-1-j)*z[j]
    return num, den

def weight(p, radius):
    return sum(abs(c)*radius**i for (i,),c in p.terms())

if __name__ == '__main__':
    # Manufacture Laurent expansions from known coefficient polynomials, then
    # independently recover every coefficient, including zero, at every root.
    root=s.sqrt(2)
    examples = [
        [(1,3,2*n**2-4*n+3),(-1,2,n-7)],
        [(root,3,root*n**2+3*n-2),(-root,3,-root*n**2+3*n-2)],
        [(3,3,1),(-2,2,0)]
    ]
    for family in examples:
        f=s.Poly(s.prod((x-a)**m for a,m,_ in family), x,domain=s.ZZ)
        r=f.degree()
        values=[s.simplify(sum(s.sympify(p).subs(n,k)*a**k for a,_,p in family)) for k in range(r)]
        b=s.Poly(sum(f.nth(i)*values[k]*x**(i-1-k) for i in range(1,r+1)
                     for k in range(i)), x, domain=s.ZZ)
        radius=1+max(abs(c) for c in f.all_coeffs())
        for a,m,p in family:
            for j in range(m):
                A,D=certificate(f,b,m,j)
                expected=s.Poly(p,n,extension=True).nth(j)
                assert s.simplify(D.eval(a)) != 0
                assert s.simplify(A.eval(a)-expected*D.eval(a)) == 0
                if expected != 0:
                    # Exact bound in the integer-root and quadratic-root tests.
                    assert abs(expected)*weight(D,radius)*weight(A,radius)**(r-1) >= 1
        print('verified every coefficient and nonzero bound for F =', f.as_expr())

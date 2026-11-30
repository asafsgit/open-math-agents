"""Exact examples for the pole expansion in BOUNDS.md. Requires SymPy."""
import sympy as s

x, t, n = s.symbols("x t n")

def verify(roots, initial):
    f = s.Poly(s.prod((x-a)**m for a,m in roots), x, extension=True)
    order = f.degree()
    assert len(initial) == order
    b = s.Poly(sum(f.nth(i)*initial[j]*x**(i-1-j)
                   for i in range(1,order+1) for j in range(i)), x, extension=True)
    parts = []
    for a,m in roots:
        h = s.Poly(s.expand(f.as_expr().subs(x,a+t)),t,extension=True)
        g = s.Poly(s.expand(b.as_expr().subs(x,a+t)),t,extension=True)
        h0 = h.nth(m)
        assert h0 != 0 and all(h.nth(i)==0 for i in range(m))
        z = []
        for j in range(m):
            z.append(s.simplify(h0**j*g.nth(j)-sum(h.nth(m+i)*h0**(i-1)*z[j-i]
                                                       for i in range(1,j+1))))
        p = s.expand_func(sum(z[j]*s.binomial(n,m-1-j) /
                              (h0**(j+1)*a**(m-1-j)) for j in range(m)))
        parts.append((a,s.Poly(p,n,extension=True)))
    seq = list(initial)
    for k in range(order,3*order+1):
        seq.append(-sum(f.nth(i)*seq[k-order+i] for i in range(order)))
    for k, v in enumerate(seq):
        assert s.simplify(sum(p.eval(k)*a**k for a,p in parts)-v)==0
    print("roots", roots, "initial",initial,"terms verified",len(seq))
    return parts

if __name__ == "__main__":
    verify([(1,3),(-1,2)], [1,2,3,5,7])
    verify([(s.sqrt(2),2),(-s.sqrt(2),2)], [0,1,4,7])
    verify([(s.Rational(1,3),2),(-2,1)], [s.Rational(1,7),0,-3])
    v = verify([(2,2),(-1,1)], [1,2,4])
    assert v[0][1].as_expr()==1 and v[1][1].is_zero

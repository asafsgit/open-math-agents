"""Independent exact-rational check; this is not a Lean acceptance verdict."""
import sympy as s

x, y = s.symbols("x y")

def factor(f, shift):
    return sum(s.Rational(3 ** (r + shift), s.factorial(r + shift)) * f**r
               for r in range(7))

p = s.Poly(s.expand((factor(2*x-y, 1) - factor(2*x-y, 2))
                     * factor(2*y-x, 1)), x, y)
h = sum(c*x**i*y**j for (i, j), c in p.terms() if i+j == 6)
d = s.diff(h, x, 4, y, 2) + 2*s.diff(h, x, 3, y, 3) + s.diff(h, x, 2, y, 4)
assert d == 0
print("Homogeneous degree-six part:", s.factor(h))
print("D(J-J1) at zero:", d)

rho = (2*x-y)**2 * (x+y)**2 * (2*y-x)**2
mass = s.integrate(rho, (x, 0, 3), (y, 0, 3))
moment = s.integrate(x*rho, (x, 0, 3), (y, 0, 3))
assert moment - 2*mass == 0
print("Independent square-integral check:", mass, moment, moment - 2*mass)

"""Symbolic and numerical cross-checks, not a formal proof of MO-362289."""
import sympy as sp
import mpmath as mp

u, c = sp.symbols('u c', real=True)
d = c*c-u*u
g = d**sp.Rational(-1, 2)
assert sp.simplify(sp.diff(g, u) - u*d**sp.Rational(-3, 2)) == 0
assert sp.simplify(sp.diff(g, u, 2) - (c*c+2*u*u)*d**sp.Rational(-5, 2)) == 0
assert sp.expand(c*c*(c*c+2*u*u)-d*d-u*u*(4*c*c-u*u)) == 0
mp.mp.dps = 60
a, b = mp.mpf(2)/3, mp.mpf(1)/3
cc = a/2
def density(s):
    return mp.quad(lambda t: (cc*cc-(s-b/2*mp.cos(t))**2)**(-mp.mpf('0.5')), [0, mp.pi])/mp.pi**2
q0 = density(0)
q2 = mp.quad(lambda t: (cc*cc+2*(b/2*mp.cos(t))**2)/(cc*cc-(b/2*mp.cos(t))**2)**mp.mpf('2.5'), [0, mp.pi])/mp.pi**2
print('symbolic identities: passed')
print('q(center):', mp.nstr(q0, 35))
print('log-density curvature:', mp.nstr(q2/q0, 35))
print('finite-difference cross-check:', mp.nstr((mp.log(density(mp.mpf('1e-8')))-2*mp.log(q0)+mp.log(density(-mp.mpf('1e-8'))))/mp.mpf('1e-16'), 35))
assert q0 > 0 and q2/q0 >= 9

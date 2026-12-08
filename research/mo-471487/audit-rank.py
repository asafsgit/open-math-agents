"""Exact rational checks for the projection argument and sharp examples."""
from random import Random
import sympy as s

rng = Random(471487)

def mat(n, m):
    return s.Matrix(n, m, [rng.randint(-3, 3) for _ in range(n*m)])

def scalar(x):
    return x[0, 0]

def residual(B, X, z):
    u = (s.eye(B.rows) + B*X*B.T).inv() * B*X*z
    return z-B.T*u, u

def term(P, X, z):
    return scalar(z.T * X * (s.eye(P.rows) + P*X).inv() * z)

arbitrary = 0
for n in range(1, 7):
    for count in range(1, 5):
        for trial in range(4):
            A = mat(n, (trial+1) % n + 1)
            X = A*A.T / s.trace(A*A.T) if A != s.zeros(*A.shape) else s.eye(n)/n
            z = mat(n, 1)
            Bs = [mat(n, n) for _ in range(count)]
            values = [residual(B, X, z) for B in Bs]
            R = s.Matrix.hstack(*(r for r, _ in values))
            chosen = list((X*R).rref()[1])
            if chosen:
                V = R[:, chosen]
                G = V.T*X*V
                H = X*V*G.inv()*V.T
                Y = H*X
                assert X-Y == (s.eye(n)-H)*X*(s.eye(n)-H).T
            else:
                Y = s.zeros(n)
            assert Y*R == X*R
            assert Y.rank() <= min(n, count)
            assert s.trace(Y) <= 1
            for B, (r, u) in zip(Bs, values):
                P = B.T*B
                assert residual(B, Y, z) == (r, u)
                assert term(P, Y, z) == term(P, X, z)
                if s.trace(Y):
                    assert term(P, Y/s.trace(Y), z) >= term(P, X, z)
            arbitrary += 1

sharp = 0
for n in range(1, 9):
    # Using ones as z keeps all computations rational. Dividing z by sqrt(n)
    # divides the objective by n and leaves the optimizer fixed.
    z = s.ones(n, 1)
    Xstar = s.eye(n)/n
    Ps, rs = [], []
    for i in range(n):
        e = s.eye(n)[:, i]
        v = 2*z-e
        P = n*(v*v.T + s.eye(n)-e*e.T)
        r = e/2
        assert all(x > 0 for x in P.LDLdecomposition()[1].diagonal())
        assert (s.eye(n)+P*Xstar)*r == z
        Ps.append((P, P.inv()))
        rs.append(r)
    assert sum((r*r.T for r in rs), s.zeros(n)) == s.eye(n)/4
    assert sum(term(P, Xstar, z) for P, _ in Ps) == s.Rational(1, 2)
    for trial in range(8):
        C = mat(n, trial % n + 1)
        X = C*C.T / s.trace(C*C.T) if C != s.zeros(*C.shape) else Xstar
        value = gap = 0
        for (P, P_inv), r in zip(Ps, rs):
            optimal_r = (s.eye(n)+P*X).inv()*z
            delta = r-optimal_r
            value += term(P, X, z)
            gap += scalar(delta.T*(P_inv+X)*delta)
        assert s.Rational(1, 2) - value == gap >= 0
        assert (gap == 0) == (X == Xstar)
        sharp += 1

print(f'{arbitrary} exact checks of the general rank projection')
print(f'{sharp} exact objective and uniqueness checks for sharp instances in dimensions 1–8')

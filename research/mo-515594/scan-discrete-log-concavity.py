"""Scan the stronger discrete Pascal log-concavity inequality with Arb."""

from fractions import Fraction

from flint import arb,ctx
ctx.prec=2048
for q in ['1.000001','1.001','1.01','1.05','1.2','1.5','1.9']:
    r = Fraction(q)
    r = arb(r.numerator) / r.denominator
    N=120
    S=2*N+10
    c=[arb(1)]
    for n in range(1,S+1):
        c.append(c[-1]*(arb(N)/n)**r)
    last={s:arb(1) for s in range(S+1)}
    cur=dict(enumerate(c))
    neg=[]
    nu=0
    for k in range(2,N+1):
        centers = range(k - 1, S - k + 2)
        if any(last[s].contains(0) for s in centers):
            raise ArithmeticError("condensation denominator contains zero")
        values = {s: (cur[s] ** 2 - cur[s - 1] * cur[s + 1]) / last[s] for s in centers}
        for s in range(k, k+6):
            L=(values[s]**2 - (arb(s+k)/s)**r*values[s-1]*values[s+1])
            if L<0:
                neg.append((k,s))
            elif not L>0:
                nu+=1
        last,cur=cur,values
    print(q,'negative',len(neg),neg[:5],'undecided',nu,flush=True)

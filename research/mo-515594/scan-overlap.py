from fractions import Fraction
from flint import arb, ctx
ctx.prec=4096
N=180
S=2*N+2
for q in ['1.000001','1.0001','1.001','1.01','1.05','1.1','1.2','1.5','1.8','1.99']:
    rational=Fraction(q)
    r=arb(rational.numerator)/rational.denominator
    c={0:arb(1)}
    for n in range(1,S+1):
        c[n]=c[n-1]*(arb(N)/n)**r
    prior={s:arb(1) for s in c}
    cases=[]
    count=0
    for k in range(2,N+1):
        new={0:arb(1)}
        for s in range(1,S-k+2):
            if s in prior and s-1 in c and s in c and s+1 in c and not prior[s].contains(0):
                new[s]=(c[s]**2-c[s-1]*c[s+1])/prior[s]
                if new[s]<0:
                    cases.append((k,s))
                elif new[s].contains(0):
                    count+=1
            else:
                count+=1
        prior,c=c,new
    if cases:
        margin=max(s-k for k,s in cases)
        print(q,'negative',len(cases),'nearest',margin,[pair for pair in cases if pair[1]-pair[0]==margin][:8],'undecided',count,flush=True)
    else:
        print(q,'no negative cases, undecided',count,flush=True)

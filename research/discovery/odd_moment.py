"""Rational endpoint checks only. These do not establish a zero-free region."""
from fractions import Fraction as F
from math import factorial
P=90000
def exp_lower(n):
    return sum(F(n**k,factorial(k)) for k in range(40))
# At p=P these imply log p<12, log(30p)<15 and p^(1/50)<1.3.
assert exp_lower(12)>P and exp_lower(15)>30*P and F(13,10)**50>P
assert P>3**10 and 44**3<P
K=F(26,25)
assert F(101,99)*F(100,99)<K and F(100,99)<K
# Trivial zeros, kernel pole, omitted Euler factors, prime powers, prime 29.
extras=F(9,P)+F((15+20)*24+100,P**2)+F(4*24,P)+F(24,44)+F(4,P)
assert extras<1
A=K*F(13,10)*(F(15,2)+5)+1
assert A<18 and F(1,18)-A/P>F(1,19) and 19**2*A*A<2*P
print('extras/p <',extras,'< 1')
print('A(P) <',A,'< 18')
print('19^2 * 18^2 =',19**2*18**2,'<',2*P)
# Odd moment by residue counts: independent pair count on small prime moduli.
from itertools import product
checked=0
for p in (3,5,7,11):
    for m in product(range(3),repeat=p-1):
        pairs=sum(m[i]*m[-1-i] for i in range(p-1))
        even4=(p-1)*sum((m[i]+m[-1-i])**2 for i in range(p-1))
        odd4=(p-1)*sum((m[i]-m[-1-i])**2 for i in range(p-1))
        assert even4-odd4==4*(p-1)*pairs and even4>=4*sum(m)**2
        checked+=1
print('Passed residue-array regression cases:',checked)
# Cover [1/2,7/8] in 24 closed intervals. Count at the left endpoint,
# bound p^(4 beta) at the right endpoint.
powers=[4*F(i+1,64)+F(5,2)*(1-F(i,64)) for i in range(32,56)]
assert len(powers)==24 and max(powers)<F(31,8)
print('Maximum exponent for the summed zero contribution:',max(powers))

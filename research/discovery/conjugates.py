from itertools import permutations, combinations
from fractions import Fraction
from math import comb

for n in range(3,9):
    # Gram vectors e1,e1,e2,...,e(n-1)
    v = [0]+list(range(n-1))
    support = [s for s in permutations(range(n))
               if all(v[i]==v[s[i]] for i in range(n))]
    assert len(support)==2
    sums = [sum(all(i==s[i] or i in pair for i in range(n))
                for s in support) for pair in combinations(range(n),2)]
    avg = Fraction(sum(sums), len(sums))
    assert sums==[2]+[1]*(comb(n,2)-1)
    assert avg==1+Fraction(1,comb(n,2)) < sums[0]==len(support)
    print(n, len(support), sums[0], avg)

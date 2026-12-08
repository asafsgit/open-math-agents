"""Compare the segmented scan with independent factorization on small intervals."""
from pathlib import Path
import subprocess
import sys
from math import prod
from sympy import factorint

exe = Path(sys.argv[1]).resolve()
known = 160150258573

def core(n):
    return prod(int(p) for p,e in factorint(n).items() if e % 2)

def scanned(lo, hi):
    rows = subprocess.check_output([exe, str(hi), str(lo)], text=True).splitlines()
    return [int(row.split()[1]) for row in rows if row.startswith('hit ')]

assert [core(known + i) for i in range(4)] == [57493, 2894, 191287, 601]
for lo, hi in [(1, 50000), (known-1000, known+1000), (999999999000, 1000000001000)]:
    cores = [core(n) for n in range(lo, hi+4)]
    expected = [n for n in range(lo, hi+1) if max(cores[n-lo:n-lo+4])**2 < n]
    assert expected == scanned(lo,hi), (lo,hi,expected)
    print(f'Independent trial factorization agrees on [{lo}, {hi}]: {expected}')

assert known in scanned(known-(1<<28)+1, known+1)
print('Known witness recovered across the end of a block')

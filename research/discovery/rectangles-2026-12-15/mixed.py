"""Make inputs for the shared solver from the integer replay of branch.py."""
from pathlib import Path
P=[(76,17),(56,25),(55,24),(40,36)]
rows=Path('data').read_text().splitlines()
n=int(rows[0])
fourths=[tuple(map(int,line.split())) for line in Path('survivors.txt').read_text().splitlines()]
assert len(set(fourths))==len(fourths)==91
assert set(fourths)<=set(tuple(map(int,r.split()[:8])) for r in rows[n+2:])
def state(cut):
    assert len(cut)==8
    s=[]
    for (a,b),i,j in zip(P,cut[::2],cut[1::2]):
        assert 0<=i<=a and 0<=j<=b
        for u,v in [(a-i,j),(i,b-j)]:
            if u*v:s.append((max(u,v),min(u,v)))
    return sorted(s,key=lambda q:-q[0]*q[1])
if __name__=='__main__':
    with open('inputs','w') as out:
        print(*rows[:n+2],sep='\n',file=out)
        for cut in fourths:
            s=state(cut)
            print(*cut,len(s),*sum(s,()),file=out)

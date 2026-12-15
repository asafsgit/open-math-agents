from mixed import *
from math import comb
from itertools import accumulate
def table(row):
    a,b,h,g,c,f=map(int,row.split())
    return (a,b),(h,g,c,f)
prices=dict(map(table,rows[1:n+1]))
h,g,f,*bound=map(int,rows[n+1].split())
def ok(v,kind):
    rep=[(max(a,b),min(a,b)) for a,b in v if a*b]
    if any(p not in prices for p in rep):return False
    if sum(a*b for a,b in rep)>729:return False
    stars=sorted((a for a,b in rep for _ in range(b)),reverse=True)
    if any(x>y for x,y in zip(accumulate(stars),bound)):return False
    return all(sum(prices[p][k] for p in rep)<=maxval for k,maxval in [(kind,[h,g][kind]),(2,1298),(3,f)])
def outcomes(a,b,i,j):
    assert 0<=i<=a and 0<=j<=b
    return [(i,j)],[(a-i,b-j)],[(i,b-j),(a-i,j)]
def valid(sub):
    return all(ok(sum(q,[]),int(idx==2)) for idx,q in enumerate(zip(*sub)))
def verify(file):
    answers=Path(file).read_text().splitlines()
    assert len(answers)==91
    excluded=[]
    for line,(idx,cut) in zip(answers,enumerate(fourths,1)):
        number,status,steps,*coords=line.split()
        assert int(number)==idx
        if status=='excluded':excluded.append(idx);continue
        assert status=='pass'
        s=state(cut)
        assert len(coords)==2*len(s)
        assert valid([outcomes(a,b,int(i),int(j)) for (a,b),i,j in zip(s,coords[::2],coords[1::2])])
    print(file,'verified witnesses',91-len(excluded),'excluded',excluded)
    return excluded
def history(sub):
    val=0
    for kind,items in enumerate(sub):
        for a,b in items:
            if not a*b:continue
            p=max(a,b),min(a,b)
            if p not in prices:return 10**15
            val+=prices[p][int(kind==2)]
    return val
def check_rejection(idx):
    s=state(fourths[idx-1])
    options=[]
    excess=2*h+g
    for a,b in s:
        opts=[outcomes(a,b,i,j) for i in range(a+1) for j in range(b+1)]
        low=min(map(history,opts))
        excess-=low
        options.append([(history(o)-low,o) for o in opts])
    options=[[(x,o) for x,o in row if x<=excess] for row in options]
    options.sort(key=len)
    print(idx,'area',sum(a*b for a,b in s),'slack',excess,'options',list(map(len,options)),flush=True)
    def rec(t,slack,sub):
        if t==len(s):
            assert not valid(sub)
            return 1
        return sum(rec(t+1,slack-x,sub+[o]) for x,o in options[t] if x<=slack)
    print('Full labeled cuts within total history budget',rec(0,excess,[]))
if __name__=='__main__':
    assert verify('initial')==[24]
    check_rejection(24)

def check_depth(file):
    d=Path('depth').read_text().splitlines()
    k=int(d[0])
    t={}
    for row in d[1:k+1]:
        a,b,*vals=map(int,row.split())
        t[a,b]=vals
    caps=list(map(int,d[k+1].split()))
    def split(v,s):
        assert len(s)==len(v)*2
        q=[[],[],[]]
        for (a,b),i,j in zip(v,s[::2],s[1::2]):
            for u,items in zip(q,outcomes(a,b,i,j)):
                u.extend((max(x,y),min(x,y)) for x,y in items if x*y)
        assert sum(a*b for a,b in v)==sum(a*b for u in q for a,b in u)
        return q
    def final(u,kind,r):
        assert sum(a*b for a,b in u)<=243
        assert sum(2*a*b-a-b for a,b in u)<=406
        stars=sorted((a for a,b in u for _ in range(b)),reverse=True)
        assert all(x<=y for x,y in zip(accumulate(stars),caps[8:]))
        for j in [2*kind+r,4+r,6+r]:
            assert sum(t[p][j] for p in u)<=caps[j]
    answers=Path(file).read_text().splitlines()
    assert len(answers)==91
    by={'excluded':[],'unknown':[],'pass':[]}
    for idx,(line,cut) in enumerate(zip(answers,fourths),1):
        first,*rest=line.split('|')
        number,status,steps,*coords=first.split()
        assert int(number)==idx
        by[status].append(idx)
        if status!='pass':continue
        assert len(rest)==3
        ch=split(state(cut),list(map(int,coords)))
        for j,(u,move) in enumerate(zip(ch,rest)):
            assert ok(u,int(j==2))
            u.sort(key=lambda p:(p[0]*p[1],p),reverse=True)
            for r,q in enumerate(split(u,list(map(int,move.split())))):
                final(q,int(j==2),int(r==2))
    print('Depth two verified witnesses',len(by['pass']),'excluded',by['excluded'],'unknown',by['unknown'])
if __name__=='__main__':check_depth('deep-results.txt')

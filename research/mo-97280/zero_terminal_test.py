from itertools import product

def transition(p, state, a):
 active,q=state
 for b in range(p):
  values={j:a-j*b-q[j-1] for j in set(active)|{p-1}}
  hits=[j for j in active if values[j]%p==p-1]
  rem=tuple(j for j in active if j not in hits)
  nq=tuple(-(values[j]//p) if j in rem or j==p-1 else 0 for j in range(1,p))
  yield b,len(hits)%2,(rem,nq)

for p,m in [(3,4),(5,3),(7,3)]:
 cases=0; failures=[]
 for digits in product(range(p-1),repeat=m):
  for target in range(1,1<<(m-1)):
   if target.bit_count()>p-1: continue
   states={(tuple(range(1,p)),(0,)*(p-1)):()}
   for i,a in enumerate(digits):
    nxt={}
    for st,path in states.items():
     for b,bit,new in transition(p,st,a):
      if bit==((target>>i)&1): nxt.setdefault(new,path+(b,))
    states=nxt
   good=[(st,path) for st,path in states.items() if sum(st[1][j-1]==0 for j in st[0])%2==0 and any(path)]
   cases+=1
   if not good: failures.append((digits,target))
 print(f'p={p}, m={m}: cases={cases}, no zero-leading-digit completion={len(failures)}, first={failures[:1]}')

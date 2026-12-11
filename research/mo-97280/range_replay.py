def step(p,state,a):
 active,q=state
 for b in range(p):
  vals={j:a-j*b-q[j-1] for j in set(active)|{p-1}}
  hits=tuple(j for j in active if vals[j]%p==p-1)
  rem=tuple(j for j in active if j not in hits)
  nq=tuple(-(vals[j]//p) if j in rem or j==p-1 else 0 for j in range(1,p))
  yield b,hits,(rem,nq)
for p,seq,a in [(5,[(0,1),(1,1)],3),(7,[(0,1),(2,1)],0)]:
 states={(tuple(range(1,p)),(0,)*(p-1))}
 for inp,out in seq:
  states={nxt for st in states for _,hits,nxt in step(p,st,inp) if len(hits)%2==out}
 escape=sum(any(len(hits)%2==1 for _,hits,_ in step(p,st,a)) for st in states)
 traps=len(states)-escape
 print(f'p={p} states with max-label borrow retained={len(states)} odd-hit-capable={escape} trapped={traps}')

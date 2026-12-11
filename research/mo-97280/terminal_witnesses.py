def step(p,state,a):
 active,q=state
 for b in range(p):
  vals={j:a-j*b-q[j-1] for j in set(active)|{p-1}}
  hits=tuple(j for j in active if vals[j]%p==p-1)
  rem=tuple(j for j in active if j not in hits)
  nq=tuple(-(vals[j]//p) if j in rem or j==p-1 else 0 for j in range(1,p))
  yield b,hits,(rem,nq)
for p,inputs in [(5,(0,1,3,0,p if False else 4)),(7,(0,2,0,0,6))]:
 states={(tuple(range(1,p)),(0,)*(p-1)):()}
 for a,bit in zip(inputs,(1,1,1,0,0)):
  nxt={}
  for st,path in states.items():
   for b,hits,ns in step(p,st,a):
    if len(hits)%2==bit: nxt.setdefault(ns,path+(b,))
  states=nxt
 accept=[(st,path) for st,path in states.items() if st[1][-1]==0 and any(path)]
 assert accept
 st,path=accept[0]
 A=sum(a*p**i for i,a in enumerate(inputs)); k=sum(b*p**i for i,b in enumerate(path))
 assert 0<(p-1)*k<=A
 def f(x):
  for i in range(len(inputs)+1):
   if x%p==p-1:return 1<<i
   x//=p
  return 0
 z=0
 for j in range(1,p): z ^= f(A-j*k)
 assert z==7
 print(f'p={p} A={A} k={k} xor={z} accepted_states={len(accept)} total_states={len(states)}')

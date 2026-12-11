from collections import deque
for p in (5,7):
 init=(tuple(range(1,p)),(0,)*(p-1)); Q=deque([(init,())]); seen={init}; result=None
 def options(state,a):
  active,q=state
  for b in range(p):
   vals={j:a-j*b-q[j-1] for j in active}; hits=tuple(j for j,v in vals.items() if v%p==p-1)
   rem=tuple(j for j in active if j not in hits);nq=tuple((-vals[j]//p if False else -(vals[j]//p)) if j in rem else 0 for j in range(1,p))
   yield b,hits,(rem,nq)
 while Q:
  state,path=Q.popleft();active,q=state
  if len(active)>0 and len(active)%2==0:
   for a in range(p-1):
    if all(len(hits)%2==0 for b,hits,_ in options(state,a)):
     result=(state,path,a); break
  if result: break
  if len(path)>=7: continue
  for a in range(p-1):
   for b,hits,nxt in options(state,a):
    if nxt not in seen: seen.add(nxt);Q.append((nxt,path+((a,b,len(hits)%2),)))
 if result:
  state,path,a=result
  states={init}
  for x,b,bit in path:
   states={nxt for st in states for _,hits,nxt in options(st,x) if len(hits)%2==bit}
  escaping=sum(any(len(h)%2==1 for _,h,_ in options(st,a)) for st in states)
  print('p',p,'path (a,b,parity)',path,'trap state',state,'next a',a,'alternatives',len(states),'with odd hit',escaping)
 else: print('p',p,'no trap depth 7; states',len(seen))

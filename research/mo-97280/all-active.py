from collections import deque
for p in (3,5,7):
    # Preserve all active labels: no first hit has occurred.
    start=(0,)*(p-1); queue=deque([(start,())]); seen={start}
    witness=None
    while queue:
        q,path=queue.popleft()
        for a in range(p-1):
            for b in range(p):
                vals=[a-j*b-q[j-1] for j in range(1,p)]
                if any(v%p==p-1 for v in vals): continue
                nq=tuple(-(v//p) for v in vals)
                if nq not in seen:
                    seen.add(nq);queue.append((nq,path+((a,b),)))
        if p==7 and len(seen)>300000: break
    print('p',p,'states',len(seen),'complete',not queue,'target_3_reachable',(0,2) in seen if p==3 else 'n/a')
    if p==3: print('states:',sorted(seen))

import itertools
for p in (3,5,7):
 n=0
 for q in itertools.product(*(range(j+1) for j in range(1,p))):
  for mask in range(1<<(p-1)):
   J=[j for j in range(1,p) if mask>>(j-1)&1]
   actual=[j for j in J if (p-1-q[j-1])%p==p-1]
   expected=[j for j in J if q[j-1]==0]
   assert actual==expected
   assert all((p-1-q[j-1])//p==0 for j in range(1,p))
   n+=1
 print(f'p={p}: {n} borrow/active configurations passed')

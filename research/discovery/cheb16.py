from math import isqrt
def leg(a,p):return pow(a,(p-1)//2,p)
count=blocked=0
for p in range(3,80,2):
 if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
 for c in range(1,p):
  if leg(c,p)!=1 or (leg(-1,p)==1 and leg(4-c,p)==1):continue
  blocked+=1
  a,b=(1,0),(1,1)
  visited=set()
  while (a,b,len(visited)%2) not in visited:
   visited.add((a,b,len(visited)%2))
   if len(visited)%2:assert b!=(1,p-1),(p,c)
   u,v=b
   a,b=b,((2*(u+c*v)-a[0])%p,(2*(u+v)-a[1])%p)
  count+=len(visited)
print(blocked,count)

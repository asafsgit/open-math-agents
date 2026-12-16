# Square lattice, n vertices. Ignore consecutive contacts.
maps=[set() for _ in range(12)]
def visit(path,contacts):
    n=len(path)
    maps[n].add(contacts)
    if n==11:return
    for d in (1,-1,1j,-1j):
        q=path[-1]+d
        if q in path:continue
        new=tuple((j,n) for j,p in enumerate(path[:-1]) if abs(q-p)==1)
        assert all((n-j)%2==1 for j,_ in new)
        visit(path+[q],contacts+new)
visit([0],())
print([len(s) for s in maps[1:]])
for n in (5,6):print(n,sorted(maps[n]))

import itertools
for p in (3,5,7):
    n=0; even_block=None
    for a in range(p-1):
        for q in itertools.product(*(range(j+1) for j in range(1,p))):
            r=[((a+1-q[j-1])*pow(j,-1,p))%p for j in range(1,p)]
            for mask in range(1,1<<(p-1)):
                J=[j for j in range(1,p) if mask>>(j-1)&1]
                m=[sum(r[j-1]==b for j in J) for b in range(p)]
                assert sum(x%2 for x in m)%2 == len(J)%2
                if len(J)%2: assert any(x%2 for x in m)
                elif not any(x%2 for x in m) and even_block is None: even_block=(a,q,J,m)
                n+=1
    print('p',p,'cases',n,'first even obstruction',even_block)

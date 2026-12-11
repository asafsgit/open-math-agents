import itertools
for p in (2,3,5,7):
    count = 0
    for a in range(p-1):
        for q in itertools.product(*(range(j+1) for j in range(1,p))):
            residues = [((a+1-q[j-1])*pow(j,-1,p))%p for j in range(1,p)]
            for mask in range(1,1<<(p-1)):
                active = [j for j in range(1,p) if mask>>(j-1)&1]
                frequencies = [sum(residues[j-1] == b for j in active) for b in range(p)]
                for b in range(p):
                    hits = sum((a-j*b-q[j-1])%p==p-1 for j in active)
                    assert hits == frequencies[b]
                assert frequencies.count(0) >= p-len(active)
                count += 1
    print(f'p={p}: {count} states/subsets checked')

from itertools import product

P = 7

def choices(a, active, carries):
    for d in range(P):
        values = {j: a + j*d + carries[j] for j in active}
        hits = [j for j in active if values[j] % P == P-1]
        if len(hits) == 1:
            j = hits[0]
            yield d, j, {x: values[x] // P for x in active if x != j}

def options(word, i, active, carries, depth):
    if i == len(word) or depth == 0:
        return True
    return any(options(word, i+1, active-{j}, c, depth-1)
               for _, j, c in choices(word[i], active, carries))

def solve(word, lookahead=None):
    def go(i, active, carries):
        if i == len(word):
            return []
        for d, j, c in choices(word[i], active, carries):
            if lookahead is not None and not options(word, i+1, active-{j}, c, lookahead):
                continue
            tail = go(i+1, active-{j}, c)
            if tail is not None:
                return [(d, j)] + tail
            if lookahead is not None:
                return None
        return None
    return go(0, set(range(1,P)), {j:0 for j in range(1,P)})

for word in product(range(P-1), repeat=P-1):
    if solve(word, 3) is None:
        solution = solve(word)
        if solution is not None:
            print('base', P, 'low-to-high input', word)
            print('three-step lookahead fails; exhaustive solution', solution)
            active, carries = set(range(1,P)), {j:0 for j in range(1,P)}
            for i in range(len(word)):
                viable = [(d,j,c) for d,j,c in choices(word[i],active,carries)
                          if options(word,i+1,active-{j},c,3)]
                if not viable:
                    print('greedy stops at position', i)
                    break
                d,j,c = viable[0]
                print('greedy position, digit, label:', i,d,j)
                active.remove(j)
                carries = c
            a = sum(v*P**i for i,v in enumerate(word))
            k = sum(d*P**i for i,(d,_) in enumerate(solution))
            for i, (_,label) in enumerate(solution):
                x = a + label*k
                hits = [t for t in range(len(word)) if (x//P**t)%P == P-1]
                assert hits and hits[0] == i, (label,hits,i)
            print('independent integer replay: all six first-hit positions match')
            break
else:
    print('No counterexample among', (P-1)**(P-1), 'input words')

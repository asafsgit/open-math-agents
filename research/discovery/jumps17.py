# A257883. Bit i of D encodes increment i-N. Limit covers all negative jumps.
def walk(x,d,steps):
    N=3*steps+abs(d)+x
    A=1<<x
    D=1<<(N+d)
    initial=[x]
    for k in range(2,steps+1):
        assert x<N
        free=~(A|(D>>(N-x))|1)
        y=(free&-free).bit_length()-1
        assert y>0 and not (A>>y)&1 and not (D>>(N+y-x))&1
        if y-x==-19458: print("hit",k,x,y)
        if k>100000 and y-x==-19458:break
        D|=1<<(N+y-x)
        A|=1<<y
        x=y
        if k<=68:initial.append(y)
        if k in (100,1000,10000,50000,100000):
            def gap(mask):return ((mask+1)&~mask).bit_length()-1
            print(k,gap(A|1),1+gap(D>>(N+1)),N-((~D)&((1<<N)-1)).bit_length()+1)
    return initial
if __name__=='__main__':
    print(walk(0,0,200000))

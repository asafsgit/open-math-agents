from branch import *
import runpy
runpy.run_path("mixed.py",run_name="__main__")
with open('depth','w') as out:
    print(len(blocks(5)),file=out)
    for p in blocks(5):
        print(*p,*[C[i][p] for i in range(4,8)],R[2][p],R[3][p],S[2][p],S[3][p],file=out)
    print(*[B[i] for i in range(4,8)],H[2],H[3],D[2],D[3],*limit(5),file=out)
    print(open('inputs').read(),file=out)

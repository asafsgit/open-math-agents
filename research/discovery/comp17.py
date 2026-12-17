def run(strip):
    a=[0]
    bits='0'
    used={0}
    for n in range(1,210):
        x=1
        while True:
            s=x+a[-1]
            c=format(s,'b').translate(str.maketrans('01','10'))
            if strip: c=c.lstrip('0') or '0'
            if x not in used and c not in bits: break
            x+=1
        a.append(x)
        used.add(x)
        bits+=format(x,'b')
    return a
for strip in (True,False):
    a=run(strip)
    print(strip,a[:8],a.index(1) if 1 in a else None)
prefix = [0,2,6,5,3,8,14,18,20,12,24,23,9,27,37,10,22,25,7,40,39,52,42,49,15,  32,59,35,56,38,53,41,50,44,47,81,13,78,16,75,57,34,94,61,30,98,60,31,  97,58,33,122,63,28,127,55,36,126,65,118,67,95,88,74,109,76,86,99,84,101,82,80,103,187]
assert run(True)[:len(prefix)] == prefix
print(len(prefix))

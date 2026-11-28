import numpy as np
rng=np.random.default_rng(2)
def ratio(v,p,top):
    m=(p*v).sum(); s=np.sqrt((p*(v-m)**2).sum()); return (top-m)/s
best=1e9
for trial in range(300000):
    n=rng.integers(3,5)
    x=np.sort(rng.random(n)*4)
    p=rng.dirichlet(np.ones(n)*rng.choice([0.3,1,3]))
    c=rng.random()*4; a=rng.random()*3
    f=lambda t: -a*(t-c)**2   # concave, not monotone
    fx=f(x)
    if np.ptp(fx)<1e-9: continue
    d=ratio(x,p,x[-1])-ratio(fx,p,f(x[-1]))
    if d<best: best=d; print(d,x,p,a,c,flush=True)

import numpy as np
rng=np.random.default_rng(1)
def ratio(v,p):
    m=(p*v).sum(); s=np.sqrt((p*(v-m)**2).sum()); return (v.max()-m)/s
best=1e9
for trial in range(200000):
    n=rng.integers(3,6)
    x=np.sort(rng.random(n)*rng.choice([1,10]))
    p=rng.dirichlet(np.ones(n)*rng.choice([0.3,1,3]))
    # concave nondecreasing f: min of affine with nonneg slopes, or random power
    k=rng.integers(1,4); a=rng.random(k)*3; b=rng.random(k)*3
    f=np.min(np.outer(x,a)+b,axis=1)
    if np.ptp(f)<1e-9: continue
    d=ratio(x,p)-ratio(f,p)
    if d<best: best=d; print(d,x,p,a,b,flush=True)

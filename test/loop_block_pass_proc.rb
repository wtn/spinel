n = 0
pr = proc { n += 1; raise StopIteration if n > 2 }
p loop(&pr)
p n

def run(&b) = loop(&b)
m = 0
p(run { m += 1; raise StopIteration if m > 3; m })
p m
p run.class

def lp(q) = loop(&q)
k = 0
q = [nil, proc { k += 1; raise StopIteration, "done" if k > 1 }][ARGV.size]
p lp(q).class
q = [nil, proc { k += 1; raise StopIteration, "done" if k > 3 }][ARGV.size + 1]
p lp(q)
p k
z = 0
lam = lambda { z += 1; raise StopIteration if z == 4 }
p loop(&lam)
p z
e = loop(&nil)
p e.class
p e.size

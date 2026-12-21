# a send that forwards a block reaches Kernel's output functions, which leave the block unused
def t(n, x, &b) = send(n, x, &b)
t(:puts, "a") { raise "no" }
t(:puts, "b")
t(:print, "c\n") { }
t(:p, 1) { }
t(:pp, :two) { }

def u(n, *a, &b) = __send__(n, *a, &b)
u(:puts, "d", "e") { }

# the value of a call given a block it does not use
def v(x, &b) = [puts(x, &b), print(x, "\n", &b), p(x, &b), pp(x, &b)]
p v("f")
p v("g") { raise "no" }

# a literal block is unused the same way
q = p(2) { raise "no" }
r = pp("h") { }
p q, r

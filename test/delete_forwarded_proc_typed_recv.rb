# delete(v, &b) through a forwarder whose receiver is one typed Array or
# Hash: an element deleted answers itself, and a value not there answers
# the forwarded proc's call with it, or nil without one
pb = proc { |x| [:none, x] }
def dd(a, x, &b) = a.delete(x, &b)
def snd(o, m, *a, &b) = o.__send__(m, *a, &b)
a = [1, 2, 2, 3]
p dd(a, 9, &pb), dd(a, 2, &pb), dd(a, 7), dd(a, 7) { :blk }, a
f = [1.5, 2.0]
p dd(f, 2.0, &pb), dd(f, 9.5, &pb), dd(f, "x", &pb), f
s = ["a", "b"]
p dd(s, "a", &pb), dd(s, "z", &pb), s
h = { a: 1 }
p dd(h, :z, &pb), dd(h, :a, &pb), h
p snd([1, 2], :delete, 9, &pb), snd([1, 2], :delete, 1, &pb)
f = [1.5, 2.0, 3.0]
p dd(f, 2, &pb), dd(f, 3, &pb), dd(f, 7, &pb), f
i = [1, nil, 2]
p dd(i, nil, &pb), dd(i, 2.0, &pb), dd(i, 9, &pb), i
n = [1, 2]
p dd(n, 1) { :x }, n

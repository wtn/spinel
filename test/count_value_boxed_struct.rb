# count(v) and count's arity error on a receiver read out of a container
S = Struct.new(:a, :b, :c)
D = Data.define(:x)

def via(o, a) = (o.count(*a) rescue [$!.class, $!.message])
def one(o, v) = (o.count(v) rescue [$!.class, $!.message])
def bare(o) = (o.count rescue [$!.class, $!.message])

xs = [S.new(1, 2, 2), [1, 2, 2], {1 => 2}, 1..3, D.new(1), nil, "abc"]
p one(xs[0], 2), one(xs[0], 3), bare(xs[0])
p via(xs[0], [2]), via(xs[0], [])
p via(xs[1], [2, 3]), via(xs[2], [1, 2]), via(xs[0], [1, 2]), via(xs[3], [1, 2])
p via(xs[5], [1, 2]), via(xs[6], ["a", "b"])
p one(xs[4], 1), bare(xs[4])

# A Method given as the block of each_slice(n).map takes each slice.
class O; def m(x) = x; def len(x) = x.length; end
def m(x) = x
o = O.new
p [1,2,3].each_slice(2).collect(&o.method(:m))
p [1,2,3].each_slice(2).map(&o.method(:len))
p [1,2,3].each_cons(2).map(&o.method(:m))
p %w[a b c].each_slice(2).map(&method(:p))
p [1,2,3].each_slice(2).map(&method(:Array))
p [1,2,3].each_slice(2).map(&[10,20,30].method(:include?))
n = ARGV.size + 2
p [1.5, 2.5, 3.5].each_slice(n).map(&method(:m))
p({a: 1, b: 2, c: 3}.each_slice(n).map(&method(:m)))
x = [[1, "a"], 1..3][ARGV.size]
p x.each_slice(2).map(&method(:m))
p (1..0).each_slice(2).map(&method(:m))
f = method(:m)
f = o.method(:len) if ARGV.size > 0
p [1,2,3].each_slice(2).map(&f)
def two(a, b) = a * 10 + b
p [1,2,3,4].each_slice(2).map(&method(:two)) rescue p $!.class
p m(5) + 1
s = [1,2,3].each_slice(2).map(&method(:m))
p s.length, s.first.sum, s.flatten
p [1,2,3].each_slice(0).map(&method(:m)) rescue p $!.class

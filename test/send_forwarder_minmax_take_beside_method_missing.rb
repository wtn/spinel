# minmax, take, first(n) and last(n) through a forwarder `o.__send__(n, *a,
# &b)`, in a program with a class that has a method_missing: a call given
# no block is the blockless call.

class Hook
  def method_missing(n, *a, &b) = [:hook, n]
end
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)

a = [3, 1, 2]
p fwd(a, :minmax), fwd(a, :minmax) { |x, y| y <=> x }
p fwd(a, :take, 2), fwd(a, :first, 2), fwd(a, :last, 2)
p fwd({ a: 1, b: 2 }, :minmax), fwd(1..4, :take, 3)
p fwd(Hook.new, :minmax), fwd(Hook.new, :take, 1)
xs = [[3, 1, 2], Hook.new]
def g(o, &b) = o.minmax(&b)
p g(xs[0]), g(xs[0]) { |x, y| y <=> x }

# first, last and take with a block handed on (`o.first(n, &b)`) over a
# value that is an Array in one call and an object whose class has a
# method_missing in another: the call the split leaves for the Array reads
# its elements, the block unused as a builtin leaves it, and the object's
# call goes to its method_missing.
class Hook
  def method_missing(n, *a) = [:hook, n, a]
end

def g(o, n, &b) = o.first(n, &b)
def l(o, n, &b) = o.last(n, &b)
def k(o, n, &b) = o.take(n, &b)
def f(o, &b) = o.first(&b)

xs = [[3, 1, 2], Hook.new]
p g(xs[0], 2), g(xs[1], 2)
p l(xs[0], 2), l(xs[1], 2)
p k(xs[0], 2), k(xs[1], 2)
p f(xs[0]), f(xs[1])
p g(xs[0], 2) { |x| x }

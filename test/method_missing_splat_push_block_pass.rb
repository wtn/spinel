# push, append, unshift and concat with a splat and a `&b` pass, in a
# program that defines method_missing: the splat spreads, in the hook's
# forward and in a plain method.
class W
  def initialize(o) = @o = o
  def method_missing(m, *a, &b) = @o.__send__(m, *a, &b)
end

def f(w)
  w.push(4)
  w.size
end

def g(w) = w.push(5, 6, 7, 8, 9)

def fwd(o, *a, &b) = o.push(*a, &b)

def fwd_stmt(o, *a, &b)
  o.unshift(*a, &b)
  o
end

p f(W.new([1, 2, 3]))
p g(W.new([1])).size
w = W.new([10])
p w.push(11), w.size
p w.unshift(9)
p w.concat([12], [13])
p w.append(14, 15, 16, 17)
p w.push
p w.first, w.last, w.size
p fwd([1], 2, 3), fwd([1]), fwd([1], 4, 5, 6, 7, 8)
p fwd([1], 2) { 0 }
p fwd_stmt([1], 2, 3, 4, 5, 6)

# sum, a name a builtin takes zero or one argument for, beside a program
# class with its own `sum(*a)`: a splat forwarded to a value of either kind
# takes the builtin's call for an Array, a Hash or a Range and the class's
# method for its object, directly and through a send forwarder.
def fs(o, *a) = o.sum(*a)
def fwd(o, m, *a, &b) = o.__send__(m, *a, &b)
def t = (yield) rescue [$!.class, $!.message]

class Own
  def method_missing(n, *a) = [:own_mm, n]
  def sum(*a) = [:own_sum, a]
end

class Hook
  def method_missing(n, *a, &b) = [:hook, n, a]
end

vals = [[1, 2, 3], Own.new, (1..3), { a: 1 }, Hook.new]
vals.each do |o|
  p [t { fs(o, 5) }, t { fs(o) }, t { fwd(o, :sum, 5) }, t { fwd(o, :sum) }]
end
p fwd(vals[1], :sum) { |x| x }
p fwd(vals[0], :sum) { |x| x * 2 }


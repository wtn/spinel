# sum through a forwarder `o.__send__(n, *a, &b)` whose receiver is boxed
# (an Array here, an object of the program elsewhere): the splatted
# arguments are sum's initial value when there is one, and none is 0; a
# call given no block adds the elements.

def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)
class Hook
  def method_missing(n, *a) = [:hook, n, a]
end

a = [3, 1, 2]
p fwd(a, :find_index) { |x| x == 1 }
p fwd(a, :sum) { |x| x * 10 }
p fwd(a, :sum, 100) { |x| x * 10 }
p fwd(a, :sum, 0.5) { |x| x }
p fwd(a, :sum), fwd(a, :sum, 10)
p fwd({ a: 1, b: 2 }, :sum, 0) { |k, v| v }
p fwd(1..4, :sum) { |x| x * x }
p((fwd(a, :sum, 1, 2) { |x| x } rescue [$!.class, $!.message]))
p fwd(Hook.new, :nope)

# a forwarded proc, with no seed, an Integer or a Float seed, and two seeds
def t = (yield) rescue [$!.class, $!.message]
xs = [[1, 2, 3], { a: 1, b: 2 }, 1..4]
xs.each_index do |i|
  o = xs[i]
  blk = i == 1 ? proc { |k, v| v } : proc { |x| x * 10 }
  p [i, t { fwd(o, :sum) }, t { fwd(o, :sum, 5) }, t { fwd(o, :sum, 0.5) }, t { fwd(o, :sum, 1, 2) }]
  p [i, t { fwd(o, :sum, &blk) }, t { fwd(o, :sum, 5, &blk) }, t { fwd(o, :sum, 0.5, &blk) }, t { fwd(o, :sum, 1, 2, &blk) }]
end

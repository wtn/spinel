# A class of the program's own with `def push(*v, &b)`, beside a
# method_missing forwarder that hands a block on with `@a.__send__(n,
# *args, &b)`: the forwarder's Array push spreads its splat and leaves the
# block unused, and a Symbol for the block reaches Own#push as its proc.
class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
  def respond_to_missing?(*) = true
end

class Own
  def initialize = @a = []
  def push(*v, &b) = (b ? @a.push(*v.map(&b)) : @a.push(*v); @a)
end

def fp(o, x, *a) = o.push(*a, &x)
def fu(o, x, *a) = o.unshift(*a, &x)

w = W.new([1])
p w.push(1) { |q| q }, w.append(2) { }, w.unshift(0) { }, w.concat([9]) { }
[proc { |v| v }, nil, lambda { |v| v }, :to_s].each do |x|
  p fp(W.new([1]), x, 2, 3), fu(W.new([1]), x, 0), fp([1], x, 2), fu([1], x, 0)
end
o = Own.new
p o.push(1, 2) { |v| v * 10 }, fp(Own.new, proc { |v| v + 1 }, 3, 4), fp(Own.new, nil, 5)
p fp(Own.new, :to_s, 6, 7)

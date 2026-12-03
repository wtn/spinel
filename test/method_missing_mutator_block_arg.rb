# A builtin mutator called with a block on a value that may be an Array or
# a method_missing forwarder: the forwarder's hook gets the block (a
# literal block, or a `&x` holding nil, a Proc or a Symbol), and the Array's
# builtin leaves it unused.
class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b)
    puts "hook #{n} #{b ? "with" : "without"} block"
    @a.__send__(n, *args, &b)
  end
  def respond_to_missing?(*) = true
end

def fp(o, x, *a) = o.push(*a, &x)
def fu(o, x, *a) = o.unshift(*a, &x)
def fc(o, x, a) = o.concat(a, &x)

[nil, proc { }, :x].each do |x|
  p fp(W.new([1]), x, 2, 3), fu(W.new([1]), x, 0), fp([1], x, 2, 3)
  p fc(W.new([1]), x, [4]), fc([1], x, [5])
end

# a Symbol local, and a literal block
def fs(o, *a)
  s = :x
  o.push(*a, &s)
end
p fs(W.new([1]), 2), fs([1], 3)

def fl(o, *a) = o.push(*a) { |q| q }
p fl(W.new([1]), 2), fl([1], 3)


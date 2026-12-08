# dup and clone: initialize_dup and initialize_clone of the program,
# initialize_copy through their super, the singleton class and the frozen
# flag of clone, a Struct, a Data and a Proc.

class E
  def initialize(o) = @o = o
  def initialize_dup(other)
    puts "initialize_dup #{other.equal?(self)}"
    super
    @o = @o.dup
  end
  def initialize_clone(other, freeze: nil)
    puts "initialize_clone #{freeze.inspect}"
    super
  end
  def initialize_copy(other)
    puts "initialize_copy"
    super
  end
  attr_reader :o
end
e = E.new({ a: 1 })
p e.dup.o.equal?(e.o)
p e.clone.o.equal?(e.o)
p e.clone(freeze: true).frozen?
pr = proc { |x| x + 1 }
p pr.dup.call(1), pr.dup.equal?(pr), pr.clone.call(2), pr.dup.lambda?, lambda { }.dup.lambda?
o = Object.new
def o.hi = :hi
d = o.dup
p d.respond_to?(:hi), o.clone.hi
class W; attr_accessor :v; end
w = W.new; w.v = [1]
class << w; def sing = :s; end
x = w.dup
p x.v, x.v.equal?(w.v), x.respond_to?(:sing), w.clone.sing, x.class

# Struct, Data and a class with initialize_copy alone
s = Struct.new(:a).new([1])
t = s.dup
t.a << 2
p s.a, t == s, t.equal?(s), s.clone.a
k = Class.new(Struct.new(:v)) { def initialize_copy(o) = (super; self.v = v.dup) }
m = k.new("x")
p m.dup.v.equal?(m.v), m.dup == m
dt = Data.define(:x).new(x: 1)
p dt.dup.x, dt.dup.frozen?, dt.clone.frozen?
class C1
  attr_accessor :v
  def initialize_copy(o) = (@v = o.v + 1)
end
c = C1.new; c.v = 1
p c.dup.v, c.clone.v

# the frozen flag
c.freeze
p c.dup.frozen?, c.clone.frozen?, c.clone(freeze: false).frozen?, c.dup.clone(freeze: true).frozen?
p(begin; c.clone(freeze: 1); rescue ArgumentError => e; e.message; end)

# a Proc of a Hash
h = Hash.new { |hh, kk| hh[kk] = kk * 2 }
q = h.default_proc.dup
p q.call({}, 2), q.class, q.equal?(h.default_proc)

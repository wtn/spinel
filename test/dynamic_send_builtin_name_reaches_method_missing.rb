# A send whose name comes from a parameter, on an object of a class with
# method_missing: a name that is a builtin's method (first, size, key?,
# include?) or another class's method runs method_missing, with the
# arguments and the block, as a name no class has does. A subclass's own
# method, Object's methods and the builtins' own receivers are as before;
# a forwarder over a forwarder, and over such an object.
def t = (yield) rescue [$!.class, $!.message]
class MM
  def method_missing(m, *args, &block) = [m, args, block ? block.call : nil]
  def respond_to_missing?(m, p = false) = true
end
class Sub < MM
  def size = :own_size
end
class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args) = @o.__send__(m, *args)
  def respond_to_missing?(m, p = false) = true
end
class Plain; end
def s0(o, m) = o.__send__(m)
def s1(o, m, *a) = o.__send__(m, *a)
def s2(o, m, *a, &b) = o.__send__(m, *a, &b)
def s3(o, m, x) = o.public_send(m, x)
[MM.new, Sub.new].each do |o|
  p t { s0(o, :first) }, t { s0(o, :size) }, t { s1(o, :key?, :a) }, t { s1(o, :first, 2) }, t { s3(o, :include?, 3) }
  p t { s2(o, :first) { 9 } }, t { s2(o, :size) }, t { s2(o, :values_at, 0, 1) }, t { s0(o, :zed) }
  p t { s0(o, :to_s).class }, t { s0(o, :class) }, t { s1(o, :is_a?, MM) }, t { s0(o, :nil?) }
end
[[3, 1, 2], { a: 1 }, "abc", Plain.new, nil, 5].each do |o|
  p t { s0(o, :first) }, t { s0(o, :size) }, t { s1(o, :first, 2) }, t { s0(o, :zed) }
  p t { s0(o, :to_s).class }, t { s0(o, :class) }, t { s1(o, :is_a?, MM) }, t { s0(o, :nil?) }
end
f = Fwd.new(Fwd.new([3, 1, 2]))
p t { f.first }, t { f.size }, t { f.first(2) }, t { f.include?(3) }
g = Fwd.new(MM.new)
p t { g.first }, t { g.zed(1) }, t { g.size }
# A name another class of the program has as a method, a writer or an
# attribute: the object with method_missing takes its own method_missing.
class Pt
  def x = 1
  def y=(v); @y = v; end
  attr_reader :z
  attr_writer :w
end
class Hook
  def method_missing(m, *a) = [:mm, m, a]
  def respond_to_missing?(m, p = false) = true
end
h = Hook.new
p s1(h, :x), s1(Pt.new, :x), s3(h, :y=, 2)
p s1(h, :y=, 2), s1(h, :z), s1(h, :w=, 3)
# A forwarder whose method_missing passes its block on, over another one:
# the reads with and without an argument.
class FwdB
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(m, p = false) = true
end
fb = FwdB.new(FwdB.new([3, 1, 2]))
p t { fb.first(2) }, t { fb.first }, t { fb.size }, t { fb.include?(1) }, t { fb.last(2) }
p t { s2(fb, :first, 2) }, t { s2(fb, :first) }, t { s2([3, 1, 2], :first, 2) }

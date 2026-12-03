require "delegate"
def t = (yield) rescue [$!.class, $!.message]
# A target's attr_reader, attr_writer and attr_accessor through a delegator,
# beside its defs.
class Pt
  attr_reader :x
  attr_writer :w
  attr_accessor :z
  def initialize(x) = @x = x
  def y = @x
  def w2 = @w
  def add(a, b) = @x + a + b
  def all(*a) = a
  def kw(a, k: 1) = [a, k]
end
s = SimpleDelegator.new(Pt.new(3))
p t { s.x }, t { s.y }, t { s.z }, t { s.z = 5 }, t { s.z }
p t { s.w = 7 }, t { s.w2 }, t { s.add(1, 2) }, t { s.all }, t { s.all(1, 2, 3) }, t { s.kw(1) }
p t { s.nope }.first
# Builtin targets: methods with no argument, one, two, and a block.
a = SimpleDelegator.new([3, 1, 2])
p t { a.first }, t { a.last }, t { a.size }, t { a.first(2) }, t { a.include?(1) }, t { a[0] }, t { a[0, 2] }
p t { a.map { |v| v + 1 } }, t { a.each_slice(2) { |v| p v } }, t { a.inject(10) { |m, v| m + v } }
h = SimpleDelegator.new({ a: 1 })
p t { h.key?(:a) }, t { h.size }, t { h[:a] }, t { h.keys }, t { h.fetch(:a) }, t { h.fetch(:b, 0) }
str = SimpleDelegator.new("abc")
p t { str.upcase }, t { str.size }, t { str.start_with?("a") }, t { str.sub("a", "z") }

# The statements in the block of a Struct.new or Data.define that a class
# header inherits from run where the class is made, ahead of the class body.
puts "start"
class K < Struct.new(:a) { puts "struct"; def z = a }
  puts "body"
  def own = z + 1
end
p K.new(1).own, K.new(2)

module M
  class D < Data.define(:x) do
    $made = self
    puts "data"
    [:u, :v].each { |n| define_method(n) { [n, x] } }
  end
    def own = u
  end
end
d = M::D.new(x: 3)
p d.own, d.v, $made.class, d.is_a?($made)

class W < Struct.new(:a, :b) do |k|
  p k.class, members
  class << self
    def made = new(5, 6)
  end
  def total = a + b
  SIZE = members.size
end
end
p W.new(1, 2).total, W.made, SIZE, W.new(1, 2) == W.new(1, 2)
class W
  def late = b
end
p W.new(1, 2).late

# a block with a statement that is not compiled there: the class is made without it
class U < Struct.new(:x) { undef_method :x=; const_set(:CS, 3) }
  def twice = x * 2
end
class V < Struct.new(:x) { members.each { |m| define_method("#{m}?") { !!self[m] } } }
  def twice = x * 2
end
p U.new(2).twice, V.new(3).twice
module Mx; def mx = 1; end
class Y < Struct.new(:x) { [[:a1, 1]].each { |n, v| define_method(n) { v } }; Mx.instance_method(:mx).bind(self) }
  def twice = x * 2
end
p Y.new(4).twice

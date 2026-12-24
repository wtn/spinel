# spinel: int64
# A boxed class value over two classes where one initialize takes a Bignum, and an implicit super into one
class A
  attr_reader :x
  def initialize(x) = @x = x
end
class B
  attr_reader :x
  def initialize(x) = @x = x
end
A.new(2**70)
k = [A, B][ARGV.size]
p k.new(5).x
p [A, B][1].new(6).x
p [A.new(2**70), B.new(nil), B.new(3)].map { |o| o.x }
k = [A, B][ARGV.size + 1]
p k.new(nil).x
p k.new(7).x + 1

class C < A
  def initialize(x) = super
end
p C.new(5).x

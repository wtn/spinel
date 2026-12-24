# a super in a Thread, Fiber or Enumerator block reaches the parent's method on the method's self
class A
  def initialize = @k = 10
  def me(x = 0) = [x, @k]
  def one = 1
end
class B < A
  def plain = Thread.new { one }.value
  def one = Thread.new { super }.value
  def me(x = 0) = Thread.new { super() }.value
end
class C < A
  def me(x = 0) = Thread.new { super }.value
  def one = Fiber.new { super() + 1 }.resume
end
p B.new.one, B.new.me(5), B.new.plain
p C.new.me(5), C.new.me, C.new.one
class D < A
  def me(x = 0) = Enumerator.new { |y| y << super() }.to_a
end
p D.new.me(5)

# a super with a block of its own reaches a parent method which reads its block
class Y
  def me = block_given? ? yield : :none
end
class Z < Y
  def me = Thread.new { super { 3 } }.value
end
class W < Y
  def me = Fiber.new { super { 4 } }.resume
end
p Z.new.me, W.new.me

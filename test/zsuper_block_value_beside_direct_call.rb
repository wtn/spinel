# A method reached both directly and through a bare `super` runs either
# caller's block: a map block's Integer through the super chain, beside a
# count block's Boolean at the direct call
class A
  def fwd(obj, name, &block) = obj.__send__(name, &block)
end
class B < A
  def fwd(obj, name, &block) = super
end
class C < B
  def fwd(obj, name, &block) = super
end
c = C.new
p c.fwd([1, 2, 2], :count) { |x| x == 2 }
p c.fwd([1, 2], :map) { |x| -x }
p A.new.fwd([1, 2, 3], :count) { |x| x > 2 }

class D
  def fwd(obj, name, &) = obj.__send__(name, &)
end
class E < D
  def fwd(obj, name, &) = super
end
p E.new.fwd([1, 2], :map) { |x| x * 10 }
p D.new.fwd([1, 2, 3], :count) { |x| x.odd? }

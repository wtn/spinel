# A bare `super` from a method whose `&` block is given at some calls and
# not at others: the super method's forward of its block to a send runs the
# blockless form where the call gave none.
class Base
  def fwd(obj, name, &block) = obj.__send__(name, &block)
end
class Kid < Base
  def fwd(obj, name, &block) = super
end
k = Kid.new
p k.fwd([1, 2], :count)
p k.fwd([1, 2, 3], :count) { |x| x > 1 }

class Other < Base
  def fwd(obj, name, &blk) = super
end
o = Other.new
p o.fwd([1, 2, 3], :count)
p o.fwd([4, 5], :map) { |x| x * 2 }

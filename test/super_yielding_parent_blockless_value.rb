# A super into a yielding parent, from a method called both with a block
# and without one, answers the parent's blockless value at the blockless call
class Base
  def walk(xs, &block) = block_given? ? xs.map { |x| yield x } : xs.size
  def each2(xs, &block) = xs.each(&block)
end
class Kid < Base
  def walk(xs, &block) = super
  def each2(xs, &block) = super
end
k = Kid.new
p k.walk([1, 2]), k.walk([1, 2]) { |x| x * 5 }, k.each2([3, 4]).to_a
acc = []
k.each2([3, 4]) { |x| acc << x }
p acc

class Explicit < Base
  def walk(xs, &block) = super(xs, &block)
end
e = Explicit.new
p e.walk([1, 2, 3]), e.walk([1, 2]) { |x| -x }

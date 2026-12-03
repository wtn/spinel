# sort, max and min with a `&cmp` argument on a boxed receiver that is an
# Array or an object of a class with its own method of the name: the Array
# sorts with the comparator, and the object's method takes the block as
# written.
class Bag
  def initialize(*v) = @v = v
  def sort(&b) = [:own_sort, b ? @v.sort(&b) : @v.sort]
  def max(n = nil, &b) = [:own_max, n, b ? b.call(1, 2) : nil]
  def min(&b) = [:own_min, b.nil?]
end

cbs = [proc { |a, b| b <=> a }, nil]
xs = [[3, 1, 2], Bag.new(5, 4, 6)]
p xs[0].sort(&cbs[0]), xs[1].sort(&cbs[0]), xs[0].sort(&cbs[1]), xs[1].sort(&cbs[1])
p xs[0].max(&cbs[0]), xs[1].max(&cbs[0]), xs[0].max(&cbs[1]), xs[1].max(&cbs[1])
p xs[0].min(&cbs[0]), xs[1].min(&cbs[0]), xs[0].min(&cbs[1]), xs[1].min(&cbs[1])
p xs[0].max(2, &cbs[0]), xs[1].max(2, &cbs[0])

def order(o, c) = o.sort(&c)
p order([3, 1, 2], cbs[0]), order(%w[b a c], cbs[0]), order(Bag.new(2, 1), cbs[0]), order(Bag.new(2, 1), nil)

def pick(i)
  puts "pick #{i}"
  [[9, 7, 8], Bag.new(1)][i]
end
p pick(0).sort(&cbs[0]), pick(1).sort(&cbs[0])
p xs[0]

# an Array subclass with a sort of its own takes the comparator as written
class Pile < Array
  def sort(&b) = [:pile, b.lambda?, b.arity]
end
pile = Pile.new
pile << 2
mixed = [pile, [3, 1]]
lam = [->(x, y) { y <=> x }, 1][0]
mixed.each { |v| p v.sort(&lam) }

# minmax in a program with a minmax of its own
class Pair
  def initialize(*v) = @v = v
  def minmax(&b) = [:own_minmax, b ? @v.minmax(&b) : @v.minmax]
end
duo = [[3, 1, 2], Pair.new(5, 4, 6)]
desc = [proc { |a, b| b <=> a }, nil]
p duo[0].minmax(&desc[0]), duo[1].minmax(&desc[0])
p duo[0].minmax(&desc[1]), duo[1].minmax(&desc[1])

# in a module with an Array class of its own, the receiver test is of ::Array
module Shop
  class Array; end
  def self.each_sorted(vs, c) = vs.map { |v| v.sort(&c) }
end
p Shop.each_sorted([[3, 1, 2], Bag.new(5, 4, 6)], [proc { |a, b| b <=> a }, 1][0])

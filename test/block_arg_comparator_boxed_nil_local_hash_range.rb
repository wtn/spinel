# sort, max and min on a boxed receiver with a `&n` argument where n is a
# nil local, and with a `&cmp` argument where the receiver is a Hash or a
# Range beside an object of a class with its own sort and max.
class Bag
  def initialize(*v) = @v = v
  def sort(&b) = [:own_sort, b ? @v.sort(&b) : @v.sort]
  def max(&b) = [:own_max, b.nil?]
end

xs = [[3, 1, 2], Bag.new(5, 4, 6), { b: 2, a: 1 }, (1..3)]
c = proc { |a, b| b <=> a }
n = nil
r = xs[0]
p r.sort(&c), r.sort(&n), r.max(&n), r.min(&n), r.minmax(&n), r.max(2, &n)
p xs[1].sort(&c), xs[1].sort(&n), xs[1].max(&n)

cbs = [c, nil]
p xs[2].sort(&cbs[0]), xs[2].sort(&cbs[1]), xs[2].max(&cbs[0]), xs[2].min(&cbs[0])
p xs[3].sort(&cbs[0]), xs[3].sort(&cbs[1]), xs[3].max(&cbs[0]), xs[3].max(&cbs[1])
p xs[1].sort(&cbs[0]), xs[1].max(&cbs[0]), xs[1].max(&cbs[1])

def order(o)
  none = nil
  o.sort(&none)
end
p order([3, 1, 2]), order(%w[b a]), order(Bag.new(2, 1))

# a Hash subclass with a sort of its own takes the comparator as written
class Shelf < Hash
  def sort(&b) = [:shelf, b.lambda?, b.arity]
end
shelf = Shelf.new
shelf[:a] = 1
held = [shelf, { b: 2, a: 1 }]
lam2 = [->(x, y) { y <=> x }, 1][0]
held.each { |v| p v.sort(&lam2) }

# in a module with a Hash class of its own, the receiver test is of ::Hash
module Depot
  class Hash; end
  def self.each_sorted(vs, c) = vs.map { |v| v.sort(&c) }
end
p Depot.each_sorted([[3, 1, 2], { b: 2, a: 1 }], [proc { |a, b| b <=> a }, 1][0])

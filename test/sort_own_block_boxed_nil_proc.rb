# A boxed receiver beside a program class with its own sort: the method's
# own block (anonymous `&` or a named `&b` only handed on) reaches the
# Array's sort and the program's, and a `&b` parameter given no block is
# nil, which has no arity or lambda?.
class Bag
  def initialize(*v) = @v = v
  def sort(&b) = [:own, b ? @v.sort(&b) : @v.sort]
  def max(&b) = [:own_max]
end
xs = [[3, 1, 2], Bag.new(5, 4, 6)]
def anon(r, &) = r.sort(&)
def named(r, &b) = r.sort(&b)
def amax(r, &) = r.max(&)
p anon(xs[0]) { |a, b| b <=> a }, anon(xs[1]) { |a, b| a <=> b }, anon(xs[0])
p named(xs[0]) { |a, b| b <=> a }, named(xs[1]) { |a, b| b <=> a }, named(xs[1])
p amax(xs[0]) { |a, b| b <=> a }, amax(xs[1])

class H < Hash
  def sort(&b) = [:h_sort, b.lambda?, b.arity]
end
def t = (yield) rescue [$!.class, $!.message]
cbs = [->(x, y) { y <=> x }, proc { |x, y| y <=> x }, nil]
[H[a: 2, b: 1], [5, 9, 7]].each do |r|
  p [t { r.sort(&cbs[0]) }, t { r.sort(&cbs[1]) }, t { r.sort(&cbs[2]) }]
end
p t { H[b: 1].sort(&nil) }

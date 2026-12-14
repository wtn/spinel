def cons(a, n, pr) = a.each_cons(n, &pr)
def slice(a, n, pr) = a.each_slice(n, &pr)

items = [[1, 2, 3, 4], (1..4), {a: 1, b: 2}, 1][ARGV.size]
range = [(1..4), 1][ARGV.size]
endless = [(1..), 1][ARGV.size]

p cons(items, 2, nil).to_a, slice(items, 3, nil).to_a
p cons(range, 2, nil).to_a, slice(range, 2, nil).to_a
p cons(items, 2, nil).class, slice(range, 2, nil).size
p cons(endless, 2, nil).first(2), slice(endless, 2, nil).first(2)

seen = []
r = cons(items, 3, ->(w) { seen << w })
p r.equal?(items), seen
seen = []
r = slice(range, 3, proc { |a, b| seen << [a, b] })
p r.equal?(range), seen
seen = []
slice(items, 2, proc { |w| seen << w.sum { |x| x.is_a?(Array) ? x.last : x } })
p seen

class Bag
  include Enumerable
  def each = (yield 1; yield 2; yield 3)
end

p cons(Bag.new, 2, nil).to_a, slice(Bag.new, 2, nil).to_a
seen = []
p slice(Bag.new, 2, proc { |w| seen << w }).class, seen
seen = []
p cons([1, 2, 3], 2, proc { |w| seen << w }), seen

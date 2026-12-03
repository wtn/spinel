# count(*a) and count(v) with a block where a class of the program defines count
class Tally
  def count(x = nil, &b) = b ? [:blk, x, b.call(x)] : [:noblk, x]
end
S = Struct.new(:a, :b, :c)

def g(o, *a) = o.count(*a) { |v| v.to_i * 2 }
def g1(o, x) = o.count(x) { |v| v.to_i * 2 }

xs = [Tally.new, [1, 2, 2], S.new(1, 2, 2)]
p g(xs[0], 5), g(xs[1], 2), g(xs[0]), g(xs[1])
p g(xs[2], 2), g(xs[2])
p g1(xs[0], 5), g1(xs[1], 2), g1(xs[2], 2)
p((g(xs[1], 1, 2) rescue $!.class))
class RestCount
  def count(*xs) = yield(xs.length)
end
def fw_rest(o, *a) = o.count(*a) { |n| n }
p fw_rest(RestCount.new, *(1..9).to_a), fw_rest(RestCount.new, 1, 2), fw_rest([1, 2, 1], 1)

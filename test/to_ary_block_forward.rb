# An object whose to_ary forwards its block is converted where a block takes
# its argument apart and where a multiple assignment does
class Box
  def initialize(*xs) = @xs = xs
  def to_ary(*, &) = @xs.to_ary(*, &)
end

[Box.new(1, 2), [3, 4], 5].each { |a, b| p [a, b] }
pr = proc { |a, b| p [a, b] }
[Box.new(6, 7), [8, 9]].each(&pr)
pr.call(Box.new(10, 11))
def run(x) = yield(x)
run(Box.new(12, 13)) { |a, b| p [a, b] }
a, b = Box.new(14, 15)
p [a, b]
h = {}
[Box.new(:k, :v)].each { |k, v| h[k] = v }
p h

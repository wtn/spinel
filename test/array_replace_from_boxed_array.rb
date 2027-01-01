# Array#replace with an Array out of a mixed container, on a variable whose Array has one element kind
class Two
  def to_ary = [6, "t"]
end
class Holder
  attr_accessor :list
  def initialize(list) = @list = list
end
def swap(list, other) = list.replace(other)

ints = [3, [1, 2]][1]
mixed = [3, ["s", 2, nil]][1]

a = [0.5]
p a.replace(ints), a
b = [7]
b.replace(mixed)
p b, b.size
c = ["q"]
c.replace([3, [2**70]][1])
p c
@d = [0.5]
d = @d
@d.replace(ints)
p d, d.equal?(@d)
$e = [0.5]
$e.replace(mixed)
p $e
f = [1, 2].map { |v| v / 2.0 }
swap(f, ints)
p f
g = [7]
g.replace(Two.new)
p g
h = Holder.new([0.5])
h.list.replace(mixed)
p h.list
rows = [[0.5], [1.5]]
rows[0].replace(ints)
p rows
k = [0.5]
begin
  k.replace([3, 4][1])
rescue TypeError => e
  puts e.message
end
p k

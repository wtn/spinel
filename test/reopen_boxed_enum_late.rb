# A call that runs after the reopening, or at a time the source does not tell,
# runs the added method, whatever a body ahead of the reopening does.
class List
  def initialize(a) = @a = a
  def size = @a.size
  FIRST = new([1, "a"])
  p FIRST.size
  LATER = -> { p [[1, 2].each, 2][ARGV.size].size }
  at_exit { p [[1, 2].each, 2][ARGV.size].take(1) }
end
class Enumerator
  def size = 99
  def take(n) = [:take, n]
end
class Holder
  def initialize(x) = @x = x
  def go = p(@x.size)
  def to_s = "holds #{@x.size}"
end
def size_of(x) = p(x.size)
x = [[1, 2].each, 2][ARGV.size]
size_of(x)
Holder.new(x).go
puts Holder.new(x)
[x, [1]].each { |v| size_of(v) }
send(:size_of, x)
List::LATER.call

# A module prepended to Enumerator or Random stands in front of the builtin's
# method on a receiver whose class is known only at run time.
module Sized
  def size = 99
  def next = [:m, super]
  def take(n) = [n, super]
  def nz = :nz
end
module Behind
  def size = 98
  def rewind = 97
end
module Seeded
  def seed = super + 1
  def rand(n) = [n, super.class]
end
class Enumerator
  def other = :other
end
class Enumerator
  include Behind
  prepend Sized
end
class Random
  prepend Seeded
end
def size_of(x) = p(x.size)
x = [[1, 2, 3].each, 2, 3.step(9, 2)][ARGV.size]
size_of(x)
size_of("abc")
p x.size, x.next, x.take(1), x.nz, x.send(:next)
p x.rewind.class
g = [Random.new(4), 2][ARGV.size]
p g.seed, g.rand(5)

# A class or module body ahead of the reopening asks as it runs, itself or
# through a method that is called there alone.
class Before
  x = [[1, 2].each, 2][ARGV.size]
  p x.size
  def self.take_of(v) = v.take(1)
  p take_of(x)
end
module Outer
  class Inner
    g = [Random.new(4), 2][ARGV.size]
    p g.rand(1)
  end
end
class Enumerator
  p [[1, 2, 3].each, 2][ARGV.size].next
  def size = 99
  def take(n) = "take #{n}"
  def next = "next"
end
class Random
  def rand(n) = :rand
end
x = [[1, 2].each, 2][ARGV.size]
p x.size, x.next
p [Random.new(4), 2][ARGV.size].rand(1)

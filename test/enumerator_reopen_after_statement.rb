# A class Enumerator reopened after other statements have run has its methods
# on each Enumerator but an arithmetic sequence, which has its own.
VERSION = [1, 2].size
puts "start"
class Enumerator
  def size = 99
  def first(*args) = [:first, args]
  def inspect = "mine"
  def hash = 7
  def ==(other) = :equal
  def ===(other) = :case
  def eql?(other) = :eql
end

def size_of(e) = e.size
def uses(e) = [e.size, e.first, e.first(1), e.inspect, e.hash == 7, e == 1, e === 1, e.eql?(1)]

g = Enumerator.new { |y| y << 1 }
s = 1.step(10, 3)
p size_of([1].each), size_of(1.step(10, 3))
p g.size, g.first, g.hash, g == 1, g === 1, g.eql?(1)
puts g.inspect
p s.size, s.first, s.hash == 7, s == 1, s === 1, s.eql?(1)
puts s.inspect
p uses(g)
p uses(s)

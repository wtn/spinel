# An arithmetic sequence has its own size, first, last, begin, end, each, ==
# and inspect, which a program's method of Enumerator does not replace.
class Enumerator
  def size = 99
  def first(*args) = [:first, args]
  def last(*) = :last
  def begin = :begin
  def exclude_end? = :exclude
  def inspect = "mine"
  def ==(other) = :equal
  def each(&block)
    return self unless block
    block.call(:mine)
    self
  end
end

def size_of(e) = e.size

s = 1.step(10, 3)
p s.size, s.first, s.first(2), s.last, s.last(2), s.begin, s.exclude_end?
p s == 1.step(10, 3)
puts s.inspect
s.each { |x| puts x }
p((s.each { |x| break x * 2 if x > 3 }))
p 1.step(10, 3).size + 1
p (1..10).step(4).size, ((1..10) % 3).first, 1.0.step(2.0, 0.5).last
p size_of(s), size_of([1].each)
p s&.size

e = [1, 2].each
p e.size, e.first, e.first(2), e.last, e == e
puts e.inspect
e.each { |x| p x }

m = ARGV.empty? ? 2.step(8, 2) : [1].each
p m.size, m.first

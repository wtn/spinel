# A method of a reopened Float, Symbol, Range, Time, NilClass, TrueClass, Rational or Object that hands its block an
# Array or a Hash, on a receiver of a known class and on one from a mixed Array.
class Float
  def pair(a) = yield([a, 2])
  def entry(a) = yield({ k: a })
end
class Symbol
  def pair(a, &blk) = blk.call([a, "s"], 3)
end
class Range
  def nested(a) = yield([[a, 1], [2, a]])
  def passed(a, &blk) = nested(a, &blk)
end
class Time
  def twice(a)
    yield([a, 1.5])
    yield([1.5, a])
  end
end
class NilClass
  def second(a) = yield(3, [a])
end
class TrueClass
  def spread(a) = yield(*[a, 4])
end
class Rational
  def held(a) = [yield([a]), 1]
end
def shown(x) = [x, :shown]
def swapped(x, y = 9) = [y, x]
def t
  p yield
rescue StandardError => e
  p e.class
end

t { 2.5.pair(1) { |x| x } }
t { 2.5.pair("a") { |x, y| [y, x] } }
t { 2.5.pair(nil) { |x| x.size } }
t { 2.5.entry(1.5) { |h| h[:k] } }
t { 2.5.entry("v") { |h| h } }
t { :s.pair(1) { |x, y| [x, y] } }
t { :s.pair("b") { |(x, z), y| [x, z, y] } }
t { (1..3).nested(7) { |x| x.map(&:first) } }
t { (1..3).passed("n") { |x| x } }
seen = []
t { Time.at(0).twice(:t) { |x| seen << x } }
p seen
t { nil.second(:n) { |x, y = 9| [x, y] } }
t { nil.second(1) { |x, y = [8]| y } }
t { true.spread("t") { |*r| r } }
t { 7r.held(1) { |x| x } }
t { 7r.held([1]) { |x| x.first } }

t { 2.5.pair(1, &method(:shown)) }
t { 2.5.pair("a", &method(:swapped)) }
t { :s.pair(1, &method(:swapped)) }
t { 2.5.entry("m", &method(:shown)) }
t { 2.5.pair([4, 5], &:first) }
[2.5, :s].each { |r| t { r.pair("z", &method(:swapped)) } }
[2.5, :s].each { |r| t { r.pair("z") { |x, y| [x, y] } } }

# a Symbol's block passed on to a method that yields one Array
class Float
  def passed(a, &blk) = pair(a, &blk)
end
t { 2.5.passed([6, 7], &:first) }
t { 2.5.passed("p", &:inspect) }

# a call whose block returns nil, beside others that return a value
class Complex
  def lone(a) = yield([a])
  def handed(a, &blk) = lone(a, &blk)
end
t { 1i.handed(2) { |x| x } }
t { [1i, "z"][ARGV.size].lone(2.5) { |x| x } }
t { 1i.lone(1) { |x| nil } }

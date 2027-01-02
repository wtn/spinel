# What only a yielding method's proc form calls (a boxed receiver's dispatch),
# in its body or in an argument default, is emitted.

class Integer
  def dbl = self * 2
  def thrice = self * 3
  def quad = self * 4
  def yl(a, b = a.dbl) = yield(a, b)
end

class String
  def twice = self + self
end

class Array
  def total = sum * 2
end

class Float
  def half = self / 2
end

class Box
  def body(a) = yield(a.thrice)
  def kw(a, b: a.quad) = yield(a, b)
  def other(a, s = a.twice, l = [1, 2].total, f = 3.0.half) = yield(s, l, f)
end

x = [1, "s"][0]
p x.yl(2) { |a, b| [a, b] }

y = [Box.new, "s"][0]
p y.body(2) { |v| v }
p y.kw(2) { |a, b| [a, b] }
p y.other("q") { |s, l, f| [s, l, f] }

class Str
  def chain(a, b = a.twice, c = b.twice) = yield(b, c)
end
z = [Str.new, 1][0]
p z.chain("r") { |b, c| [b, c] }

# a bare call of a name nothing defines raises where it runs, in a method of a builtin class too
class Integer
  def miss = nowhere_made(self)
  def maybe = defined?(nowhere_made) ? nowhere_made(self) : 0
  def given(a, b = a.miss) = yield(a, b)
  def asked(a, b = a.maybe) = yield(a, b)
end
p x.given(2, 7) { |a, b| [a, b] }
p x.asked(2) { |a, b| [a, b] }
begin
  x.given(2) { |a, b| [a, b] }
rescue NoMethodError => e
  p e.message, e.name
end

# (the name is an accessor's or a Struct member's of a class the builtin's objects are not of)
class Gauge; attr_reader :reading; end
Mark = Struct.new(:label)
class Integer
  def scaled = reading(1)
  def marked = label { 3 }
  def by_scale(a, b = a.scaled) = yield(a, b)
  def by_mark(a, b = a.marked) = yield(a, b)
end
p Gauge.new.reading, Mark.new(1).label
m = [5, "s"][ARGV.size]
p m.by_scale(5, 1) { |a, b| b }, m.by_mark(5, 2) { |a, b| b }
p((m.by_scale(5) { |a, b| b } rescue $!.class), (m.by_mark(5) { |a, b| b } rescue $!.class))

# (a call the compiler refuses, in a default's method that never runs)
module Comparable; attr_reader :rank; end
class Integer
  def ranked = rank(1)
  def by_rank(a, b = a.ranked) = yield(a, b)
end
p m.by_rank(5, 3) { |a, b| b }

# An alias of a reopened builtin's method that the class redefines after the
# alias, called on a receiver of more than one type: the alias calls the
# builtin's method, and the name calls the redefinition.
require "date"

class Dur
  def initialize(s) = @s = s
  def since(t) = t.to_i + @s
end

class Time
  def plus_x(o) = o.is_a?(Dur) ? o.since(self) : plus_y(o)
  alias_method :plus_y, :+
  alias_method :+, :plus_x
  alias_method :ti, :to_i
  def to_i = 99
end

class Date
  def plus_x(o) = o.is_a?(Dur) ? :dd : plus_y(o)
  alias_method :plus_y, :+
  alias_method :+, :plus_x
end

class String
  alias_method :old_up, :upcase
  def upcase = "U"
end

class Float
  alias_method :old_abs, :abs
  def abs = 9.5
end

k = ARGV.size
x = [Time.at(10), Date.new(2020, 1, 1)][k]
p x.plus_y(1).class
p x.plus_y(1).ti
p x + Dur.new(5)
p x.ti, x.to_i
y = [Date.new(2020, 1, 1), Time.at(10)][k]
p y.plus_y(1)
p y + Dur.new(5)
s = ["a", 4][k]
p s.old_up, s.upcase
f = [-1.5, "a"][k]
p f.old_abs, f.abs
t = Time.at(10)
p t.plus_y(2).ti, (t + 3).ti, t.ti

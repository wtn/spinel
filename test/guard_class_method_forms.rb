# An alias, a define_method and a module's methods in a reopened Rational, Complex, Regexp, Proc or Date,
# beside a plain def, on a receiver of one class and of several.
require "date"

module Shout; def arity = "shout"; end
Proc.prepend(Shout)

class Rational
  def forty = 40
  alias to_int forty
  alias top numerator
  alias_method :less, :-
  alias rnd round
  define_method(:scaled) { |k, j = 2| self * k * j }
  def tripled = self * 3
  alias thrice tripled
end
p (7r/2).to_int, (7r/2).top, (7r/2).less(1), (7r/2).rnd, (22r/7).rnd(2)
p (1r/2).scaled(3), (1r/2).scaled(3, 4), (7r/2).thrice
[7r/2, 2.5, 3].each { |x| p x.to_int }
[7r/2, 5r].each { |x| p x.top, x.rnd, x.scaled(1) }

module Half
  def half = self / 2
  def quarter = half / 2
end
class Rational; include Half; end
p Rational.method_defined?(:top), (1r/2).respond_to?(:top)
p (1r/2).half, (1r/2).quarter
p Rational.include?(Half), (1r/2).is_a?(Half), (1r/2).respond_to?(:half)

module Loud
  def real = "loud"
  def extra = 1
end
class Other; include Loud; end
class Complex
  def real = "own"
  def to_i = 9
  prepend Loud
  alias im imaginary
end
z = Complex(1, 2)
p z.real, z.extra, z.im, Other.new.real
p Complex(3, 0).to_i, Complex(3, 0).to_int

class Regexp; alias src source; alias m2 match?; end
p(/ab/.src, /a/.m2("cat"))
[/x/, /y/].each { |x| p x.src }

class Proc; alias run call; end
p proc { }.arity
p proc { |a, b| [a, b] }.run(3, 4), proc { 1 }.run
[proc { |a| a }, lambda { |a| a * 2 }].each { |f| p f.run(5) }

class Date; alias yr year; end
p Date.new(2020, 1, 2).yr

# left to the builtin: a name given itself, and an included module's method the builtin has
class Rational; alias inspect inspect; end
module Procs; def to_proc = "m"; end
class Proc; include Procs; end
pr = proc { |v| v }
p [7r/2, 1][0].inspect, pr.to_proc.class
# a method under a bare `private` is no public one
class Complex
  private
  define_method(:hidden) { "h" }
end
p Complex.method_defined?(:hidden)

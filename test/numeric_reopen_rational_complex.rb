# A method the program gives Numeric or Comparable reaches a Rational and a
# Complex, while the class's own methods stay ahead of it.
# a method that runs ahead of the def keeps the old dispatch
def go(x) = x.tag
p((go(Complex(7, 2)) rescue $!.class))

class Numeric
  def to_int = 5
  def tag = [self.class, self]
  def each_twice = [yield(self), yield(self)]
  def integer? = :numeric
  def abs2 = -1
  def divmod(a) = :numeric
  def numerator = :numeric
end

# ahead of the def, the builtin's
p((3.5r).clamp(1, 3))

module Comparable
  def between?(a, b) = :comparable
  def clamp(a, b) = :comparable
  def <(a) = :comparable
  def ==(a) = :comparable
  def real = :comparable
end

z = Complex(7, 2)

p((3.5r).to_int, z.to_int, (3.5r).to_int)
p((3.5r).tag, z.tag, 7.tag, 3.5.tag)
p((3.5r).each_twice { |v| v * 2 })
p z.each_twice { |v| v * 2 }
p((3.5r).send(:tag), z.send(:tag))
p((3.5r).integer?, z.integer?, 7.integer?)
p((3.5r).abs2, 3.5r.divmod(1), 3.5r.between?(1, 9), 3.5r.clamp(1, 9))
p z.numerator
p((3.5r) < 1, 7 < 1, 3.5 < 1)
p((3.5r) == 1, 7 == 1, 3.5 == 1)
p z.abs2, z.real

class Complex
  def label = :complex
end

class Numeric
  def label = :numeric
end

p((3.5r).label, z.label, 7.label)

# a module of Numeric does not go ahead of the class's or Numeric's own method
module Mixed
  def zero? = :mixed
  def mark = :mixed
end

class Numeric
  include Mixed
end

p z.zero?, 3.5r.mark, z.mark

# a call that may run before the def keeps the builtin's
def cut = Complex(7, 2).nonzero?
p cut

class Numeric
  def nonzero? = :late
end

p Complex(7, 2).nonzero?

# an undefined or removed name keeps the old dispatch
class Numeric
  def gone = :numeric
end

class Complex
  undef_method :gone
end

p((z.gone rescue $!.class))

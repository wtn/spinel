# A Numeric def that calls `super` leaves a Rational and a Complex the
# builtin's method of the name, which the `super` would reach.
class Numeric
  def between?(a, b) = super
  def clamp(a, b)
    super
  end
  def to_int = super
  def tag = :numeric
end

p((7r/2).between?(1, 9), 3.5r.clamp(1, 3), 3.5r.tag, Complex(7, 2).tag)
p((3.5r.to_int rescue $!.class))

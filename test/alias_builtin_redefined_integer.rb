# A reopened Integer's alias of a builtin method that the class redefines
# after the alias, called on a receiver of more than one type, a
# Bignum among them: the alias runs the builtin method.
class Integer
  alias_method :succ_y, :succ
  def succ = 99
  alias_method :plus_y, :+
  def plus_x(o) = 7
  alias_method :+, :plus_x
  alias abs_y abs
  alias_method :abs, :succ
end
k = ARGV.size
b = [5, "a"][k]
p b.succ_y, b.succ, b.plus_y(2), b + 2, b.abs_y, b.abs
p 5.succ_y, 5.plus_y(3), (-4).abs_y
c = [2**64, "a"][k]
p c.succ_y, c.plus_y(1), c.succ

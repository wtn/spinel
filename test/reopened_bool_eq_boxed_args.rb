# A == of a boxed true or false answers from the program's def beside a direct call that gives the parameter its type.
t = ARGV.empty?
x = [true, 1][ARGV.size]
class TrueClass
  def ==(other) = other.first == 1
end
p t == (1..2), x == (1..2), x == (3..4)

f = !t
y = [false, 1][ARGV.size]
class FalseClass
  def ==(other) = other.nil? || other == 3
end
p f == 3, y == 3, y == 4, y == nil

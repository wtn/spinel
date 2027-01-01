# A == of true with an Array, and of false with a class, beside one of a boxed true or false with a String and an Integer.
t = ARGV.empty?
x = [true, 1][ARGV.size]
class TrueClass
  def ==(other) = other.is_a?(Array) ? other.size == 1 : other == "q"
end
p t == [1], t == [1, 2], x == "q", x == "r", x == 5
p [x].include?("q"), [x].include?(5)

f = !t
y = [false, 1][ARGV.size]
class FalseClass
  def ==(other) = other == Integer || other == 5
end
p f == Integer, f == String, y == 5, y == "q"

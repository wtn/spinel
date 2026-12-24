# Times a program's Time#<=> calls equal are ==, on a Time, a boxed one and
# a subclass's object.
class T < Time; end
class Time
  def <=>(o) = 0
end
a, b = Time.at(1), Time.at(2)
p a == b, a != b, a === b, a < b, a > b, a <= b, a >= b, a.between?(b, b)
x = [a, 1][ARGV.size]
p x == b, x != b, x < b
p T.at(1) == T.at(2), T.at(1) != T.at(2), T.at(1) < T.at(2)

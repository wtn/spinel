# An operator a reopened Time defines, by def or by alias, answers on a
# receiver known only at run time as it does on a Time.
class Time
  def plus_x(o) = 7
  alias_method :+, :plus_x
  def minus_x(o) = :m
  alias_method :-, :minus_x
end

x = [Time.at(10), 5][ARGV.size]
p x + 1
p x - 1
y = Time.at(10)
p y + 1
p y - 1
p [Time.at(10), 5][ARGV.size] - Time.at(3)
p [5, Time.at(10)][ARGV.size] + 1
p [5, Time.at(10)][ARGV.size + 1] + 1

class Range
  def +(o) = :r
end
r = [1..2, 5][ARGV.size]
p r + 1

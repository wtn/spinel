# A `case` between two reopenings runs the `===` defined above it. One with a
# label of a class that is reopened below it compares as the builtin does.
class Array
  def ===(o) = include?(o)
end
p(case 2 when [0, 1] then :no when [2] then :list else :no end)
p(case 2 when [0, 1] then :no when 2 then :two else :no end)

class Integer
  def ===(o) = o == self + 1
end
p(case 2 when 2 then :no when 1 then :next else :no end)
p(case "a" when 1 then :no when "a" then :same else :no end)

class String
  def ===(o) = o == :a
end
p(case :a when 1 then :no when "b" then :string else :no end)

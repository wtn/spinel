# A `when` whose value's class has a `===` of the program's runs that method,
# as `1 === x` does: for a literal, a constant, a call and a splat.
class Integer
  alias plain_eqq ===
  def ===(o) = o == 7 || plain_eqq(o)
end

class String
  def ===(o) = o == "zz"
end

class Symbol
  def same(o) = o.to_s == to_s
  alias_method :===, :same
end

class Range
  def ===(o) = false
end

class NilClass
  def ===(o) = o == 5
end

class Array
  def ===(o) = include?(o)
end

def subject = (print "subject "; 7)
def one = (print "one "; 1)

case subject
when 2, 3 then p :no
when one then p :yes
else p :no
end

def kind(x)
  case x
  when nil then :nil
  when 1..3 then :range
  when :q then :symbol
  when "b" then :string
  when 1, 2 then :integer
  when ["l", 2.5] then :list
  when String then x.upcase
  when Float then x + 1
  else :none
  end
end
[7, "zz", "q", :q, 5, 1, 2, 3, "l", 2.5, 1.5, "t", nil].each { |x| p [x, kind(x)] }

ONE = 1
LIST = ["a", 1].freeze
case 7 when ONE then p :constant end
case 7 when *LIST then p :splat end
case "a" when *LIST then p :no else p :none end

def early(x)
  case x
  when 1 then return :one
  end
  :after
end
p early(7), early(2)

p((case 7 when 1 then end), (case 9 when 1 then 2 end))
y = 2
case y
when (y = 7; 1) then p :no
else p y
end
i = 0
while i < 9
  i += 1
  case i
  when 1 then next
  when 5 then break
  end
  print i, " "
end
puts
p [7, 3].map { |v| case v when 1 then :in else :out end }
case [7, 8] when Array then p :class end
@iv = 7
case @iv when 1 then p :ivar end
case when 1 then p :bare end

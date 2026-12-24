# spinel: int64
# An element whose == changes a length leaves the Arrays unequal, and a
# `when` value of an unlike builtin type never matches.
class E
  def initialize(a) = @a = a
  def ==(o) = (@a << 0; true)
end
a = [nil]
a[0] = E.new(a)
p({k: a} == {k: [1]})
b = [nil]; b[0] = E.new(b)
p([b] == [[1]])
c = [nil]; c[0] = E.new(c)
p(c == [1])
def s = (puts "s"; "s")
[Rational(1, 3), Complex(1, 2), Time.at(0), 2**100, proc {}, RuntimeError.new("m"), /a/].each { }
case Rational(1, 3)
when "s", :s, true, [1] then p 1
else p 2
end
case Complex(1, 2)
when s, 2**100 then p 1
else p 2
end
case Time.at(0)
when 1.5 then p 1
else p 2
end
case 2**100
when 1.5 then p 1
when 2.0**100 then p 3
else p 2
end
case proc {}
when 1.5 then p 1
else p 2
end
case RuntimeError.new("m")
when 1.5 then p 1
else p 2
end
p(case /a/
  when 1.5 then 1
  else 2
  end)

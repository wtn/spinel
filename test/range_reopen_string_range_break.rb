# A block that breaks, given to a method the program defines in Range on a
# Range of Strings, leaves it with the break's value, beside an Integer Range
# and a Range of Floats called without one.
class Range
  def ends
    yield self.begin
    yield self.end
    :done
  end
end

x = ("a".."c").ends { |v| break v }
p x
y = ("a".."c").ends { |v| break v.upcase if v == "c" }
p y
p ("a".."c").ends { |v| v }
p (1..3).ends { |v| break v * 10 }
p (1.0..2.0).ends { |v| v }

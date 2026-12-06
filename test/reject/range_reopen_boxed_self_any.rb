# A method the program defines in Range that calls a Range method on self,
# in a program that also holds a Range of Floats, Strings, Times or objects,
# is compiled only for the forms of those calls that every kind of Range
# answers as CRuby does. A blockless any? is not one of them: it answered
# false for a Range of Strings, which CRuby answers true.
class Range
  def nonempty = any?
end
p (1..3).nonempty
p ("a".."c").nonempty

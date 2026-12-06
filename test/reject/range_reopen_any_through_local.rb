# A call on a local holding self, in a Range method, is refused as the call written on self is.
class Range
  def al = (a = self; a.any?)
end
p (1..3).al
p ("a".."c").al

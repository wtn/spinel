# A Range method called through a method object of a Range that may be boxed is refused as the call
# written in the Range method is: a blockless any? answered false for a Range of Strings.
class Range
  def mt = method(:any?).call
end
p (1..3).mt
p ("a".."c").mt

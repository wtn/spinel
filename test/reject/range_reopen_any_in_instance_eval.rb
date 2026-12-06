# A call in the block of an instance_eval on a Range that may be boxed is refused as the call
# written in the Range method is.
class Range
  def ps = instance_eval { any? }
end
p (1..3).ps
p ("a".."c").ps

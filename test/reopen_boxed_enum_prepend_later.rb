# A prepend in a later reopening, over a method of the class's own: a call
# between the two runs the class's own method.
module Sized
  def size = 99
end
class Enumerator
  def size = 5
end
def size_of(x) = p(x.size)
size_of([[1, 2].each, 2][ARGV.size])
class Enumerator
  prepend Sized
end
size_of([[1, 2].each, 2][ARGV.size])

# A send forwarder (`x.__send__(m, *a, &b)`) over a value that is an Array in
# one call and an object of a class with a method_missing in another. The
# send's find_index arm is the Array's name; an object of the class has no
# find_index, and its call reaches the class's method_missing, as a direct
# call does.
class Pt
  def initialize(x) = @x = x
  def method_missing(n, *a, &b)
    case n
    when :find_index then [:mm_find, *a]
    else @x.__send__(n, *a, &b)
    end
  end
  def respond_to_missing?(*) = true
end

class Sub < Pt
  def size = :own_size
end

def fwd(x, m, *a, &b) = x.__send__(m, *a, &b)

o = Pt.new([5, 6, 7])
s = Sub.new([1])
p fwd(o, :find_index, 7)
p fwd(o, :find_index)
p fwd(o, :size)
p fwd([5, 6], :find_index, 6)
p fwd(s, :size)
p fwd(s, :find_index, 1)
p fwd({ a: 1 }, :size)

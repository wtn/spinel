# A Class#== with a rest parameter answers for a class written by name.
class Q; end
S1 = Class.new(Q)
class Class
  def ==(*others) = others[0] == 1
end
p Integer == 1, Q == 1, S1 == 1, 3.class == 1, Q != 1, Q == 2

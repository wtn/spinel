# A method_missing forwarder handing its &block to a send: count with an
# argument leaves the block unused, on an Array and on a String held in
# the same ivar, beside count with a block.
class P
  def initialize(x) = @x = x
  def method_missing(m, *args, &block) = @x.send(m, *args, &block)
  def respond_to_missing?(n, p = false) = true
end

a = P.new([1, 2, 3, 2])
p a.count
p a.count(2)
p a.count { |v| v > 1 }
s = P.new("abcabc")
p s.count("a")
p s.count("ab", "b")
p s.index("c")

class Q
  def initialize(x) = @x = x
  def method_missing(m, *args, &block) = @x.send(m, *args, &block)
  def respond_to_missing?(n, p = false) = true
end
q = Q.new([1, 2, 3, 2])
p q.count(2)
p q.count { |v| v > 1 }

# Two forwarders of count in one program: a method_missing that sends to a
# program class's own count or to an Array, and a send forwarder with *args.
# The dispatch's builtin count answers an Integer beside the program count's
# Array, and is boxed where the slot is.
class Tally
  def count(x = nil, &b) = b ? [:blk, x, b.call(x)] : [:noblk, x]
end
class P
  def initialize(x) = @x = x
  def method_missing(m, *args, &block) = @x.send(m, *args, &block)
  def respond_to_missing?(n, p = false) = true
end
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)
t = P.new(Tally.new)
a = P.new([1, 2, 2])
p t.count(5) { |v| v.to_i * 2 }
p t.count(5)
p t.count { |v| 7 }
p a.count(2)
p a.count { |v| v > 1 }
p a.count
p fwd(Tally.new, :count, 3) { |v| v * 3 }
p fwd([1, 2, 2], :count, 2)
p fwd([1, 2, 2], :count) { |v| v == 2 }

# first and last with no argument through a forwarder `o.__send__(n, *a,
# &b)`, in a program with a class whose method_missing takes any name: the
# forwarded block is none at these calls, and the call is the blockless one.

class Hook
  def method_missing(n, *a) = [:hook, n]
end
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)

p fwd([3, 1, 2], :first), fwd([3, 1, 2], :last)
p fwd({ a: 1, b: 2 }, :first), fwd(1..4, :first)
p fwd(Hook.new, :first), fwd(Hook.new, :last)
p fwd([3, 1, 2], :map) { |x| x + 1 }, fwd([3, 1, 2], :sum), fwd([3, 1, 2], :size)

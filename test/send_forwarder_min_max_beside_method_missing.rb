# min and max through a forwarder `o.__send__(n, *a, &b)`, in a program with
# a class that has a method_missing: the send's arm splits on the count and
# each count takes the forwarded block.

class Hook
  def method_missing(n, *a) = [:hook, n]
end
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)

p fwd([3, 1, 2], :min), fwd([3, 1, 2], :max)
p fwd([3, 1, 2], :min, 2), fwd([3, 1, 2], :max, 2)
p fwd([3, 1, 2], :min) { |a, b| b <=> a }, fwd([3, 1, 2], :max) { |a, b| b <=> a }
p fwd({ a: 3, b: 1 }, :min), fwd(1..4, :max, 2)
p fwd(Hook.new, :min), fwd(Hook.new, :max, 2)

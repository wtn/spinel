# A forwarder `o.__send__(n, *a, &b)` given a builtin method's name, with
# its receiver an Array at one call and an object whose class has a
# method_missing at another: that object's call reaches method_missing,
# where the builtin's arm took it as a container.

def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)
class Hook
  def method_missing(n, *a, &b) = [:hook, n, a, b ? b.call(2) : nil]
end

a = [3, 1, 2]
p fwd(a, :sum), fwd(a, :sum) { |x| x * 2 }, fwd(a, :map) { |x| x + 1 }, fwd(a, :size)
p fwd(Hook.new, :sum, 5), fwd(Hook.new, :sum) { |x| x * 10 }
p fwd(Hook.new, :map) { |x| x + 1 }, fwd(Hook.new, :count), fwd(Hook.new, :size)
p fwd(Hook.new, :nope)
p fwd({ a: 1 }, :size), fwd(1..3, :sum)

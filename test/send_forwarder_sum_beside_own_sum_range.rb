# sum through a forwarder `o.__send__(m, *a, &b)` whose receiver is boxed
# (a Range among them), in a program that defines its own sum with a rest
# parameter: an Array, a Hash and a Range take the builtin's sum, with a
# seed or a block, and an object of the program takes its own.

def fwd(o, m, *a, &b) = o.__send__(m, *a, &b)
class Own
  def sum(*a, &b) = [:own_sum, a, b ? b.call(1) : nil]
end
p fwd([1, 2, 3], :sum, 5)
p fwd([1, 2, 3], :sum) { |x| x * 2 }
p fwd((1..3), :sum) { |x| x * 2 }, fwd((1..3), :sum, 0.5)
p fwd({ a: 1 }, :sum, 0) { |k, v| v }
p fwd(Own.new, :sum) { |x| x * 10 }, fwd(Own.new, :sum, 5)
p((fwd([1, 2, 3], :sum, 1, 2) rescue [$!.class, $!.message]))

# a class with its own method_missing, size and sum(*a): its object calls
# its own sum with a block
class Own2
  def method_missing(n, *a) = [:own2_mm, n]
  def size = :own2_size
  def sum(*a) = [:own2_sum, a]
end
[[1, 2, 3], { a: 1 }, Own2.new].each { |o| p [fwd(o, :sum) { |x| 1 }, fwd(o, :size)] }

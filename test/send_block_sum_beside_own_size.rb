# sum with a block sent to an Array or a Hash, beside a send of size, in a
# program with a class whose size and sum(*a) are its own and which has a
# method_missing: the builtin receivers take the builtin's sum and size.
def fwd(o, m, *a, &b) = o.__send__(m, *a, &b)
def t = (yield) rescue [$!.class, $!.message]
class Own
  def method_missing(n, *a) = [:own_mm, n]
  def size = :own_size
  def sum(*a) = [:own_sum, a]
end
vals = [[1, 2, 3], { a: 1 }]
vals.each { |o| p [t { fwd(o, :sum) { |x| 1 } }, t { fwd(o, :size) }] }
p fwd(Own.new, :size)

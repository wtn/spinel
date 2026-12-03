# count and sum with a written argument through a send forwarder
# `o.__send__(n, *a, &b)` given no block, beside a class with a
# method_missing: count counts the elements equal to the argument, and
# sum starts from it. With a block, count's argument wins and sum adds
# the block's values to it.
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)
class Hook
  def method_missing(n, *a, &b) = [:hook, n]
end
a = [3, 1, 2, 1]
p fwd(a, :count, 1), fwd(a, :count), fwd(a, :count) { |x| x > 1 }
p fwd(a, :sum, 10), fwd(a, :sum), fwd(a, :sum, 10) { |x| x * 2 }
p fwd(a, :sum, 0.5)
p fwd(Hook.new, :sort), fwd(Hook.new, :count, 1)

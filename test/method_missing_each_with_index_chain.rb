# each_with_index with no block, through a method_missing that hands its
# arguments and its block on with __send__, is the Enumerator a chain reads:
# the splat's arms by count each branch on block_given?, as the arm the
# block was written for does.
class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
  def respond_to_missing?(n, p = false) = @a.respond_to?(n, p)
end

w = W.new([1, 2, 3])
p w.each_with_index.map { |x, i| [x, i] }
p w.each_with_index.to_a
p w.each_with_index.select { |x, i| i > 0 }
p w.each_cons(2).map { |a, b| a + b }
p w.map.with_index { |x, i| x * i }
out = []
w.each_with_index { |x, i| out << x * 10 + i }
p out

class Bare
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
end

p Bare.new([4, 5]).each_with_index.to_a

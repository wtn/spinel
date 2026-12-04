# each_slice and each_cons with no block, through a method_missing that
# hands its arguments and its block on with __send__, over a target that
# may be an Array, a Hash or a Range. With two names sent through the hook,
# the hook runs as a function that takes its block as a proc, nil here, and
# the call answers the windows' Enumerator.

class W
  def initialize(o) = @o = o
  def method_missing(n, *a, &b) = @o.__send__(n, *a, &b)
end

xs = [[3, 1, 2], { a: 1, b: 2, c: 3 }, 1..3]
xs.each_index do |i|
  w = W.new(xs[i])
  p w.size
  p w.each_slice(2).to_a, w.each_cons(2).to_a
  p w.each_slice(2).map { |s| s.size }, w.each_cons(2).map(&:first)
  p w.each_with_index { |x, k| p [x, k] }
end

t = W.new(xs[0])
p t.tally
p t.each_slice(2).to_a

# each_slice and each_cons with a literal block, through a method_missing
# that hands its arguments and its block on with __send__, over a target
# that may be an Array, a Hash or a Range, beside other names sent through
# the hook. The block runs inline for one call and as a proc for another;
# the proc reads its parameter as the box it is passed.

class W
  def initialize(o) = @o = o
  def method_missing(n, *a, &b) = @o.__send__(n, *a, &b)
  def respond_to_missing?(n, p = false) = @o.respond_to?(n, p)
end

k = ARGV.size
w = W.new([[1, 2, 3, 4, 5], "x"][k])
p w.each_slice(2).to_a, w.each_cons(2).map { |a| a.size }, w.each_with_index.to_a
r = []; w.each_slice(2) { |s| r << s }; p r
q = []; w.each_cons(2) { |s| q << s.sum }; p q

xs = [[3, 1, 2], { a: 1, b: 2, c: 3 }, 1..3]
xs.each_index do |i|
  v = W.new(xs[i])
  p v.size
  v.each_cons(2) { |s| p s }
  p(v.each_slice(2) { |s| p s.size })
end

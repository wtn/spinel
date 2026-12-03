# find_index through a method_missing that hands its arguments and its block
# on with __send__, beside a forwarder over a value of several classes. The
# hook's find_index arm, a call that may reach the hook again, was split back
# into it, and the split's relowering missed the arm (renamed `itself`, its
# dyn_name find_index) and cleared the send's arms: the send was expanded
# again each round, and the analysis did not settle within its round cap.
# A larger program of the shape (each_with_object, partition, group_by,
# min_by, flat_map, tally and each_with_index through the same hook) prints
# wrong answers for other reasons, items 605, 626 and 629; this test checks
# what compiles and answers right.
class W
  def initialize(o) = @o = o
  def method_missing(n, *a, &b) = @o.__send__(n, *a, &b)
  def respond_to_missing?(n, p = false) = @o.respond_to?(n, p)
end

a = W.new([3, 1, 4])
p a.find_index(4)
p a.find_index { |x| x > 3 }
xs = [[1, 2, 2], { x: 1 }]
bx = W.new(xs[0])
p bx.size
p W.new(xs[1]).size

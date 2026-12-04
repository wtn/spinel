# A runtime-name send in a method inlined where its name is a Symbol
# literal, to a typed Array: the arms of the other names typed the caller's
# block, and the C did not build.

def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)
a = [3, 1, 2]
p fwd(a, :each_with_object, []) { |x, acc| acc << x * 2 }
p fwd(a, :partition) { |x| x > 1 }
p fwd(a, :group_by) { |x| x.odd? }
p fwd(a, :min_by) { |x| -x }
p fwd(a, :flat_map) { |x| [x, x] }
p fwd(a, :tally)
p fwd(a, :find_index) { |x| x == 1 }
p fwd(a, :sum) { |x| x * 10 }
p fwd(a, :each_with_index).to_a
p fwd(a, :fetch, 9) { |i| i * 2 }

class W
  def initialize(o) = @o = o
  def method_missing(n, *args, &b) = @o.__send__(n, *args, &b)
  def respond_to_missing?(n, p = false) = true
end
NAMES = %i[each_with_object partition group_by min_by flat_map tally find_index sum each_with_index]
w = W.new([3, 1, 4, 1, 5])
p w.partition(&:odd?)
p w.tally
p w.each_with_object([]) { |x, acc| acc << x }
p w.flat_map { |x| [x, x] }
p w.group_by(&:odd?)
p w.min_by { |x| -x }
p w.find_index { |x| x > 3 }
p w.sum { |x| x * 10 }
p w.each_with_index.to_a

# each_with_index beside find_index, and beside sum, in one program
def pair1(o) = [fwd(o, :each_with_index).to_a, fwd(o, :find_index) { |x| x == 2 }]
def pair2(o) = [fwd(o, :each_with_index).map { |x, i| x + i }, fwd(o, :sum)]
p pair1([3, 1, 2]), pair2([3, 1, 2])

# a name the method changes, or a block in it changes, is the one sent
def fwd2(o, n, &b)
  n = :first if n == :last
  o.__send__(n, &b)
end
def fwd3(o, n)
  [0].each { n = :first }
  o.__send__(n)
end
p fwd2([1, 2], :last), fwd3([1, 2], :last)

# a name the target does not have raises NoMethodError, or reaches its
# method_missing
p((fwd([1], :nope) rescue [$!.class, $!.name]))
class Hook
  def method_missing(n, *a) = [:hook, n]
  def respond_to_missing?(n, p = false) = true
end
def fwdh(o, n, *a, &b) = o.__send__(n, *a, &b)
p fwdh(Hook.new, :nope)

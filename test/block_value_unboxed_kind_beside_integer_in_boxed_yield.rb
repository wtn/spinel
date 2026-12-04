# A block whose value is a Class, a Module, a Method, a Proc, a lambda, a
# Range, a Rational, a Complex or a Regexp, beside a site of the same method
# whose block has an Integer: the value read from the yield is boxed, and
# each site's block has its own value. Through a forwarder that passes its
# block on and one that calls it from a block of its own.
class Nd
  attr_accessor :kid
  def m = 1
  def initialize(k = nil) = @kid = k
end
module Mo; end
def go(o, m, &b) = o.__send__(m, &b)
def via(o, m, &b) = o.__send__(m) { |v| b.call(v) }
def pick(a) = a.filter_map { |x| yield x }
def keep(a)
  r = []
  a.each { |x| v = yield x; r << v if v }
  r
end
a = [7, 8]
nd = Nd.new(Nd.new)
go(a, :each) { |x| x }
p(go(a, :filter_map) { |x| x })
p(go(a, :filter_map) { |x| nd.kid.class })
p(go(a, :filter_map) { |x| x.class })
p(go(a, :map) { |x| x > 7 ? Mo : Nd })
p(go(a, :flat_map) { |x| Comparable })
p(pick(a) { |x| x })
p(pick(a) { |x| x.class })
p(pick(a) { |x| nd.class })
p(keep(a) { |x| x })
p(keep(a) { |x| x > 7 ? Mo : nil })
p(keep(a) { |x| nd.kid.class })
via(a, :each) { |x| x }
p(via(a, :filter_map) { |x| x })
p(via(a, :filter_map) { |x| x.class })
p(via(a, :filter_map) { |x| Comparable })
p(go(a, :filter_map) { |x| nd.method(:m) }.map(&:call))
p(via(a, :filter_map) { |x| nd.method(:m) }.map(&:call))
p(go(a, :filter_map) { |x| proc { x } }.map(&:call))
p(via(a, :filter_map) { |x| proc { x } }.map(&:call))
p(go(a, :filter_map) { |x| ->(y) { y + x } }.map { |l| l.(1) })
p(via(a, :filter_map) { |x| ->(y) { y + x } }.map { |l| l.(1) })
p(go(a, :filter_map) { |x| (1..x) })
p(via(a, :filter_map) { |x| (1..x) })
p(go(a, :filter_map) { |x| Rational(x, 3) })
p(via(a, :filter_map) { |x| Rational(x, 3) })
p(go(a, :filter_map) { |x| Complex(x, 1) })
p(via(a, :filter_map) { |x| Complex(x, 1) })
p(go(a, :filter_map) { |x| /a#{x}/ })
p(via(a, :filter_map) { |x| /a#{x}/ })
p(go(a, :flat_map) { |x| (x..9) })
p(via(a, :map) { |x| x > 7 ? Rational(1, 2) : nil })

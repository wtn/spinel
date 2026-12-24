# spinel: int64
# A class reached through a value keeps its `new` when another call gives
# its initialize a Bignum and this one an Integer.
class K
  attr_reader :v
  def initialize(v) = @v = v
end
class L
  attr_reader :v
  def initialize(v) = @v = v
end
class Kw
  attr_reader :v
  def initialize(v:) = @v = v
end

$h = [K, 1]
$w = [Kw, 1]
def pick(c) = c ? K : L

big = 2**70
p K.new(big).v, L.new(big).v, Kw.new(v: big).v
p $h[0].new(1).v, pick(true).new(2).v, pick(false).new(3).v, (ARGV.empty? ? L : K).new(4).v
p $w[0].new(v: 5).v, $h[0].send(:new, 6).v, $h[0].new(big).v
x = pick(ARGV.empty?)
i = 7
p x.new(i).v, x.new(i + 1).v
a = (0...300).map { |n| $h[0].new(n) }
200.times { |n| "z#{n}" * 3 }
p a.each_with_index.count { |o, n| o.v == n }

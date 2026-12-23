# spinel: int64
# a parameter that takes an Integer at one call and a Bignum at another
# keeps its class's arm in a dispatch on a boxed value for both calls
class K
  attr_reader :v
  def initialize(v = 0) = @v = v
  def downto(n) = [:k, n]
  def two(a, b = 7) = [a, b]
  def []=(i, x)
    @w = [i, x]
  end
  attr_reader :w
  def self.m(n) = [:m, n]
end
def pick(n) = n > 0 ? 5 : nil

k = [K.new, 5][ARGV.size]
p k.downto(1), k.downto(2**70)
o = [K.new, "s"][ARGV.size]
p o.two(1, 2), o.two(3, 2**72), o.two(2**70)
p o.two(pick(1)), o.two(pick(0))
o[0] = 2**70
p o.w
o[0] = 5
p o.w
c = [K, 3][ARGV.size]
p c.m(1), c.m(2**70)
p c.new(2**70).v, c.new(5).v
z = nil
z = 3 if ARGV.size > 5
p c.new(z).v

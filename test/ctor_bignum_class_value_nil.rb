# spinel: int64
# A computed nil given to new through a class value stays nil in a parameter
# or member typed Bignum.
def may(i) = i > 0 ? i : nil
class A
  attr_reader :v
  def initialize(x) = @v = x
end
class B
  attr_reader :v, :r, :z
  def initialize(x, *r, z)
    @v = x
    @r = r
    @z = z
  end
end
class Kw
  attr_reader :v
  def initialize(v:) = @v = v
end
class Op
  attr_reader :v
  def initialize(a, x = 1) = @v = x
end
def f(x) = x
big = 2**70
p A.new(big).v, B.new(big, big).v, Kw.new(v: big).v, Op.new(1, big).v
c = [A, 1][ARGV.size]
d = [B, 1][ARGV.size]
k = [Kw, 1][ARGV.size]
o = [Op, 1][ARGV.size]
n = may(0)
p c.new(may(0)).v, c.new(n).v, c.new(nil).v, c.new(may(3)).v
x = d.new(may(0), 5)
p x.v, x.z, d.new(may(2), may(0)).v, d.new(may(2), may(0)).z
p k.new(v: may(0)).v, k.new(v: n).v, k.new(v: may(4)).v
p o.new(1, may(0)).v, o.new(1, n).v
class M
  def f(x) = x
  def g(x:) = x
end
m = M.new
p m.f(big), m.g(x: big)
q = [m, 1][ARGV.size]
p q.f(may(0)), q.f(n), q.g(x: may(0)), q.g(x: n)
S = Struct.new(:v)
D = Data.define(:v)
p S.new(big).v, D.new(big).v
s = [S, 1][ARGV.size]
e = [D, 1][ARGV.size]
p s.new(may(0)).v, s.new(n).v, s.new(may(5)).v, s.new.v
p e.new(may(0)).v, e.new(v: n).v, e.new(6).v

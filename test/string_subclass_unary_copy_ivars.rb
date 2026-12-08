# String#-@, #+@ and #dedup copy a String subclass instance without running
# its initialize, so an Integer or Float ivar of the copy reads nil.
class N < String
  def initialize(s)
    super(s)
    @n = 7
    @f = 1.5
  end
  attr_reader :f
  attr_writer :n
  def n = @n
  def plus = @n.nil? ? :unset : @n + 1
  def half = @f ? @f / 2 : :unset
end

x = N.new("x".dup)
y = -x
p x.n, x.f, x.plus, x.half
p y.n, y.f, y.plus, y.half, y.n.nil?, y.n.inspect, y.class, y.frozen?
p (-N.new("z".dup)).n

# +@ of an unfrozen one is the receiver; of a frozen one, a copy
p (+x).n, (+x).equal?(x)
fz = N.new("q".dup).freeze
z = +fz
p z.n, z.f, z.plus, z.equal?(fz), z.frozen?, fz.n

# dedup: a copy of an unfrozen one, the receiver when frozen
d = x.dedup
p d.n, d.plus, fz.dedup.n, fz.dedup.equal?(fz)

# A write after the copy
z.n = 3
p z.n, z.plus

# dup and clone carry the ivars
p x.dup.n, x.clone.f

# A subclass of the subclass, copied through a receiver typed as the parent
class M < N
  def initialize(s)
    super
    @k = 9
  end
  def k = @k
end
m = M.new("m".dup)
p m.k, m.n, (-m).k, (-m).n, (-m).class

# Another String subclass that nothing copies keeps its values
class Plain < String
  def initialize(s)
    super(s)
    @w = 4
  end
  def w = @w
end
pl = Plain.new("p".dup)
p pl.w, pl.w + 1, pl.dup.w

# An ordinary class is not touched
class Pt
  def initialize = @v = 2
  def v = @v
end
p Pt.new.v + 1, -Pt.new.v

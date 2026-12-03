# An attr_accessor's writer through a send on a boxed receiver, in a program
# where another class has its own `def z=`: with a block pass, with a splat
# that is the whole list, and through a forwarder's method_missing. The
# attr class stores the value and the call's value is the argument; the
# other class runs its method.
def t = (yield) rescue [$!.class, $!.message]
class Pt
  attr_accessor :z
end
class Lg
  def z=(v)
    @z = [:c, v]
  end
  def zz = @z
end
class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(*) = true
end
def ws(o, *a) = o.__send__(:z=, *a)
def wb(o, *a, &b) = o.__send__(:z=, *a, &b)
def wm(o, m, *a, &b) = o.public_send(m, *a, &b)
v = [Pt.new, Lg.new, [1]]
v.each do |o|
  p t { ws(o, 3) }, t { ws(o) }, t { ws(o, 1, 2) }, t { wb(o, "s") }, t { wb(o, nil) { 1 } }, t { wm(o, :z=, 2.5) }, t { wm(o, :z=, [1, :a]) }
end
p v[0].z, v[1].zz
one = [7]
v.each { |o| p t { o.__send__(:z=, *one) } }
v.first(2).each { |o| f = Fwd.new(o); p((f.z = 9)); p t { f.__send__(:z=, 4) } }
p v[0].z, v[1].zz

# An attr_writer or attr_accessor called through a send that forwards a
# block (`o.__send__(m, v, &b)`), on a boxed receiver: the writer stores the
# value and the call's value is the value, with and without a block given.
def t = (yield) rescue [$!.class, $!.message]
class Pt
  attr_accessor :z
  attr_writer :w
  def w2 = @w
  def z2 = @z
end
class Q
  attr_accessor :z
  def z2 = @z
end
def f1(o, v, &b) = o.__send__(:z=, v, &b)
def fz(o, *args, &b) = o.__send__(:z=, *args, &b)
def fw(o, m, *args, &b) = o.__send__(m, *args, &b)
def fp(o, v, &b) = o.public_send(:z=, v, &b)
vals = [Pt.new, Q.new, [1]]
o = vals[0]
p t { f1(o, 4) }, o.z2, t { fz(o, 5) }, o.z2, t { fw(o, :z=, 6) }, o.z2, t { fp(o, 7) }, o.z2
p t { f1(o, 8) { 1 } }, o.z2, t { fw(o, :w=, "s") }, o.w2
p t { f1(vals[1], "q") }, vals[1].z2
p t { f1(vals[2], 1) }.first, t { fz(o) }.first

class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(m, p = false) = true
end
fs = vals.map { |v| Fwd.new(v) }
p t { fs[0].z = 5 }, t { fs[0].z2 }, t { fs[1].z = "s" }, t { fs[1].z2 }, t { fs[0].w = 2 }, t { fs[0].w2 }

# first, last, take, drop, at, dig and values_at with a block pass on a boxed
# receiver, in a program where a class has method_missing: an Array or a
# Hash runs the read and leaves the block unused, an object of the class
# runs method_missing with the block, and a String or nil raises
# NoMethodError. The same reads through a forwarder whose method_missing
# hands on its arguments and its block.
def t = (yield) rescue [$!.class, $!.message]
class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(m, p = false) = true
end
class MM
  def method_missing(m, *args, &block) = [m, args, block ? block.call : nil]
  def respond_to_missing?(m, p = false) = true
end
def e1(o, &b) = o.first(&b)
def e2(o, n, &b) = o.first(n, &b)
def e3(o, *a, &b) = o.first(*a, &b)
def l1(o, &b) = o.last(&b)
def l2(o, n, &b) = o.last(n, &b)
def k1(o, n, &b) = o.take(n, &b)
def d1(o, n, &b) = o.drop(n, &b)
def a1(o, i, &b) = o.at(i, &b)
def g1(o, *ks, &b) = o.dig(*ks, &b)
def v1(o, i, j, &b) = o.values_at(i, j, &b)
vals = [{ a: 1, b: 2 }, [3, 1, 2], MM.new, "abc", nil]
vals.each do |o|
  p t { e1(o) }, t { e1(o) { 7 } }, t { e2(o, 2) }, t { e3(o) }, t { e3(o, 2) }, t { e3(o, 2) { 8 } }
  p t { l1(o) }, t { l2(o, 2) }, t { k1(o, 1) }, t { d1(o, 1) }, t { a1(o, 0) }, t { g1(o, 0) }, t { v1(o, 0, 1) }
end
fs = vals.first(2).map { |v| Fwd.new(v) }
fs.each do |f|
  p t { f.first }, t { f.first(2) }, t { f.take(1) }, t { f.drop(2) }, t { f.size }
end
p t { fs[1].last }, t { fs[1].last(2) }, t { fs[1].at(1) }, t { fs[1].values_at(0, 2) }, t { fs[1].dig(0) }
p t { fs[0].dig(:a) }, t { fs[0].values_at(:a, :b) }
# an object with no method of the name: the NoMethodError has the name called
class Own
  def zed = 1
end
def rd(o, m, *a, &b) = o.__send__(m, *a, &b)
own = [[1, 2], Own.new][1]
p t { rd(own, :values_at, 0) }, t { rd(own, :values_at, 0, 1) { } }, t { v1(own, 0, 1) }
p t { rd(own, :at, 0) }, t { rd(own, :dig, 0) }, t { rd(own, :first) }, t { rd(own, :first, 1) }, t { rd(own, :last) }, t { rd(own, :take, 1) }, t { rd(own, :drop, 1) }
p t { e1(own) }, t { k1(own, 1) }, t { a1(own, 0) }, t { g1(own, 0) }

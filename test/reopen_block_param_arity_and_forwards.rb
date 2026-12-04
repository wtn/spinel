# A reopened builtin method that names its block takes a forwarded block as
# it is, so `b.arity` is the caller's block's; `b&.arity` on a method's own
# block is nil with no block; and `each_slice(n).map(&b)` in a reopened Array
# passes each slice to the block.
class Hash
  def select(&b) = [:sel, b.arity]
  def map(&b) = [:map, b.arity]
  def each(&b) = [:each, b.arity]
end
class Array
  def each_with_index(&b) = [:ewi, b.arity]
end
def hs(h, &b) = h.select(&b)
def hm(h, &b) = h.map(&b)
def he(h, &b) = h.each(&b)
def ae(a, &b) = a.each_with_index(&b)
h = { a: 1 }
p hs(h) { |k| k }, hs(h) { |k, v| k }, hs(h) { 1 }
p hm(h) { |k| k }, hm(h) { |k, v| k }
p he(h) { |k| k }, he(h) { |k, v| k }
p ae([1]) { |x| x }, ae([1]) { |x, i| x }, ae([1]) { |x, i, z| x }
p h.select { |k| k }, h.select { |k, v| k }
class Array
  def ar(&b) = b&.arity
  def ar2(&b)
    n = b&.arity
    n ? n + 1 : :none
  end
end
class Foo
  def ar(&b) = b&.arity
end
def top(&b) = b&.arity
def reg(r = nil) = r&.source
def lam(q = nil) = q&.lambda?
def par(q = nil) = q&.parameters
p [1].ar { |x| x }, [1].ar { |x, y| x }, [1].ar
p [1].ar2 { |x| x }, [1].ar2
p Foo.new.ar { 1 }, Foo.new.ar
p top { |a, b, c| a }, top
p reg(/ab/), reg, lam(-> {}), lam, par(proc { |a| a }), par
class Array
  def pairs(&b) = each_slice(2).map(&b)
  def wins(&b) = each_cons(2).select(&b)
  def tot(&b) = each_slice(2).sum(&b)
  def fm(&b) = each_slice(3).flat_map(&b)
  def cnt(&b) = each_cons(2).count(&b)
  def pm(n, &b) = each_slice(n).map(&b)
end
a = [1, 2, 3, 0]
p a.pairs { |x, y| [x, y] }
p a.pairs { |pr| pr.sum }
p a.wins { |x, y| x < y }
p a.tot { |x, y| x * y }
p a.fm { |s| s.reverse }
p a.cnt { |x, y| x > y }
p a.pm(3) { |s| s.size }
pr = proc { |x, y| x + y }
p a.pairs(&pr)
p ["a", "b", "c"].pairs { |x, y| "#{x}#{y}" }
class String
  def each_char(&b) = [:ec, b ? b.call("z") : nil]
end
def sc(s, &b) = s.each_char(&b)
p sc("ab") { |c| c.upcase }
p "ab".each_char { |c| c + c }

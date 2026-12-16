# Aliases of Hash, Array and String methods in subclasses, called on a
# receiver of more than one class

class H < Hash
  alias_method :zf, :fetch
  alias_method :zs, :store
  alias_method :zd, :delete
  alias_method :zb, :[]
end

class A < Array
  alias_method :af, :fetch
  alias_method :aat, :at
  alias_method :ad, :delete
  def g(i, &b) = self.fetch(i, &b)
end

class SA < Array
  alias_method :sf, :fetch
end

class S < String
  alias_method :si, :index
  alias_method :sb, :[]
end

h = H.new
h["a"] = 1
h[:m] = "mixed"
x = [h, [1], "s"][ARGV.size]
p x.zf("a"), x.zf(:m), x.zf("q", 7)
p(x.zf("q") { |k| k * 2 })
p x.zs("b", 3), x.zb("b"), x.zd("b"), x.zd("b")
p(x.zd("q") { |k| "no #{k}" })
begin
  x.zf("nope")
rescue KeyError => e
  puts e.message
end

a = A.new([1, 2, 3])
y = [a, {}, "s"][ARGV.size]
p y.af(1), y.af(9, :d), y.aat(-1)
p(y.af(9) { |i| i * 2 })
p(y.g(7) { |i| i * 3 })
p y.g(0)
begin
  y.af(9)
rescue IndexError => e
  puts e.message
end
p y.ad(2), y

sa = SA.new(%w[p q])
z = [sa, {}][ARGV.size]
p z.sf(1), z.sf(5, "d")
p(z.sf(5) { |i| "b#{i}" })

s = S.new("hello")
w = [s, [], 1][ARGV.size]
p w.si("l"), w.sb(1), w.sb(1, 3)

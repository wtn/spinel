# A Proc's parameter through a collection in its body: a Bignum made of an
# Integer while it is bound, and the fresh value of `pr === value`
# spinel: gc-stress
class H; define_method(:id) { |x| x }; end
class Kx
  def initialize(n) = @n = n
  def inspect = "K#{@n}"
end
def junk = 5.times.map { |i| "j" * (i + 4) }.size
def many(v)
  20.times.map { yield(v) }.uniq.size
end

f = ->(x) { H.new.id(x) }
p f.yield(2**70)
r = f.yield(-5)
p r + 1, f.yield(-5)
g = ->(x) { junk; [x] }
p g.call(2**70), g.call(-5), g.(6), g[7], (g === 8), g.send(:call, 9)
h = ->(x) { junk; x + 1 }
p h.call(2**70), h.call(3)
p many(-5) { |v| g.call(v) }

q = ->(x) { junk; [x] }
p q === "ab" * 3
p q === [1, 2].map { |z| z + 1 }
p q === Kx.new("a" * 2)
p q === { a: "h" * 3 }
s = ->(x) { junk; x.inspect }
p s === [9] * 3, s === Kx.new("b" * 2)
t = [q, /b+/, Kx][ARGV.size]
p t === "bb" * 2

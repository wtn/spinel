# A method of a reopened Object that yields an Array or Hash literal, on
# its own or beside a yield of its self: a store through the block
# parameter widens the literal, as a store into the literal written there
# does, and fills the receiver where self is yielded.
class Object
  def g = yield([])
  def g9 = yield([9])
  def br(f) = f ? yield(self) : yield([])
  def ym = (yield(self); yield([]))
  def yf(f) = f ? yield(self, 1) : yield([5], self)
  def hb(f) = f ? (yield self) : (yield({}))
  def hy = yield({})
  def yss(a) = yield(*a, self)
end

p(1.g { |x| x.push(:q) })
p(1.g9 { |x| x << :r })
p([2].br(false) { |x| x.push(:f) })
d = [1]
p(d.br(true) { |x| x.push(:t) })
p d
a = [1]
p(a.ym { |x| x.push(:m) })
p a
c = [3]
p(c.yf(true) { |x, y| x.push(:t) })
p c
e = [4]
p(e.yf(false) { |x, y| x.push(:u) })
p e
h = {a: 1}
p(h.hb(true) { |x| x[:b] = 2; x })
p h
p(1.hb(false) { |x| x[:c] = 3; x })
p(1.hy { |x| x["s"] = 1; x })

f = [7]
p(f.ym { |x| x.size })
p f.sum
s = [6]
p(s.yss([5]) { |n, x| n })
p s

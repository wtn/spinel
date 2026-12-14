class Object
  def ys3 = yield(self, 1)
  def ys4 = yield(2, self)
  def ys5(f) = f ? yield(self, :tag) : yield(self, nil)
  def ys1 = (yield self; self)
end

a = [1]; a.ys3 { |x, n| x.push(:z) }; p a
b = [1]; b.ys4 { |n, x| x.push(:z) }; p b
c = [1]; c.public_send(:ys3) { |x, n| x.push("s") }; p c
d = [1]; d.__send__(:ys4) { |n, x| x << 2.5 }; p d
e = [1]; e.ys5(true) { |x, t| x.push(:lit) }; p e
f = [1]; f.ys5(false) { |x, t| x.push(:end) }; p f
g = [1]; g.ys1 { |x| x.push(:one) }; p g
h = [1]; h.ys3 { |x, n| x.push(n) }; p h

class Object
  def ys = yield(self)
end
p [1, 2].ys { |x| x.push(:a) }
p [1, 2].ys { |x| x.size }

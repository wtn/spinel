# `&m` on an Enumerator hands the Method values its other `&m` calls never
# typed it for.
def dbl(x) = x
def go(a)
  p [1, 2].map(&a)
  p [1].each_slice(1).map(&a)
  p ["s"].each_slice(1).map(&a)
end
go(method(:dbl))
def one(x) = x
m = method(:one)
p [1, 2].map(&m)
p [3].each_cons(1).map(&m), [3].each_slice(1).flat_map(&m)
p [[1, 2]].each.select(&m)
def two(x) = x
class K
  def t(x) = x
  def run
    p [1].map(&method(:t))
  end
end
K.new.run
n = method(:two)
p n.call(1)
p [1].each_slice(1).map(&n)
e = [[4]].each
p e.map(&n)
def opt(x, y = 2) = [x, y]
o = method(:opt)
p [1].map(&o)
p [1].each_slice(1).map(&o)

# A Method picked at run time, from an Array or a Hash, takes the elements
# an Enumerator hands it through `&m`.
def f(x) = x
def g(x) = [x]
def two(a, b = 2) = [a, b]
class K
  def h(x) = x
  def run(i)
    m = [method(:h), method(:f)][i]
    p [[1]].map(&m), [1].each_slice(1).map(&m), ["s"].map(&m)
  end
end
i = ARGV.size
m = [method(:f), method(:g)][i]
p [1, 2].map(&m), [1].each_slice(1).map(&m), ["s"].each_slice(1).map(&m), [1.5].map(&m), [:a].each_cons(1).map(&m)
K.new.run(i)
t = [method(:two)][i]
p [1].map(&t), [1].each_slice(1).map(&t)
h = { k: method(:f) }
p [[2]].each.map(&h[:k]), (1..2).each_slice(2).map(&h[:k])
pr = [->(x) { x }, method(:g)][i]
p [1].each_slice(1).map(&pr)
sy = [:to_s, method(:g)][i]
p [1].map(&sy)
n = [nil, method(:g)][i]
p [1].map(&n).to_a

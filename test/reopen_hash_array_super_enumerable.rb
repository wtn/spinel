# super in a reopened Hash#select or Array#select (and reject, map, sort_by)
# runs Enumerable's method over the elements each yields: pairs for a Hash.
class Hash
  def select(&b) = super
  def reject(&b)
    r = super
    [:hash_reject, r]
  end
  def map(&b) = super(&b)
  def sort_by(&b) = super { |pair| -b.call(pair) }
end
class Array
  def select(&b) = super
  def map(&b)
    r = super
    [:array_map, r]
  end
  def sort_by(&b) = super { |v| -b.call(v) }
end
h = { a: 1, b: 2, c: 3 }
pr = proc { |k, v| v > 1 }
p h.select(&pr)
p h.select { |k, v| v > 1 }
p h.select { |pair| pair[1] < 3 }
n = 0
p h.reject { |k, v| n += v; v > 1 }
p n
p h.map { |k, v| [v, k] }
p h.sort_by { |pair| pair[1] }
def go_h(o, f) = o.select(&f)
p go_h(h, pr)
a = [1, 2, 3]
odd = proc { |v| v.odd? }
p a.select(&odd)
p a.select { |v| n += v; v > 1 }
p n
p a.map { |v| v * 2 }
p a.sort_by { |v| v }
p a.select.class
def go_a(o, f) = o.select(&f)
p go_a(a, odd)
p({}.select { true })
p [].map { 1 }

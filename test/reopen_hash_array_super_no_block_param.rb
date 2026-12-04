# `super` in a reopened Hash or Array method with no block parameter, or an
# anonymous one, passes the caller's block to Enumerable's method, and with
# no block returns the Enumerator.
class Array
  def select = super
  def reject
    super
  end
  def map = super()
  def sort_by(&) = super
  def filter
    r = super
    r
  end
  def collect = super { |x| x.to_s }
end
class Hash
  def select = super
  def reject = super
  def map = super
end
a = [3, 1, 2]
p a.select { |v| v > 1 }
p a.reject { |v| v > 1 }
p a.map { |v| v * 2 }
p a.sort_by { |v| -v }
p a.filter { |v| v.odd? }
p a.collect
p a.select.class, a.map.class, a.reject.class, a.sort_by.class
p a.select.to_a, a.map.with_index { |v, i| v + i }
pr = proc { |v| v > 2 }
p a.select(&pr), a.reject(&pr)
out = []
a.map { |v| out << v }
p out
h = { a: 1, b: 2 }
p h.select { |k, v| v > 1 }
p h.reject { |k, v| v > 1 }
p h.map { |k, v| [k, v * 2] }
def fw(x, &b) = x.select(&b)
p fw(a) { |v| v < 3 }
p a.method(:select).arity, a.method(:map).parameters
class Hash
  def sort_by = super
  def filter
    return :none unless block_given?
    super.size
  end
end
h2 = { b: 2, a: 1 }
p h2.sort_by { |k, v| v }
p h2.filter { |k, v| v > 1 }, h2.filter

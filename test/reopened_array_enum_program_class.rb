# A program reopening Array's sort, minmax, uniq, zip, each_slice, min,
# max and sort_by: a program class that includes Enumerable, a typed Hash
# and a Range run them with the builtin, as CRuby's Enumerable does, and
# an Array calls the program's methods.
class Array
  def sort(&b) = [:asort, b ? [b.lambda?, b.arity] : nil]
  def minmax(&b) = [:aminmax]
  def uniq(&b) = [:auniq]
  def zip(*a, &b) = [:azip]
  def each_slice(n, &b) = [:aslice]
  def min(*a, &b) = [:amin]
  def max(*a, &b) = [:amax]
  def sort_by(&b) = [:asortby]
end

class Tri
  include Enumerable
  def each = (yield 3; yield 1; yield 2)
end

t = Tri.new
p t.sort
p t.sort { |a, b| b <=> a }
p t.minmax
p t.uniq
p t.each_slice(2).to_a
p t.zip([1, 2, 3])
p t.min, t.max
p t.sort_by { |x| -x }

h = {b: 1, a: 2}
p h.min, h.max
p h.sort_by { |k, v| v }

r = (1..3)
p r.sort_by { |x| -x }
p r.min, r.max
p r.minmax

a = [2, 1]
p a.sort, a.minmax, a.uniq, a.zip, a.min, a.max, a.sort_by { |x| x }

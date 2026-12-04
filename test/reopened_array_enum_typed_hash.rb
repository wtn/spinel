# A program reopening sort, uniq, minmax and zip on Array: a typed Hash or
# Range runs them with the builtin, as CRuby's Enumerable does, and an
# Array calls the program's methods.
class Array
  def sort(&b) = [:asort, b ? [b.lambda?, b.arity] : nil]
  def uniq(&b) = [:auniq]
  def minmax(&b) = [:aminmax]
  def zip(*a, &b) = [:azip]
end
h = {b: 1, a: 2}
p h.sort
p h.sort { |x, y| x <=> y }
p h.uniq
p h.minmax
p h.zip([1, 2])
r = (1..3)
p r.sort { |x, y| y <=> x }
p r.sort
p [2, 1].sort, [2, 1].uniq

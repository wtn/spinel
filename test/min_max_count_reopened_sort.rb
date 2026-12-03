# min(n) and max(n) with a comparator, in a program that gives Array and
# Hash their own sort: max and min call neither, as in CRuby.

class Array
  def sort(&b) = [:own_array_sort]
end
class Hash
  def sort(&b) = [[:own_hash_sort, 0]]
end

cbs = [proc { |a, b| a <=> b }]
by_value = [proc { |x, y| x[1] <=> y[1] }]
cmp = proc { |a, b| b <=> a }
xs = [3, 1, 2]
h = { a: 3, b: 1, c: 2 }
p xs.max(2, &cbs[0]), xs.min(2, &cbs[0]), xs.max(2, &cmp), xs.min(2) { |a, b| a <=> b }
p h.max(2, &by_value[0]), h.min(1, &by_value[0]), h.max(2) { |x, y| x[1] <=> y[1] }
p xs.sort, h.sort

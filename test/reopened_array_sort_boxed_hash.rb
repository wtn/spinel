# A program reopening sort on Array alone: a boxed Hash sorts its pairs
# with the builtin, given a block or none.
class Array
  def sort(&b) = [:asort, b ? [b.lambda?, b.arity] : nil]
end

xs = [[3, 1, 2], {k: 1, j: 2}]
xs.each { |v| p v.sort { |a, b| b <=> a } }
xs.each { |v| p v.sort }

ys = [[3, 1, 2], {k: 1, j: 2}]
w = ys[1]
p w.sort { |a, b| b <=> a }
p w.sort

# A program reopening sort on Hash alone, or on Array alone: a boxed value
# of the other container sorts with the builtin, given a block, a callable
# or neither.
class Hash
  def sort(&b) = [:hsort, b ? [b.lambda?, b.arity] : nil]
end

cmp = ->(a, b) { b <=> a }
xs = [[3, 1, 2], {k: 1}]
xs.each { |v| p v.sort { |a, b| b <=> a } }
xs.each { |v| p v.sort(&cmp) }
xs.each { |v| p v.sort }

ys = [[3, 1, 2], {k: 1}]
w = ys[0]
p w.sort { |a, b| b <=> a }
p w.sort

xs.each { |v| p v.sort { |a, b| b <=> a } if v.is_a?(Array) }

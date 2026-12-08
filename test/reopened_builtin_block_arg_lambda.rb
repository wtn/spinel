# A program reopening Array or Hash with a method taking &b, called with
# &callable: the method's b is the callable itself, a lambda keeping its
# lambda? and its arity.
class Array
  def sort(&b) = [:sort, b ? [b.lambda?, b.arity] : nil]
  def inject(&b) = [:inject, b ? [b.lambda?, b.arity] : nil]
end

class Hash
  def sort(&b) = [:hsort, b ? [b.lambda?, b.arity] : nil]
end

one = ->(x) { x }
two = proc { |a, b| b <=> a }
mul = ->(a, b) { a * b }

# a typed receiver
p [5, 4].sort(&one)
p [5, 4].sort(&two)
p [5, 4].sort
p [1, 2].inject(&mul)
p [1, 2].inject(&one)

# a boxed receiver
xs = [[3, 1, 2], "s"]
v = xs[0]
p v.sort(&one)
p v.sort(&two)
p v.sort

# a Hash
p({a: 1}.sort(&one))
p({a: 1}.sort(&two))

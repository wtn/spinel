# A reopened Array#sort(&b) called on a block parameter, with and without
# an is_a? guard, and on a method parameter: b is the lambda itself.
class Array
  def sort(&b) = [:asort, b ? [b.lambda?, b.arity] : nil]
end

one = ->(x) { x }
two = proc { |a, b| b <=> a }
xs = [[3, 1, 2], "s"]

xs.each { |v| p v.sort(&one) if v.is_a?(Array) }
xs.each { |v| p v.sort(&two) if v.is_a?(Array) }
[[2, 1], [4, 3]].each { |v| p v.sort(&one) }
xs.each do |v|
  p v.sort(&one)
rescue NoMethodError => e
  p e.class
end

v = xs[0]
p v.sort(&one)

def f(v, b) = v.sort(&b)
p f(xs[0], one)

ys = [[3, 1, 2], {k: 1}]
w = ys[0]
p w.sort(&one)

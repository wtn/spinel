# Enumerable methods through a method_missing that sends the name on,
# `def method_missing(n, *a, &b) = @a.__send__(n, *a, &b)`, where the
# program spells none of the names as a Symbol or a String.

class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
  def respond_to_missing?(n, p = false) = true
end

w = W.new([3, 1, 2])
p w.each_with_object([]) { |x, acc| acc << x * 2 }
p w.partition { |x| x > 1 }
p w.group_by { |x| x.odd? }
p w.min_by { |x| -x }
p w.flat_map { |x| [x, x] }
p w.tally
p w.find_index { |x| x == 1 }
p w.sum { |x| x * 10 }
p w.each_with_index.to_a
p W.new([1, 2]).each_with_object([]) { |x, acc| acc << x }

h = W.new({ a: 1, b: 2 })
p h.each_with_object([]) { |(k, v), acc| acc << k }
p h.min_by { |k, v| -v }

# a forwarder whose target is a typed Array alone, with several of the names
class A
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
  def respond_to_missing?(n, p = false) = true
end
x = A.new([3, 1, 4, 1, 5])
p x.partition(&:odd?), x.tally, x.each_with_object([]) { |v, acc| acc << v * 2 }
p x.group_by(&:odd?), x.min_by { |v| -v }, x.find_index { |v| v > 3 }, x.sum { |v| v * 10 }

# A class under BasicObject has the methods of Comparable or Enumerable when it includes the module
class Ver < BasicObject
  include ::Comparable
  def initialize(v) = @v = v
  def v = @v
  def <=>(o) = @v <=> o.v
end
a, b = Ver.new(1), Ver.new(2)
p a < b, a <= b, a > b, a >= b, a == Ver.new(1), a != b, a.between?(a, b), a.clamp(b, b).v
class Items < BasicObject
  include ::Enumerable
  def each = (yield 3; yield 1; yield 2; self)
end
i = Items.new
p i.to_a, i.sort, i.map { |x| x * 2 }, i.first, i.min, i.max, i.sum, i.include?(1), i.select { |x| x > 1 }, i.reduce(:+), i.count
p i.each_with_index.to_a, i.each_slice(2).to_a, i.sort_by { |x| -x }, i.to_set.size, i.tally, i.zip([1, 2, 3])
class Bare < BasicObject; end
[-> { Bare.new < Bare.new }, -> { Bare.new.to_a }, -> { Ver.new(1).to_a }, -> { Items.new < 1 }, -> { Ver.new(1).puts }].each do |l|
  l.call
rescue NoMethodError => e
  puts e.message
end
p Ver.ancestors.take(2), Ver.method_defined?(:<), Ver.instance_method(:<).owner

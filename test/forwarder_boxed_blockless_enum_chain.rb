# A method_missing forwarder that may be one taking no &block (V) or one
# handing its block on (W), boxed: a blockless collector's Enumerator gets
# with_index { }, each { } or with_object(memo) { } after the forwarder
# returns, and runs the collector, where the block was handed to the
# forwarder's call and dropped by V's.
def t = (yield) rescue [$!.class, $!.message]
class V
  def initialize(o) = @o = o
  def method_missing(m, *args) = @o.__send__(m, *args)
end
class W
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
end
[0, 1].each do |k|
  w = [V, W][k].new([4, 1, 3])
  h = [V, W][k].new({ a: 1, b: 2 })
  p t { w.partition.with_index { |x, i| x > 1 } }, t { w.min_by.with_index { |x, i| x } }
  p t { w.partition.each { |x| x > 1 } }, t { w.group_by.each { |x| x.odd? } }
  p t { w.max_by.with_object([]) { |x, m| m << x } }, t { w.find.each { |x| x < 4 } }
  p t { w.map.with_index { |x, i| x * i } }, t { h.min_by.each { |k, v| -v } }
end

# A number and an object: the comparisons and the bit operators go by the coerce of the object
class Num < Numeric
  attr_reader :v
  def initialize(v) = @v = v
  def coerce(o) = [self.class.new(o), self]
  def <=>(o) = v <=> o.v
end
class NoOrder < Num
  %i[> < >= <= <=>].each { |op| define_method(op) { |_| nil } }
end
class NilPair < Num; def coerce(o) = nil; end
class NoCoerce < Num; undef coerce; end
class Raises < Num; def coerce(o) = raise(IOError, "c"); end
class Short < Num; def coerce(o) = [1]; end
class Bits; def coerce(o) = [o, 6]; end
class Plain; end
class Own; def coerce(o) = [self, o]; def &(o) = nil; def |(o) = "or #{o}"; private def ^(o) = 1; end
def try
  yield
rescue StandardError => e
  "#{e.class}: #{e.message}"
end
[Num, NoOrder, NilPair, NoCoerce, Raises, Short, Bits, Plain].each do |k|
  o = k.instance_method(:initialize).arity == 1 ? k.new(3) : k.new
  [1, 2**70, 1.5].each do |x|
    puts "#{k} #{x}", %i[> < >= <= <=>].map { |op| try { x.public_send(op, o) }.inspect }.uniq
    puts try { x > o }.inspect, try { x < o }.inspect
  end
end
[Bits.new, Plain.new, Own.new, Num.new(1), NilPair.new(1), nil, true, 1.5, "a", 2r, 1i].each do |o|
  [5, 2**70].each { |x| p try { x & o }, try { x | o }, try { x ^ o }, try { x.send(:&, o) } }
end
p [3, 1].max, 5 & 3, 5 | 2**65, -1 ^ 2**64, (1 <=> Plain.new)
p try { 1.clamp(NoOrder.new(1), NoOrder.new(2)) }

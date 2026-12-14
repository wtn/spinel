# program subclasses of Monitor, OpenStruct and Enumerator

require "monitor"
require "ostruct"

class M < Monitor
  def twice(&blk) = synchronize { synchronize(&blk) }
end
m = M.new
p m.synchronize { :msub }, m.twice { :nested }, m.class, m.is_a?(Monitor)
p m.mon_locked?, m.try_enter, m.mon_owned?, m.exit
c = m.new_cond
p c.class
class M2 < Monitor
  def initialize(tag)
    super()
    @tag = tag
  end
  attr_reader :tag
end
m2 = M2.new(:t)
p m2.tag, m2.synchronize { m2.tag }, m2.instance_variables

class OS < OpenStruct
  def shout = a.to_s.upcase
end
o = OS.new(a: 1, b: "two")
p o.a, o.b, o[:a], o.to_h, o.respond_to?(:a), o.respond_to?(:zz), o.class, o.shout
o.c = 3
o[:d] = 4
p o.c, o.d, o.dig(:b), o.each_pair.to_a
p o.each_pair { }.equal?(o)
p o.inspect, o.to_s
p o == OS.new(a: 1, b: "two", c: 3, d: 4), o.delete_field(:c), o.c
p o.is_a?(OpenStruct)
class OS2 < OpenStruct
  def initialize(h = {}, extra: 1)
    super(h)
    self.extra = extra
  end
end
p OS2.new({ x: 1 }, extra: 5).to_h

class E2 < Enumerator; end
e = E2.new { |y| y << 1 << 2 << 3 }
p e.map { |x| x * 3 }, e.to_a, e.next, e.next, e.class, e.is_a?(Enumerator), e.include?(2)
p e.each_slice(2).to_a, e.with_index.to_a, e.first(2), e.size
class E3 < Enumerator
  def initialize(n)
    super() { |y| n.times { |i| y << i } }
  end
end
p E3.new(3).to_a, E3.new(2).map { |x| x + 1 }

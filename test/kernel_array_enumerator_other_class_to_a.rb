# Array() of a boxed Enumerator walks it where another class has a to_a or to_ary
class Bag
  attr_reader :to_a
  def initialize = @to_a = [9]
end
class Pair
  def to_ary = [1, 2]
end
class Loose
  def method_missing(name, *args) = name == :to_ary ? nil : super
  def respond_to_missing?(name, all = false) = name == :to_ary
end
module Listed
  def to_a = [:listed]
end
class Member
  include Listed
  def respond_to?(name, all = false) = false
end

def conv(x) = Array(x)

values = [3, [4, 5].each, "ab".each_char, 1.step(5, 2), [6, 7].each_with_index, { a: 1 }.each, 2.times]
values.each { |v| p Array(v) }
p values.flat_map { |v| Array(v) }
p conv([1].each + [2])
p conv(Enumerator.new { |y| y << 1 << 2 })
p conv(Bag.new), conv(Pair.new), conv(nil), conv("s"), conv(1..3)
p conv(Loose.new).size, conv(Member.new).size
p conv("ab".match(/(a)(b)/))

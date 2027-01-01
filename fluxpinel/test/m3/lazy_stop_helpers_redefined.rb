# The methods of a lazy Enumerator that stop early, in a program that
# redefines a method of Array. The source raises when a call reads too far.
class Array
  def sum(*)
    :sum
  end
end

def source
  Enumerator.new do |y|
    100.times { |i| y << i }
    raise "read too far"
  end.lazy
end

def nils
  Enumerator.new do |y|
    100.times { |i| y << (i.odd? ? i : nil) }
    raise "read too far"
  end.lazy
end

p source.any?(3), source.any?(Integer), source.any?, source.any? { |x| x > 2 }
p source.all?(String), source.all?(0..2), nils.all?, source.all? { |x| x < 2 }
p source.none?(3), source.none?, source.none? { |x| x > 2 }
p source.one?(Integer), source.one?, source.one? { |x| x > 2 }
p source.find(-> { :none }) { |x| x > 3 }, source.find(nil) { |x| x > 3 }, source.detect { |x| x > 3 }
p source.each_with_index.any?(Array), source.each_with_index.none?
p source.each_with_index.find(-> { :none }) { |x, i| x + i > 3 }
p source.each_with_index.any? { |x, i| x + i > 3 }

# a source that ends
few = (1..3).lazy
p few.find(-> { :none }) { |x| x > 3 }, few.find(nil) { |x| x > 3 }
p few.any?(String), few.all?(Integer), few.none?(String), few.one?(2), few.one?(5)
p [nil].lazy.any?, [nil].lazy.none?, [nil, 1].lazy.one?, [].lazy.all?, [].lazy.any?, [].lazy.one?

# a break and a raise of the block
p source.any? { |x| break x if x == 2 }
begin
  source.one?(->(x) { raise "pattern #{x}" })
rescue RuntimeError => e
  puts e.message
end

class Steps
  include Enumerable

  def each
    yield 1, 2
    yield
    yield 3
    raise "read too far"
  end
end
p Steps.new.any?([1, 2]), Steps.new.none?(nil), Steps.new.all?, Steps.new.one?

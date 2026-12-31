# The values of one step of an Enumerator are separate arguments of a block,
# a lambda and a method, and one Array is one argument of a lambda.
def two(a, b) = [:two, a, b]
def one(a) = [:one, a]
def open(a, b = :none) = [:open, a, b]

class Pairs
  include Enumerable
  def each = (yield 1, 2; yield 3, 4; self)
end

def show(name)
  p [name, yield]
rescue ArgumentError => e
  p [name, e.message]
end

two = ->(a, b) { [:two, a, b] }
open = ->(a, b = :none) { [:open, a, b] }
callables = { two: two, open: open, m_two: method(:two), m_one: method(:one), m_open: method(:open),
              block: proc { |a| [:block, a] }, rest: proc { |*a| [:rest, a] } }

callables.each do |name, f|
  puts "== #{name}"
  show(:index) { %w[a b].each_with_index.map(&f) }
  show(:offset) { %w[a b].each.with_index(1).map(&f) }
  show(:object) { %w[a].each_with_object(:memo).map(&f) }
  show(:range) { (1..2).each_with_index.flat_map(&f) }
  show(:generator) { Enumerator.new { |y| y.yield 1, 2; y << [3, 4] }.map(&f) }
  show(:to_enum) { Pairs.new.to_enum.map(&f) }
  show(:select) { %w[a b].each_with_index.select(&f) }
  show(:find) { %w[a b].each_with_index.find(&f) }
  show(:group_by) { %w[a].each_with_index.group_by(&f) }
  show(:count) { %w[a b].each_with_index.count(&f) }
  show(:array) { [[1, 2], [3, 4]].map(&f) }
  show(:slices) { [1, 2, 3, 4].each_slice(2).map(&f) }
  show(:hash_map) { { a: 1 }.map(&f) }
  show(:hash_each) { { a: 1 }.each(&f) }
  show(:hash_each_map) { { a: 1 }.each.map(&f) }
  show(:hash_find) { { a: 1 }.find(&f) }
  show(:hash_count) { { a: 1 }.count(&f) }
  show(:hash_index) { { a: 1 }.each_with_index.map(&f) }
  show(:struct) { Struct.new(:a).new(1).each_pair.map(&f) }
  show(:object_map) { Pairs.new.map(&f) }
  show(:inject) { [1, 2, 3].inject(&f) }
end

p %w[a b].each_with_index.map { |x| x }
p %w[a b].each_with_index.to_a

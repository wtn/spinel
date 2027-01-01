# A lambda given as a block does not take an Array element apart, unless the
# method yields two values.
def t
  p yield
rescue ArgumentError => e
  puts e.message
end
two = ->(x, y) { [x, y] }
opt = ->(x, y = 9) { [x, y] }
rest = ->(x, *r) { [x, r] }
pairs = [[1, 2], [3, 4]]

%i[map each select reject find any? count group_by sort_by min_by partition chunk slice_before flat_map uniq].each do |m|
  t { pairs.send(m, &two).to_a }
end
t { pairs.map(&opt) }
t { pairs.map(&rest) }
t { pairs.group_by(&opt) }
t { pairs.map(&-> { [_1, _2] }) }
t { pairs.each_slice(2, &two) }
t { [1, 2].then(&opt) }

def one = yield([1, 2])
def both = yield(1, 2)
t { one(&two) }
t { one(&opt) }
t { both(&two) }

# these yield two values
t { { a: 1 }.map(&two) }
t { { a: 1 }.map(&opt) }
t { { a: 1 }.find(&two) }
t { { a: 1 }.select(&two) }
t { { a: 1 }.to_h(&two) }
t { { a: 1 }.each_pair.map(&two) }
t { pairs.to_h(&two) }
t { [7, 8].each_with_index.map(&two) }
t { [7, 8].each_with_index.map(&->(x) { x }) }
t { [7, 8].each_with_index.select(&two) }
t { [7, 8].each_with_index.select(&->(x) { x }) }
t { [7, 8].each_with_index.to_h(&two) }
t { [7].each_with_object(:m).map(&two) }
t { [7, 8].each_with_index.each_slice(2, &two) }
t { pairs.each_with_index.map(&two) }

class Steps
  include Enumerable
  def each
    yield 1, 2
    yield 3, 4
  end
end
t { Steps.new.map(&two) }
t { Steps.new.select(&two) }
t { Steps.new.sort_by(&two) }

# each of the program: two arguments where it yields two values
class Rows
  include Enumerable
  def each
    yield [1, 2]
    yield 3, 4
  end
end
%i[select reject find partition sort_by min_by group_by drop_while each_entry].each do |m|
  t { Steps.new.send(m, &two).then { |v| v.is_a?(Steps) ? :steps : v } }
  t { Rows.new.send(m, &two) }
end
t { Rows.new.group_by(&opt) }
t { Steps.new.cycle(2, &two) }
t { Steps.new.select(&-> { true }) }
t { Steps.new.zip([5, 6], &->(x, y, z) { p [x, y, z] }) }
t { [7, 8].each_with_index.cycle(2, &->(x) { p x }) }
t { [[1, 2]].zip([3], &opt) }

# a Lazy that outlives the call with the lambda
t { Array.new(200) { [5, 6].each_with_index.lazy.select(&two) }.map { |v| v.first(2) }.uniq }

# to_set yields the pair of each_with_index whole; zip binds its tuple loosely, and on an Array by the count
def two(a, b) = p([a, b])
def attempt
  yield
rescue ArgumentError => e
  puts e.message
end
p [5, 6].each_with_index.to_set(&->(a) { a }), [5, 6].each_with_index.to_set(&:inspect)
attempt { [1, 2].zip([7, 8], &method(:two)) }
attempt { [[1, 2]].lazy.zip([7], &method(:two)) }
attempt { { a: 1 }.zip([7], &method(:two)) }
attempt { [1].zip([7], [9], &->(a, b, c) { p [a, b, c] }) }
attempt { [1].zip([7], [9], &->(a, b) { p [a, b] }) }
attempt { [1].lazy.zip([7], [9], &->(a, b) { p [a, b] }) }
attempt { [1].zip([7], &->(a, b = 2) { p [a, b] }) }
attempt { [1].each.zip([7], &->(a, b = 2) { p [a, b] }) }
attempt { [1].zip(&->(a, b) { p [a, b] }) }
attempt { [1].lazy.zip(&->(a, b) { p [a, b] }) }
attempt { (1..1).zip(&->(a, b = 2) { p [a, b] }) }

# the Enumerator of another method of a Hash, a with_index over one, and an each that yields two values
def show
  p yield
rescue ArgumentError => e
  puts e.message
end
two = ->(a, b) { [a, b] }
opt = ->(a, b = 9) { [a, b] }
%i[map select reject filter_map group_by partition min_by find delete_if each].each do |m|
  %i[map select find to_h group_by].each do |o|
    [two, opt].each do |l|
      print m, " ", o, " "
      show { { a: 1 }.send(m).send(o, &l) }
      show { { a: 1 }.send(m).with_index.send(o, &l) }
      show { { a: 1 }.send(m).with_index(1).send(o, &l) }
    end
  end
end
class TwoValues
  include Enumerable
  def each
    yield 1, 2
    yield 3, 4
  end
end
%i[map select group_by to_h].each do |o|
  [two, opt].each { |l| show { TwoValues.new.to_enum.send(o, &l) }; show { TwoValues.new.map.send(o, &l) } }
end

# sort_by! runs no block for fewer than two elements
runs = 0
p [[[1, 2], 3]].sort_by!(&->(a, b) { 1 }), [1].sort_by! { runs += 1 }, [].sort_by! { runs += 1 }, runs
begin
  [1].freeze.sort_by! { 1 }
rescue FrozenError => e
  puts e.message
end

# an Enumerator over an Enumerator of pairs, and the each_pair of a Struct
one = ->(x) { x }
all = ->(*a) { a }
%i[find select group_by partition min_by map].each do |m|
  %i[map select find to_h].each do |o|
    next if m == :find && o == :to_h
    [two, opt, one, all].each { |l| print m, " ", o, " "; show { (1..2).each_with_index.send(m).send(o, &l) } }
  end
end
Two = Struct.new(:a, :b)
%i[map select find to_h].each { |o| [two, opt, one].each { |l| show { Two.new(1, 2).each_pair.send(o, &l) } } }
[two, opt].each { |l| show { TwoValues.new.find.map(&l) }; show { TwoValues.new.find.find(&l) } }

# A Method as the block, a Chain and a Lazy
class Steps
  include Enumerable
  def each
    return to_enum(:each) unless block_given?
    yield 1, 2
    yield 3, 4
    self
  end
end
def pair_of(a, b) = [a, b]
def outcome(name)
  puts "#{name} #{yield.inspect}"
rescue ArgumentError => e
  puts "#{name} #{e.message}"
end
pair = ->(a, b) { [a, b] }
{ lambda: pair, method: method(:pair_of) }.each do |kind, blk|
  outcome("#{kind} hash find each") { { a: 1 }.find.each(&blk) }
  outcome("#{kind} index find each") { [[1, 2]].each_with_index.find.each(&blk) }
  outcome("#{kind} index find map") { [[1, 2]].each_with_index.find.map(&blk) }
  outcome("#{kind} steps find map") { Steps.new.find.map(&blk) } if kind == :lambda
  chain = Steps.new.each + []
  outcome("#{kind} chain map") { chain.map.map(&blk) }
  outcome("#{kind} chain any?") { chain.map.any?(&blk) }
  outcome("#{kind} chain select") { chain.select.map(&blk) }
  outcome("#{kind} lazy find") { Steps.new.lazy.find(&blk) }
  outcome("#{kind} lazy find_index") { Steps.new.lazy.find_index(&blk) }
  outcome("#{kind} lazy any?") { Steps.new.lazy.any?(&blk) }
  outcome("#{kind} lazy array find") { [[1, 2]].lazy.select { true }.find(&blk) }
  outcome("#{kind} lazy entry index") { Steps.new.lazy.each_entry.each_with_index.any?(&blk) }
end
p (1..).lazy.find { |x| x > 3 }, (1..).lazy.find_index(5), (1..).lazy.any? { |x| x > 9 }, (1..).lazy.none?(3)

# an Enumerator of an object with a size, and a find over single values
class Sized < Steps
  def size = nil
end
p Sized.new.map.minmax_by { |x| x.to_s }, Sized.new.map.minmax_by { |_, b| -b }, [].each.minmax_by { 1 }
p Sized.new.map.minmax_by { |x| break x }
class Singles
  include Enumerable
  def each = block_given? ? (yield 0; yield 1; self) : to_enum(:each)
end
outcome("single find find") { Singles.new.find.find(&pair) }
outcome("single to_h") { [1, 2].to_h(&pair) }

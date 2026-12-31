# The values of one step of the source stay together in a lazy Enumerator: map
# and its kin take them as separate arguments, select and its kin as one Array.
def show(name)
  p [name, yield]
rescue ArgumentError => e
  p [name, e.message]
end

two = ->(a, b) { [a, b] }
steps = -> { %w[a b].each_with_index.lazy }

%i[map flat_map filter_map take_while drop_while select reject uniq].each do |m|
  show(m) { steps.call.send(m) { |x| x }.to_a }
  show(m) { steps.call.send(m) { |x, i| i }.to_a }
  show(m) { steps.call.send(m) { |*x| x }.to_a }
  show(m) { steps.call.send(m, &two).to_a }
end
%i[any? all? none? one? count find find_index partition group_by min_by sort_by each_entry].each do |m|
  show(m) { steps.call.send(m) { |x, i| i == 1 }.then { |r| r.is_a?(Enumerator::Lazy) ? r.to_a : r } } unless %i[min_by sort_by].include?(m)
  show(m) { steps.call.send(m, &->(x, i) { i }).then { |r| r.is_a?(Enumerator::Lazy) ? r.to_a : r } }
end
show(:grep) { %w[a b].each_with_index.grep(Array, &two) }
show(:grep_v) { %w[a b].each_with_index.grep_v(String, &two) }
show(:select_map) { steps.call.select { true }.map { |x| x }.to_a }
show(:map_map) { steps.call.map { |x, i| [x, i] }.map { |x| x }.to_a }
show(:with_index) { %w[a b].lazy.with_index.map { |x| x }.to_a }
show(:with_index_block) { steps.call.with_index { |x, i| x }.map { |x| x }.to_a }
show(:zip) { [1, 2].lazy.zip([3, 4]).map { |x| x }.to_a }
show(:zip_steps) { steps.call.zip([3, 4]).map { |x| x }.to_a }
show(:new) { Enumerator::Lazy.new([1, 2]) { |y, v| y.yield v, v * 2 }.map { |x| x }.to_a }
show(:arrays) { [[1, 2], [3, 4]].lazy.map(&two).to_a }

# a frame that a Proc keeps holds the block of its call
def kept(steps) = steps.lazy.partition(&->(x, i) { i == 0 })
50.times do
  kept(%w[a b].each_with_index)
  GC.start if _1 % 10 == 0
  "x" * 100
end
p kept(%w[a b].each_with_index)
p %w[a b].each_with_index.lazy.inject(&->(x, y) { x + y })

# the Array that take and first answer, and a step with no value
class Steps
  include Enumerable
  def each
    yield
    yield 1, 2
    yield [3, 4]
  end
end
one = ->(*x) { x.size == 1 }
[%w[a b].each_with_index.lazy.eager, Steps.new.lazy.eager, Enumerator.new { |y| y.yield; y.yield 1, 2 }].each do |e|
  p e.take(2).map { |*x| x }, e.first(2).each_with_object([]) { |x, a| a << x }
  p e.take(2).any?(&one), e.first(2).find(&one), e.take(2).count(&one)
  p e.map { |*x| x }, e.select(&one), e.to_a, e.next_values
end
p Steps.new.lazy.find_all { |*x| x == [nil] }.first(2)

module Enumerable
  alias collect2 map
  alias_method :sel2, :select
  alias sum2 sum
  alias slices each_slice
  alias fold inject
  alias cons each_cons
  alias ewi each_with_index
  alias ewo each_with_object
end

class Bag
  include Enumerable
  def initialize(*a) = @a = a
  def each(&b) = @a.each(&b)
end

b = Bag.new(1, 2, 3, 4)
p b.collect2 { |x| x * 2 }
p b.sel2 { |x| x > 2 }
p b.sum2
p [1, 2].collect2 { |x| x + 1 }
p (1..4).sel2(&:odd?)
p({a: 1, b: 2}.collect2 { |k, v| [k, v] })
def go(e) = e.sel2 { |v| v.is_a?(Integer) }
p go([1, :a, 2])
p go(Bag.new(:z, 3))
p b.slices(3).to_a
p (1..4).slices(3).to_a
p [1, 2, 3].slices(2).to_a
b.slices(2) { |x| p x }
p b.slices(2) { }.class, b.cons(2) { }.class, b.ewi { }.class, b.ewo([]) { }.class
p [1, 2].slices(1) { }.class, (1..3).slices(2) { }.class, [1, 2].cons(1) { }
p b.fold(:+)
p (1..4).fold(:*)
p [1, 2, 3].fold(10) { |a, x| a + x }

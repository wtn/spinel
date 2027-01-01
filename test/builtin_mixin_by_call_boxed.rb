# Enumerator.prepend(M) and Random.include(M) as calls: a boxed value and a Method find the module's methods.
module Plus
  def +(other) = [:plus, size, other]
  def size = [:size, super]
  def next = :next
end
module Named
  def label(a = 1, *rest, k: 2, &b) = [:label, self.class, a, rest, k, b&.call]
end
module Dice
  def rand(*a) = [:rand, a]
  def seed = super + 1
end
module Peeked
  def peek = :peek
end
Enumerator.prepend(Plus)
Enumerator.include(Named)
Enumerator.send(:prepend, Peeked)
Random.prepend(Dice)
Random.send(:include, Named)

e = [1, 2].each
list = [e, "s", Random.new(4)]
p e + [3], list[0] + [3]
p e.size, list[0].size, list[1].size
p e.next, list[0].next, list[0].peek
p e.label, list[0].label(5, 6, k: 7) { 8 }, list[2].label
p e.method(:+).call([4]), e.method(:size).call, list[0].method(:label).unbind.class
p list[0].public_send(:size), list[0].send(:+, [5]), list[0].respond_to?(:label)
p list[2].rand, list[2].rand(3), list[2].seed
p [e, e].map(&:size), list.map { |v| v.respond_to?(:label) }
p Enumerator.ancestors.first(3), Random.include?(Named)
@held = list[0]
p @held.size, @held&.next
begin
  list[1].label
rescue NoMethodError => err
  puts err.message
end

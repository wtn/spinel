# The program's own methods of Enumerator, called on an Enumerator written in the call.
class Shelf
  def select = self
  def count = 5
end
def early = [1, 2].each.count { |v| v }
p early

class Enumerator
  def with_object(memo) = [:own, memo]
  def count(*) = :counted
  def flat_map = :flat
  def +(other) = [:plus, other.class]
end
module Nested
  class Enumerator
    def sum = :nested
  end
end
p [1, 2].each.with_object(7) { |v, memo| memo }
p (1..3).each.count { |v| v }, "ab".each_char.count, { a: 1 }.each.count(1)
p (1..2).each.flat_map { |v| [v] }, [1, 2].map.flat_map { |v| [v] }
p [1, 2].each.sum, Shelf.new.select.count
e = [1, 2].each
p e.with_object(1) { |v, memo| v }, e.count

p [[1].each, [2].each].inject(:+)
p [(1..2).each, [3].each].reduce(:+)
p [1, 2, 3].inject(:+), ["a", "b"].inject(:+), [[1], [2]].reduce(:+)

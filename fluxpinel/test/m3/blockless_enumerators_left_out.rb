# A receiver which an Array stands in for, a receiver with an each or a size
# of the program, and a beginless Range raise. CRuby answers an Enumerator,
# so the expected output is kept. E (an Enumerable object with its own each),
# a Set, a lazy Enumerator and an Array's Enumerator answer one.
require "set"

def t
  yield
  puts "no error"
rescue NoMethodError
  puts "NoMethodError"
end

class A < Array; def each = (yield 9; self); end
class B < Array; def size = 99; end
class E
  include Enumerable
  def each = (yield 1)
end
S = Struct.new(:a, :b)
[A[1, 2], B[1, 2], E.new, S.new(1, 2), Set[1, 2], [1, 2].lazy, [1, 2].each, (..5)].each do |r|
  t { r.partition }
  t { r.group_by }
end
# an Array has no transform_keys, and with_object of such an Enumerator calls it only for a block
t { [1].enum_for(:transform_keys).with_object([]) }
# a chain does not pass by an each of the program
t { A[1, 2].enum_for(:partition).with_object(:m).to_a }
# nor does another Enumerator, whose elements would not be those of that each
t { A[1, 2].each_with_index.with_object(:m) }
t { A[1, 2].each_slice(2).with_object(:m) }
t { A[1, 2].each_with_index.with_index(1).with_object(:m) }
p A[1, 2].map.with_object([]).each { |x, memo| memo << x }
# take_while, drop_while and cycle of a String Range walk it once, from end to end
t { ("a".."c").take_while.with_object([]) }
t { ("a".."c").cycle.with_object([]) }
p ("a".."c").each_slice(2).with_object([]).each { |x, memo| memo << x }
# find_index, take_while, drop_while and min_by over another Enumerator do not read what the block answers,
# nor does a String Range's find; over an Array or an Integer Range they do
%i[find_index take_while drop_while min_by max_by minmax_by].each do |m|
  t { [1, 4].each.public_send(m).with_object([]) }
  t { ("a".."c").public_send(m).with_object([]) }
end
t { ("a".."c").find.with_object([]) }
t { (1..3).bsearch.with_object([]) }
p [1, 4, 7].find_index.with_object([]).each { |x, memo| memo << x; x == 4 }
p (1..3).take_while.with_object([]).each { |x, memo| memo << x; x < 2 }
p [1, 4].each.find.with_object([]).each { |x, memo| memo << x; true }
p [1, 4].each.select.with_object([]).each { |x, memo| memo << x; true }

# The pairs of Hash[] and the elements that assoc looks at convert by to_ary
class Pair; def initialize(*a) = @a = a; def to_ary = @a; end
class Bad; def to_ary = 5; end
class Nope; def to_ary = nil; end
[[Pair.new(1, 2), [3, 4]], [Pair.new(1)], [Pair.new(1, 2, 3)], [Pair.new], [Bad.new], [Nope.new], [1], [nil], ["a"], [[1]], [[]], [[1, 2], :b], []].each do |a|
  p Hash[a]
rescue ArgumentError, TypeError => e
  puts "#{e.class}: #{e.message}"
end
list = [[0, 1], Pair.new(1, 2), 5, Pair.new, Pair.new(7), Nope.new]
p list.assoc(1), list.assoc(0), list.assoc(7), list.assoc(9), list.rassoc(2), list.rassoc(1), list.rassoc(7)
begin
  [Bad.new].assoc(1)
rescue TypeError => e
  puts e.message
end

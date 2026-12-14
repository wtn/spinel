# The size of an Enumerator that pairs or regroups another one: with_index, each_with_index, with_object,
# each_with_object, each_slice and each_cons, over a to_enum with a size block, an endless Range and a lazy one
a = [1, 2, 3]
n = 3
e = a.to_enum { n }
p e.with_index.size, e.with_index(1).size, e.each_with_index.size
p e.with_object([]).size, e.each_with_object([]).size
p e.each_slice(2).size, e.each_cons(2).size, e.each_cons(5).size
p e.with_index.each_slice(2).size, e.each_slice(2).with_index.size
n = 6
p e.with_index.size, e.each_slice(4).size
p a.to_enum.with_index.size, a.to_enum.each_slice(2).size
p a.each.with_object(1).size, a.each_slice(2).with_object(1).size
p Enumerator.new(3) { |y| y << 1 }.each_slice(2).size
p Enumerator.new(3) { |y| y << 1 }.with_index.size
p Enumerator.new { |y| y << 1 }.each_slice(2).size
p (1..Float::INFINITY).each_slice(3).size, (1..).each_slice(3).size, (1..).each_cons(3).size
p (1..10).each_slice(3).size, (1..10).each_cons(3).size
p a.lazy.each_slice(2).size, a.lazy.each_cons(2).size, a.lazy.each_cons(9).size, a.lazy.each_slice(3).size
p a.lazy.select { _1 }.each_slice(2).size, a.lazy.map { _1 }.each_slice(2).size
p (1..).lazy.each_slice(2).size, (1..Float::INFINITY).lazy.each_cons(2).size
p a.lazy.each_slice(2).map { _1 }.size
r = []
a.to_enum { 3 }.with_object(r).each { |x, m| m << x * 2 }
p r
p a.to_enum { 3 }.with_index(1).to_a
big = 2**62 - 1 + 2**62
p (1..big).each_slice(3).size
p (0..(big - 1)).each_cons(2).size
p (1..big).each_slice(1).size
p (1..big - 1).each_slice(3).size
p (1...big).each_slice(2).size
p (1..Float::INFINITY).each_cons(2).size

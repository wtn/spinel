# A method_missing that forwards to an Array with `__send__(n, *args, &b)`:
# insert takes its index and any count of values (a block it ignores), and
# fill takes one to three values without a block and up to two with one, so
# a nil `&b` picks the blockless form and a block the other.
class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
end

p W.new([1]).insert(0, 9)
p W.new([1]).insert(1, 7, 8)
p W.new([1]).insert(-1)
p W.new([1]).unshift(5, 6), W.new([1]).push(2, 3), W.new([1]).push
p W.new([1]).concat([2], [3]), W.new([1, 2, 3]).values_at(0, 2)
p W.new([1, 2, 3]).fill(0), W.new([1, 2, 3]).fill(9, 1), W.new([1, 2, 3]).fill(8, 1, 1)
p W.new([1, 2, 3]).fill { |i| i * 10 }, W.new([1, 2, 3]).fill(1) { |i| -i }, W.new([1, 2, 3]).fill(0, 2) { 4 }
p W.new(+"abc").insert(1, "Z")

ws = [W.new([1, 2]), W.new(+"xy")]
p ws[0].insert(1, 5, 6), ws[1].insert(0, "-")
begin
  W.new([1]).fill
rescue ArgumentError => e
  p e.message
end
begin
  W.new([1]).fill(1, 2, 3) { }
rescue ArgumentError => e
  p e.message
end

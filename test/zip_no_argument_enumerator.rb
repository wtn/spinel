# A zip with no list gives its block each value itself where the receiver is
# no Array: a Range's blockless each, and a block handed on with &.
p (1..2).each.zip { |x| p x }
(3..4).map.zip { |x| p x }
(5..6).each_with_index.zip { |x, i| p [x, i] }

show = proc { |x| p x }
p (1..2).zip(&show)
(1..2).each.zip(&show)
{ a: 1 }.zip(&show)
[7, 8].zip(&show)
(1..2).zip(&->(x) { p x })

def hand(&b) = (1..2).zip(&b)
p hand
hand { |x| p x }

none = nil
p (1..2).zip(&none)
p (1..2).each.zip(&none)
p({ a: 1 }.zip(&none))
p (1..2).zip

p((1..9).zip(&->(x) { break x * 10 if x > 1 }))

# the block takes several values that one step yields as one Array
p (1..2).each_with_object([]).zip { |x| p x }
p (1..2).each_with_index.zip { |x| p x }
several = Enumerator.new { |y| y << 1; y.yield(2, 3) }
several.each.zip { |x| p x }
begin
  (1..2).zip(&5)
rescue TypeError => e
  p e.message
end

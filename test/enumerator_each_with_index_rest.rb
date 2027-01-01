# each_with_index on an Enumerator gives a block's rest parameter what the
# element and the index leave it

e = [1, 2].each
e.each_with_index { |*x| p x }
e.each_with_index { |a, *x| p [a, x] }
e.each_with_index { |a, i, *x| p [a, i, x] }
e.each_with_index { |*x, **k| p x, k }
[3].each.each_with_index { |*x| p x }
e&.each_with_index { |*x| p x }

# each step has its own Array
all = []
r = e.each_with_index { |*x| all << x }
p all, r
e.each_with_index { |*x| x << 3; p x }
e.each_with_index { |*x| x = x.reverse; p x }
p(e.each_with_index { |*x| break x })

# a third parameter is nil on each step
e.each_with_index { |a, i, j| p [a, i, j]; j = 5 }

[[1, 2], [3, 4]].each.each_with_index { |(a, b), *x| p [a, b, x] }
{ a: 1 }.each.each_with_index { |*x| p x }
(1..2).each.each_with_index { |*x| p x }
"ab".each_char.each_with_index { |*x| p x }
[1.5].each.each_with_index { |a, *x| p a + x[0] }

g = Enumerator.new { |y| y.yield 1, 2; y << 3; y.yield }
g.each_with_index { |*x| p x }
g.each_with_index { |a, *x| p [a, x] }

e.each_with_index { |*x| e.each_with_index { |b, *y| p [x, b, y] } }

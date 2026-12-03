# a forwarded splat into an iterator on a value of several classes: a
# builtin's iterator takes no argument, a program's method takes its own
Pair = Struct.new(:l, :r)
class Sel
  def select(n, &b) = (1..n).select(&b)
  def each_with_index(step = 1, &b) = [0, step].each_with_index(&b)
end
def sel(o, *a, &b) = (o.select(*a, &b) rescue [$!.class, $!.message])
def ewi(o, *a) = (r = []; o.each_with_index(*a) { |x, i| r << [x, i] }; r)
def ewi_r(o, *a) = (ewi(o, *a) rescue [$!.class, $!.message])

xs = [Sel.new, [3, 1, 2], { a: 1 }, 1..3, Pair.new(1, 5), [7, 8].each]
p sel(xs[0], 5, &:even?), sel(xs[1], &:odd?), sel(xs[0], 3) { |x| x > 1 }
p ewi(xs[0]), ewi(xs[0], 4), ewi(xs[1]), ewi(xs[3])
xs.drop(1).each { |o| p [o.class, sel(o, 2) { }, ewi_r(o, 3), ewi_r(o, 1, 2)] }
p sel(xs[2]) { |k, v| v > 0 }, sel(xs[3]) { |v| v > 1 }

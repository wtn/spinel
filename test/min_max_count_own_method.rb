# min(n) and max(n) with a comparator in a program whose own classes answer
# max and min: a class's methods, or its method_missing, run for its
# objects, and Array, Hash and Range receivers return the n extremes.

class Top
  def max(n, &b) = [:own_max, n, b.call(1, 2)]
  def min(n, &b) = [:own_min, n, b.call(2, 1)]
end

class Hook
  def method_missing(n, *a, &b) = [n, a, b.call(1, 2)]
  def respond_to_missing?(n, p = false) = true
end

down = proc { |a, b| b <=> a }
cbs = [down, nil]
def pick = proc { |a, b| a <=> b }

t = Top.new
p t.max(2, &cbs[0]), t.min(3, &cbs[0])
p t.max(2, &down), t.min(3) { |a, b| a <=> b }
p Top.new.max(2, &pick)
p Hook.new.max(2, &cbs[0]), Hook.new.min(1, &down)

xs = [3, 1, 2]
p xs.max(2, &cbs[0]), xs.min(2, &cbs[0]), xs.max(2, &cbs[1])
p xs.max(2, &down), xs.min(2) { |a, b| b <=> a }
p %w[b c a].max(2, &pick)
p (1..5).min(2, &cbs[0])
by_value = [proc { |x, y| x[1] <=> y[1] }]
p({ a: 1, b: 3, c: 2 }.max(2, &by_value[0]))

# the count runs before the comparator
def grow(xs) = (xs << 0; 2)
zs = [3, 1, 2]
p zs.min(grow(zs), &cbs[0])

# a Hash, a Range and a value an Array or an object of the program, beside
# the program's own max and min
p({ a: 3, b: 1 }.max(1) { |x, y| x[1] <=> y[1] }, (1..5).max(2) { |a, b| a <=> b })
box = [t, [4, 5, 6]]
p box[1].max(2) { |a, b| a <=> b }, box[0].max(2, &down), box[1].min(2) { |a, b| b <=> a }

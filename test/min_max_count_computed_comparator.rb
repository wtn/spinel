# min(n) and max(n) with a comparator block argument other than a local, a
# constant or a Symbol: an element of an Array, a method's value, an
# instance variable. The comparator may be nil, which passes no block.

down = proc { |a, b| b <=> a }
cbs = [down, nil]
xs = [3, 1, 2]
def pick(i) = [proc { |a, b| b <=> a }, nil][i]

p xs.max(2, &cbs[0]), xs.min(2, &cbs[0])
p xs.max(2, &cbs[1]), xs.min(2, &cbs[1])
p xs.min(2, &pick(0)), xs.max(2, &pick(1))
p %w[b c a].max(2, &cbs[0]), %w[b c a].min(2, &pick(1))
p (1..5).min(2, &cbs[0])
by_value = [proc { |x, y| x[1] <=> y[1] }]
p({ a: 1, b: 3, c: 2 }.max(2, &by_value[0]))

class Sorter
  def initialize(c) = @c = c
  def top(xs) = xs.max(2, &@c)
  def run(xs) = (ys = xs.dup; ys.sort!(&@c); [ys, xs.max(2, &@c)])
end
p Sorter.new(nil).top(xs), Sorter.new(down).top(xs)
p Sorter.new(nil).run(xs), Sorter.new(down).run(xs)

# the receiver, the count and the comparator run in that order
$log = []
def recv = ($log << :recv; [3, 1, 2])
def cnt = ($log << :cnt; 2)
def cmp = ($log << :cmp; proc { |a, b| b <=> a })
def ncmp = ($log << :ncmp; nil)
p recv.min(cnt, &cmp), $log
$log.clear
p recv.max(cnt, &ncmp), $log

# the count runs before the comparator, whichever form the comparator has
def grow(xs) = (xs << 0; 2)
asc = proc { |a, b| a <=> b }
ys = [3, 1, 2]
p ys.min(grow(ys)) { |a, b| a <=> b }
ys = [3, 1, 2]
p ys.min(grow(ys), &asc)
ys = [3, 1, 2]
p ys.max(grow(ys), &[asc][0])
class Asc
  def initialize = @cmp = proc { |a, b| a <=> b }
  def run(xs) = xs.min(grow(xs), &@cmp)
end
p Asc.new.run([3, 1, 2])
n = 2
p [3, 1, 2].max(n) { |a, b| n = 3; a <=> b }

# a splatted count, and a count after `&.` that runs only for a receiver
counts = [2]
p [3, 1, 2].min(*counts, &asc), [3, 1, 2].max(*counts) { |a, b| a <=> b }
$ran = []
def two = ($ran << :two; 2)
none = nil
p none&.min(two, &asc), none&.max(two) { |a, b| a <=> b }, $ran
p [3, 1, 2]&.min(two, &asc), $ran
grows = [2]
shrink = proc { |a, b| grows[0] = 1; a <=> b }
p [3, 1, 2].min(*grows, &[shrink][0]), grows

# the splat's elements are the count as the arguments are evaluated, and a
# nil count is no count
counts = [1]
def counts_for(c) = c
def pick_set(c) = (c[0] = 3; proc { |a, b| a <=> b })
p [5, 4, 3, 2, 1].max(*counts_for(counts), &pick_set(counts))
p [3, 1, 2].max(nil, &cbs[0]), [3, 1, 2].min(nil, &cbs[0])
raising = [proc { |a, b| raise "called" }]
p [3, 1, 2].min(0, &raising[0]), [3, 1, 2].max(0, &raising[0])
def pick_logged = ($stdout.puts("pick"); proc { |a, b| raise "called" })
p [3, 1, 2].max(0, &pick_logged)
c3 = [1]
p [5, 4, 3].max(*c3, &(c3[0] = 3; proc { |a, b| a <=> b }))

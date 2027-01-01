# A `[]` on a boxed Proc in a global or an instance variable runs it: its
# parameters take what each call passes.
$h = proc { |x| x }
$h = 1 if ARGV.size > 5
p $h["s"], $h[[1]], $h[{ q: 1 }], $h[1.5], $h[:y]
p $h&.[]("s")
p $h.send(:[], "s")
def go = $h["t"]
p go
held = $h
p held["u"]

class K
  def initialize = @h = proc { |x| x }
  def go(v) = @h[v]
  def set = @h = 1
end
k = K.new
k.set if ARGV.size > 5
p k.go("s"), k.go([2])

$two = proc { |x, y| [x, y] }
$two = 1 if ARGV.size > 5
p $two["s", { q: 1 }]

# a Proc alone in its global keeps its calls
$one = proc { |x| x + 1 }
p $one[1]

# the other value comes by a multiple assignment, ||= or &&=
$m = proc { |x| x }
$m, $i = 1, 2 if ARGV.size > 5
p $m["s"]
$o = proc { |x| x }
$o ||= 1
p $o["s"]
$a = proc { |x| x }
$a &&= 1 if ARGV.size > 5
p $a["s"]
class L
  def initialize = @h = proc { |x| x }
  def go(v) = @h[v]
  def set = ((@h, @i = 1, 2); @h ||= 3; @h &&= 4)
end
l = L.new
l.set if ARGV.size > 5
p l.go("s")

# a copy of a copy
$c = proc { |x| x }
$c = 1 if ARGV.size > 5
a = $c
b = a
d = b
p d["s"]

# `[]||=` and `[]&&=` call the Proc for the read
$w = proc { |x| x }
$w = {} if ARGV.size > 5
p($w["s"] ||= 1)

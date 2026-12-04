# A `&expr` on a builtin's method that takes no block: Array#size and length run
# the expression and return the count, and an expression that is nil alone passes
# no block, so the call is the blockless one.
$log = []
def mark(t, x) = ($log << t; x)
def none(t) = ($log << t; nil)
def show(v)
  p [v, $log]
  $log = []
end
n = nil
show "a-b".split("-", &n)
x = "a-b".split("-", &n)
show x
show "a-b".split("-", &none(:blk))
show "ab".bytes(&n)
show "ab".chars(&none(:blk))
show [3, 1].sort(&n)
show [3, 1].map(&n).to_a
show [3, 1].size(&none(:blk))
show({ a: 1 }.keys(&n))
show (1..3).to_a(&n)
show mark(:recv, "a b").split(mark(:a, " "), &none(:blk))
def nb = nil
show "a-b".split("-", &nb)
show [1, 2].each_slice(1, &n).to_a
q = nil
q = proc { |s| $log << s } if ARGV.empty?
show "a-b".split("-", &q)
class U; def go(a) = a + 1; end
show U.new.go(1, &n)
def cb(t, x) = ($log << t; x)
def arr(t, x) = ($log << t; x)
pr = proc { 1 }
show [3, 1].size(&cb(:blk, pr))
show [3, 1].length(&cb(:blk, pr))
show arr(:recv, ["a", "b", "c"]).size(&cb(:blk, pr))
show [[1], [2]].length(&cb(:blk, nil))
x = [3, 1].size(&cb(:blk, pr)) + [1].length(&cb(:blk2, pr))
show x
show [1.5].size(&cb(:blk, pr))

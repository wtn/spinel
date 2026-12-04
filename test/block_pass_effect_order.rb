# A `&expr` with an effect runs after the receiver and the arguments, once,
# when the method called takes no block: a program's method whose receiver
# or arguments have effects of their own, and a builtin's.
$log = []
def mark(t, x) = ($log << t; x)
class M
  def plain(a, b = 0) = a + b
  def none = 7
  def method_missing(n, *a) = [n, a]
end
def top(a, b = 0) = a + b
def mk = mark(:recv, M.new)
def show(v)
  p [v, $log]
  $log = []
end
m = M.new
pr = proc { |*a| 1 }
show top(mark(:a, 1), &mark(:blk, pr))
show top(mark(:a, 1), mark(:b, 2), &mark(:blk, pr))
show m.plain(mark(:a, 1), &mark(:blk, pr))
show mk.plain(1, &mark(:blk, pr))
show mk.plain(mark(:a, 1), mark(:b, 2), &mark(:blk, pr))
show mk.none(&mark(:blk, pr))
show mk.zz(mark(:a, 1), &mark(:blk, pr))
show m.plain(mark(:a, 1) + mark(:a2, 2), [mark(:b, 3)].size, &mark(:blk, pr))
x = top(mark(:a, 1), &mark(:blk, pr)) + top(mark(:c, 2), &mark(:blk2, pr))
show x
show [top(mark(:a, 1), &mark(:blk, pr)), mark(:after, 9)]
show(mark(:before, 1) + top(mark(:a, 1), &mark(:blk, pr)))
if top(mark(:a, 1), &mark(:blk, pr)) > 0
  show :cond
end
f = [false, true][ARGV.size]
t = [true, false][ARGV.size]
show(f && top(mark(:a, 1), &mark(:blk, pr)))
show(t && top(mark(:a, 1), &mark(:blk, pr)))
show(t || top(mark(:a, 1), &mark(:blk, pr)))
show(f ? top(mark(:a, 1), &mark(:blk, pr)) : top(mark(:c, 5), &mark(:blk2, pr)))
show("s#{top(mark(:a, 1), &mark(:blk, pr))}e")
i = 0
while i < 2 && top(mark(:a, 1), &mark(:blk, pr)) > 0
  i += 1
end
show i
show [1, 2].map { |v| top(mark(:a, v), &mark(:blk, pr)) }
y = top(mark(:a, 1), &mark(:blk, pr)) if f
show y
show(case top(mark(:a, 1), &mark(:blk, pr)) when 1 then :one else :other end)
z = nil
z ||= top(mark(:a, 1), &mark(:blk, pr))
z ||= top(mark(:b, 1), &mark(:blk, pr))
show z
def meth(pr) = top(mark(:a, 1), &mark(:blk, pr))
show meth(pr)
show [f ? 0 : top(mark(:a, 1), &mark(:blk, pr)), f && top(mark(:b, 1), &mark(:blk2, pr))]
show 5.to_s(&mark(:blk, pr))
show "ab".upcase(&mark(:blk, pr))
show({ a: 1 }.keys(&mark(:blk, pr)))
show mark(:recv, 3).succ(&mark(:blk, pr))
show [3, 1].first(mark(:a, 1), &mark(:blk, pr))
show [1, 2].include?(mark(:a, 2), &mark(:blk, pr))
show [1, 2].map(&mark(:blk, pr))
show [1, 2].select(&mark(:blk, pr))
show 5.then(&mark(:blk, pr))
show [2, 1].sort_by(&mark(:blk, pr))

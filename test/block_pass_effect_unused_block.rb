# A `&expr` with an effect runs once, also when the method called takes no
# block: a plain method, a method_missing, and a send by name.
$n = 0
def mark(x) = ($n += 1; x)
class M
  def plain(a) = a
  def takes(a, &b) = b ? b.call(a) : a
  def yields(a) = yield(a)
  def method_missing(n, *a) = [n, a]
  def respond_to_missing?(*) = true
end
def top(a) = a
def show(v)
  p [v, $n]
  $n = 0
end
m = M.new
pr = proc { |x| x + 10 }
show top(1, &mark(pr))
show top(2, &mark(nil))
show m.plain(3, &mark(pr))
show M.new.plain(4, &mark(pr))
show m.takes(5, &mark(pr))
show m.yields(6, &mark(pr))
show m.zz(&mark(pr))
show m.method_missing(:zz, &mark(pr))
show m.__send__(:plain, 7, &mark(pr))
show m.__send__(:zz, &mark(pr))
def snd(o, n) = o.__send__(n, &mark(proc { 1 }))
def snd1(o, n) = o.__send__(n, 8, &mark(proc { |x| x * 2 }))
def pub1(o, n) = o.public_send(n, 9, &mark(proc { |x| x * 3 }))
show snd(m, :zz)
show snd1(m, :plain)
show snd1(m, :takes)
show snd1(m, :yields)
show snd1(m, :zz)
show pub1(m, :plain)
show pub1(m, :zz)
def go(o) = o.plain(1, &mark(proc { 1 }))
show go(m)

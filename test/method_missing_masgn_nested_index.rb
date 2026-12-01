# A multiple assignment's nested target `(q.b, q.c)` and index target `q[k]`
# call the receiver's method_missing when its class has no writer or `[]=`.
# A boxed receiver's index target stores as `x[k] = v` does: a Hash, an
# Array, a class's own `[]=` or its method_missing, with a key of any kind.
class Q
  def method_missing(n, *a) = (puts "Q #{n} #{a.inspect}"; :ignored)
  def respond_to_missing?(*) = true
end
class R
  def method_missing(n, *a) = (puts "R #{n} #{a.inspect}"; n == :[]= ? a.last : super)
  def respond_to_missing?(n, p = false) = true
end
class S
  def []=(k, v)
    puts "S []= #{k.inspect} #{v.inspect}"
  end
end

q = Q.new
# nested targets
q.a, (q.b, q.c) = 1, [2, 3]
q.a, (q.b, (q.c, q.d)) = 4, [5, [6, 7]]
v = [8, [9, 10]]
q.a, (q.b, q.c) = v
q.a, (q.b, q.c) = 11, 12
q.a, (q.b, *q.c) = 13, [14, 15, 16]
x, *y, (q.b, q.c) = 17, 18, [19, 20]
p [x, y]
(q.b, q.c), q.d = ["s", "t"], 21

# index targets on a receiver typed as Q
q.a, q[0] = 1, 2
q[:k], b = 3, 4
p b
w = [5, 6]
q[0], b = w
q.a, (q[0], q[1]) = 7, [8, 9]
q[:s], b = "str", 10

# a boxed receiver's index target
def pick(i) = [R.new, S.new, {z: 0}, [0, 0, 0]][i]
r = pick(0)
r[:k], b = 3, 4
p b
r[1], r["s"] = 5, 6
r[:a], (r[:b], c) = 7, [8, 9]
p c
b, r[:k] = 10
s = pick(1)
s[:j], b = 11, 12
h = pick(2)
h[:j], b = 13, 14
vals = [15, 16]
r[:q], b = vals
s[:q], b = vals
h[:q], b = vals
h[:s], b = "str", 17
p h
a = pick(3)
a[1], a[2] = 18, 19
p a
n = [nil, 1][0]
begin
  n[:a], b = 1, 2
rescue NoMethodError => e
  puts e.message
end

# receivers and keys are evaluated left to right, before the values
def rc(o, i) = (puts "recv #{i}"; o)
def k(t) = (puts "key #{t}"; t)
def val(t) = (puts "val #{t}"; t)
rc(q, 1)[k(:a)], rc(q, 2).z = val(1), val(2)
rc(r, 3)[k(:b)], rc(h, 4)[k(:c)] = val(3), val(4)
p h

# a method_missing that changes the source Array runs after its element is taken
$values = [1, 2]
class T
  def method_missing(n, *a) = ($values[1] = 99)
end
t = T.new
t[0], tail = $values
p tail
$values = [1, 2]
t.a, (t[0], tail) = 0, $values
p tail

# a receiver that can be a Q or a Hash
def same(o) = o
th = {z: 0}
same(q)[:a], b = 1, 2
same(th)[:c], b = 3, 4
p th

# a class that misses `[]=` beside a subclass with its own: each object's class decides
class Base
  def method_missing(n, *a) = (p [:base, n, a]; a.last)
  def set = (self[rc(0, 5)], b = 1, 2; b)
end
class Child < Base
  def []=(k, v)
    p [:child, k, v]
  end
end
p Base.new.set
p Child.new.set
# a boxed key from a call, two keys, and a nil key from a call
def ix(v) = v
ra = [[1, 2, 3], :x][0]
ia = [1, :a][0]
ra[ix(ia), 1], b = [9], 2
p ra
def nl = nil
r[nl], b = 3, 4
h[nl], b = 5, 6
p h
# a key that can be nil, from an Array element
na = [1]
r[na[1]], b = 7, 8
h[na[1]], b = 9, 10
h[ix(na[1])], b = 11, 12
p h

# a nested writer that a subclass defines and its superclass handles in method_missing
class Base2
  def method_missing(n, *a) = (p [:base2, n, a]; a.last)
end
class Child2 < Base2
  def foo=(v)
    p [:child2_foo, v]
  end
end
def mk(i) = i == 0 ? Base2.new : Child2.new
[mk(0), mk(1)].each do |o|
  (o.foo, spare), tail = [1, 2], 3
  p [spare, tail]
end

# a runtime Integer key on a boxed Array or Hash from a method's result
def boxed(a) = [a, :x][0]
pa = [1, :s]
key = [0, :k][0]
boxed(pa)[key], b = 1.5, 2
p pa
hk = {}
boxed(hk)[key], b = 3, 4
p hk
# a receiver variable an earlier target rebinds keeps the new binding
old = [1, :s]
replacement = [2]
rv = [old, :x][0]
rv, rv[0] = replacement, 9
p [rv, old, replacement]
old = [1, :s]
rv = [old, :x][0]
rv[0], b = (rv = replacement; 8), 1
p [rv, old]
class Holder
  def initialize = (@r = [[1, :s], :x][0])
  def go
    old = @r
    @r, @r[1] = [3], 9.5
    p [@r, old]
  end
end
Holder.new.go
# a user `[]=` that rebinds the receiver variable: the later target stores into the receiver read first
class Rebinds
  def initialize = (@r = [self, :unused][0])
  def index(n) = n
  def []=(key, value)
    p [key, value]
    @r = :changed if key == 0
  end
  def run
    @r[index(0)], @r[index(1)] = 10, 20
    p @r
  end
end
Rebinds.new.run
# a `[]=` in method_missing that rebinds the variable after an earlier target did
class WriterRebinds
  def initialize(h) = (@h = h)
  def method_missing(n, *a)
    p [:w, n, a]
    @h.r = :by_writer
  end
  def respond_to_missing?(*) = true
end
class HoldsWriter
  attr_accessor :r
  def go
    @r = [WriterRebinds.new(self), :x][0]
    @r, @r[0] = :earlier, 5
    p @r
  end
end
HoldsWriter.new.go

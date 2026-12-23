# a subclass's own Kernel method with no arguments: a call on self in the
# parent class runs it on an object of the subclass, and Kernel's elsewhere
class Page
  def a = itself
  def b = self.frozen?
  def c = dup
  def d = self.clone
  def e = self.hash
  def f = nil?
  def g = freeze
end
class Home < Page
  def itself = :i
  def frozen? = :f
  def dup = :d
  def clone = :c
  def hash = 7
  def nil? = :n
  def freeze = :z
end

x = Home.new
p x.a, x.b, x.c, x.d, x.e, x.f, x.g
y = Page.new
p y.a == y, y.b, y.c.class, y.d.class, y.e.class, y.f
p y.g.equal?(y), y.b
p Page.instance_methods(false).sort

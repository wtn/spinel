# `ruby2_keywords` on a method whose rest parameter only goes, as the last argument, into calls and super.
def show(*a, **k) = p([a, k])
def pos(*a) = p(a)
class A
  def f(*a, &b) = g(*a, &b)
  def g(*a, **k) = [a, k, block_given?]
  ruby2_keywords :f
  def h(*a) = show(*a)
  def i(*a) = pos(*a)
  ruby2_keywords(:h, :i) if respond_to?(:ruby2_keywords, true)
  class << self
    def j(*a) = show(*a)
    ruby2_keywords :j
  end
end
module M
  ruby2_keywords def m(*a) = show(*a)
  ruby2_keywords private def n(*a) = show(*a)
  def o(*a) = show(0, *a)
  ruby2_keywords :o
  def call_n(...) = n(...)
end
class B; include M; end
class P; def x(*a, **k) = [a, k]; end
class Q < P
  def x(*a) = super(*a)
  def y(*a) = [1].each { show(*a) }
  ruby2_keywords :x, :y
end
class R < P
  def x(*a) = super
  ruby2_keywords :x
end
def top(*a) = show(*a)
ruby2_keywords :top
p A.new.f(1, x: 2), A.new.f({x: 2}), A.new.f, A.new.f(1) { }, A.new.f(**{})
A.new.h(x: 1); A.new.h({x: 1}); A.new.i(1, x: 2); A.new.i
A.j(y: 3)
B.new.m(z: 1); B.new.call_n(w: 1); B.new.o(1, q: 2); B.new.o(q: 2)
p Q.new.x(1, a: 2), Q.new.x({a: 2})
Q.new.y(5, b: 6)
p R.new.x(1, a: 2), R.new.x
top(k: 1); top(1, "s" => 2)
class Mm
  def method_missing(n, *a, &b) = n == :zz ? show(n, *a) : super
  ruby2_keywords :method_missing
  def respond_to_missing?(n, i = false) = n == :zz || super
end
Mm.new.zz(1, k: 2); Mm.new.zz({k: 2}); Mm.new.zz
begin
  Mm.new.yy(1, k: 2)
rescue NoMethodError => e
  p e.name, e.args
end

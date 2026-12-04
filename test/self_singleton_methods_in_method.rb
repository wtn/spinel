# singleton_methods, methods(false) and public_methods(false) on self in a
# method of the class, and on a parameter, list the singleton methods an
# object of the class was given (`def obj.m`, `obj.extend(M)`); an object
# without them lists none.
module Mx
  def from_mx = 1
end
class P
  def sm = self.singleton_methods
  def mf = self.methods(false)
  def pf = self.public_methods(false).sort
  def ms = self.methods.include?(:one)
  def own = 0
end
a = P.new
b = P.new
c = P.new
def a.one = 1
c.extend(Mx)
p a.sm, b.sm, c.sm, a.mf, b.mf, a.pf, b.pf, a.ms, b.ms
def take(x) = x.singleton_methods
p take(a), take(b), take(c)

class E < BasicObject
  include ::Kernel
  def sm = self.singleton_methods
end
e = E.new
f = E.new
def e.two = 2
p e.sm, f.sm, e.singleton_methods

# public_methods(false) and singleton_methods on an object `extend` gave a
# module list the module's methods with the object's singleton methods, as
# CRuby's do; methods(false) and singleton_methods(false) list the
# singleton methods alone. (Sorted: CRuby's order within a module varies.)
module Ext
  def ext = 1
  protected def pext = 2
  private def prx = 3
end
module Two
  def two = 2
end
class K
  def own = 0
  def mine = self.public_methods(false).sort
end
x = K.new
x.extend(Ext)
p x.public_methods(false).sort, x.methods(false).sort, x.singleton_methods.sort, x.singleton_methods(false).sort
y = K.new
def y.sing = 1
y.extend(Ext)
p y.public_methods(false).sort, y.methods(false).sort, y.singleton_methods.sort, y.singleton_methods(false).sort
a = K.new
a.extend(Ext)
a.extend(Two)
p a.public_methods(false).sort, a.singleton_methods.sort, a.methods(false).sort
b = K.new
b.extend(Ext)
def b.later = 1
p b.public_methods(false).sort, b.singleton_methods.sort, b.methods(false).sort, b.mine
z = K.new
p z.public_methods(false).sort, z.methods(false).sort, z.mine
class E < BasicObject
  include ::Kernel
  def own = 0
end
e = E.new
e.extend(Two)
p e.public_methods(false).sort, e.singleton_methods.sort
[a, K.new].each { |o| p o.public_methods(false).include?(:two) }

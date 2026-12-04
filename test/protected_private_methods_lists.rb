# protected_methods and private_methods list an object's methods of that
# visibility, its class chain's and its modules', with Kernel's and
# BasicObject's private methods; with false, its singleton methods of the
# visibility and its class's own, as CRuby's do.
module M
  def mpub = 1
  protected def mprot = 2
  private def mpriv = 3
end
module X
  protected def xprot = 1
  private def xpriv = 2
end
class A
  def apub = 1
  protected def aprot = 2
  private def apriv = 3
end
class K < A
  include M
  def kpub = 1
  protected def kprot = 2
  private def kpriv = 3
  def own_lists = [self.protected_methods(false).sort, self.private_methods(false).sort]
end
k = K.new
p k.protected_methods.sort, k.protected_methods(false).sort, k.private_methods(false).sort
pm = k.private_methods
p pm.include?(:kpriv), pm.include?(:apriv), pm.include?(:mpriv), pm.include?(:puts), pm.include?(:require)
p pm.include?(:initialize), pm.include?(:method_missing), pm.include?(:kprot), pm.include?(:kpub)
class << k
  protected def sprot = 1
  private def spriv = 2
end
p k.protected_methods(false).sort, k.private_methods(false).sort, k.own_lists
x = K.new
x.extend(X)
p x.protected_methods(false).sort, x.private_methods(false).sort, x.protected_methods.include?(:xprot)
p K.new.own_lists
class E < BasicObject
  include ::Kernel
  protected def eprot = 1
  private def epriv = 2
end
e = E.new
p e.protected_methods, e.private_methods(false).sort, e.private_methods.include?(:puts), e.private_methods.include?(:epriv)
f = [k, x, "str"].size > 1
[K.new, E.new].each { |o| p [o.protected_methods.size > 0, o.private_methods(!f).sort] }

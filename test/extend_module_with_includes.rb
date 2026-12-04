# An object `extend` gave a module answers the methods of the modules that
# module includes, and of theirs, the module's own and the last include
# first where two define a name, as CRuby's does; it is_a? each, and they
# are listed among its singleton methods.
module Deep
  def deep = :deep
  def who = :deep
end
module Inner
  include Deep
  def inner = :inner
  def who = :inner
  def both = :inner_both
end
module Side
  def side = :side
  def both = :side_both
end
module Ext
  include Inner
  include Side
  def ext = :ext
  def who = :ext
end
class K
  def own = 0
end
x = K.new
x.extend(Ext)
p x.ext, x.inner, x.deep, x.side, x.who, x.both
p x.is_a?(Ext), x.is_a?(Inner), x.is_a?(Deep), x.is_a?(Side)
p x.respond_to?(:deep), x.singleton_methods.sort, x.public_methods(false).sort
y = K.new
p y.respond_to?(:inner), y.is_a?(Inner)
z = K.new
z.extend(Inner)
p z.deep, z.who, z.respond_to?(:ext)

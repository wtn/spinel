# super in a method of a module `extend` gave an object reaches the method
# of the module it includes, and on to the object's class, in CRuby's
# ancestry order: each module once, the last include and the first
# argument nearest the object, also across two extends.
module Deep
  def chain = :deep
  def tail = [:deep_tail, super]
end
module Inner
  include Deep
  def chain = [:inner, super]
  def tail = [:inner_tail, super]
end
module Side
  def chain = [:side, super]
end
module Ext
  include Inner
  include Side
  def chain = [:ext, super]
end
module Other
  include Deep
  def other = :other
end
module Up
  def kk = [:up, super]
end
class K
  def tail = :k_tail
  def kk = :k
end
x = K.new
x.extend(Ext)
p x.chain, x.tail, x.is_a?(Deep), x.methods(false)
y = K.new
y.extend(Other, Ext)
p y.chain, y.other, y.tail
z = K.new
z.extend(Ext)
z.extend(Other)
p z.chain, z.other, z.tail
w = K.new
w.extend(Inner)
w.extend(Up)
p w.chain, w.tail, w.kk

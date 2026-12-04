# An Object.new answers each method list as CRuby's does: none of its own
# with false, the value lists with true, and Object's own of a visibility
# (a reopening's) with Kernel's and BasicObject's private methods; a boxed
# builtin value lists its class's private methods and Object's protected
# ones beside a class of the program.
class Object
  def opub = 1
  protected def oprot = 2
  private def opriv = 3
end
class K
  def kpub = 1
  private def kpriv = 2
end
o = Object.new
p o.public_methods(false).sort, o.protected_methods, o.private_methods(false).sort
p o.private_methods.include?(:opriv), o.private_methods.include?(:puts), o.protected_methods(false)
xs = [Object.new, K.new, "s"]
xs.each { |x| p [x.methods(false), x.singleton_methods, x.protected_methods.include?(:oprot), x.private_methods.include?(:opriv)] }
s = Object.new
def s.single = 1
p s.singleton_methods, s.methods(false)
o2 = Object.new
p o2.methods(false), o2.public_methods.include?(:opub), o2.singleton_methods(false), o2.private_methods(false).sort
f = o2.methods.size > 0
p o2.methods(!f), o2.private_methods(!f).sort
vals = ["s", 1, 2.5, :sym, [1], { a: 1 }, (1..2), nil, true, Object.new]
vals.each do |v|
  p [v.class, v.private_methods(false).sort, v.private_methods.include?(:puts), v.private_methods.include?(:initialize),
     v.protected_methods, v.singleton_methods, v.methods(false)]
end

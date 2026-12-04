# A subclass that changes an inherited method's visibility without a def of
# its own (`public :a2`, `protected :a4`, `private :a5`) has the last word in
# its instances' method lists, as in CRuby, for the class, a class under it
# and a receiver that may be either; the class's own lists (the `false`
# forms) hold those entries too.
class A; def a2 = 2; private :a2; def a4 = 4; def a5 = 5; protected :a5; end
class B < A; public :a2; protected :a4; private :a5; end
class C < B; end
def show(o)
  p [o.public_methods.include?(:a2), o.protected_methods.include?(:a4), o.private_methods.include?(:a2),
     o.public_methods.include?(:a4), o.private_methods.include?(:a5), o.protected_methods.include?(:a5)]
end
show(B.new)
show(C.new)
show(A.new)
[A.new, B.new].each { |o| show(o) }
b = B.new
p b.public_methods(false).sort, b.methods(false).sort
p B.instance_methods(false).sort, B.public_instance_methods(false).sort, B.protected_instance_methods(false).sort, B.private_instance_methods(false).sort
p b.public_methods.include?(:a2)

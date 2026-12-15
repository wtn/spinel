# private, public, protected and module_function with no names, through send and from a method of the class body
class A; send(:private); def g = 1; end
p A.private_instance_methods(false)
class B; self.send(:private); def g = 1; end
p B.private_instance_methods(false)
class C; def self.go = private; go; def e = 1; end
p C.private_instance_methods(false)
class D; send(:private); def a = 1; send(:public); def b = 1; end
p D.private_instance_methods(false), D.public_instance_methods(false)
class E; send(:protected); def a = 1; end
p E.protected_instance_methods(false)
class F; send(:private); def a = 1; send(:protected); def b = 1; end
p F.private_instance_methods(false), F.protected_instance_methods(false)
module M; send(:module_function); def a = 1; end
p M.respond_to?(:a), M.private_instance_methods(false)
module N; self.send(:module_function); def a = 1; end
p N.respond_to?(:a)
class G
  begin; public_send(:private); rescue NoMethodError => e; puts e.message; end
  def a = 1
end
p G.private_instance_methods(false)
class H; __send__(:private); def a = 1; end
p H.private_instance_methods(false)
class J; def self.vis = public; def self.pro = protected; vis; def a = 1; pro; def b = 1; end
p J.public_instance_methods(false), J.protected_instance_methods(false)
class K; private; def self.back = public; back; def a = 1; end
p K.public_instance_methods(false)
class L2; __send__(:private); attr_accessor :x; define_method(:y) { 1 }; end
p L2.private_instance_methods(false).sort
class N2; end
class N2; def self.go = private; go; end
class N2; def after = 1; end
p N2.public_instance_methods(false)
class P2; end
module Q2; end
%i[private public protected module_function].each do |m|
  begin; P2.public_send(m); puts "#{m} ok"; rescue NoMethodError => e; puts e.message; end
  begin; P2.send(m); puts "#{m} send ok"; rescue NoMethodError => e; puts e.message; end
end
begin; P2.private; rescue NoMethodError => e; puts e.message; end
begin; Q2.public_send(:module_function); rescue NoMethodError => e; puts e.message; end

class B; def self.mk = private; mk; public; def b1; end; end
p B.public_method_defined?(:b1)
class B2; def self.mk = private; mk; protected; def b2; end; end
p B2.protected_method_defined?(:b2)
class B3; def self.mk = private; mk; send(:public); def b3; end; end
p B3.public_method_defined?(:b3)

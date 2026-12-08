# A method of a reopened Module, Class or Kernel, called on a class, a
# module and a singleton class with an explicit receiver

class Module
  def m_m = :module
  private def m_priv = :priv
end
class Class; def c_m = :class; end
module Kernel; def k_m = :kernel; end
def top = :top
class A; end
module M; end

p A.m_m, M.m_m, A.c_m, A.singleton_class.m_m, A.singleton_class.c_m, A.k_m
p Class.new.m_m, Module.new.m_m
p(begin; M.c_m; rescue NoMethodError => e; e.message; end)

# visibility and reflection
p(begin; A.m_priv; rescue NoMethodError => e; e.message; end)
p A.send(:m_priv), A.public_send(:m_m), A.method(:m_m).call
p A.respond_to?(:m_m), A.respond_to?(:m_priv), M.respond_to?(:c_m)

# a singleton method of the class comes first
class B; def self.m_m = :own; end
class C < B; end
p B.m_m, C.m_m

# a top-level def stays private, and an instance does not get the method
p(begin; A.top; rescue NoMethodError => e; e.message; end)
p(begin; 1.m_m; rescue NoMethodError => e; e.message; end)
p(begin; A.new.m_m; rescue NoMethodError => e; e.message; end)

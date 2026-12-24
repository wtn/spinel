# `self.class.const_get(:NAME)` in an instance method reads the class's NAME, and Object's where the class has none
KV = "top"
SV = :top

class A
  KV = "a"
  def get = self.class.const_get(:KV)
  def str = self.class.const_get("KV")
end
class B < A; end
class C < A
  KV = "c"
end
p A.new.get, A.new.str, B.new.get, C.new.get, C.new.str

module Mixed
  KV = "mixed"
  def mixed = self.class.const_get(:KV)
end
class D
  include Mixed
end
class E
  include Mixed
  KV = "e"
end
p D.new.mixed, E.new.mixed

module Outer
  KV = "outer"
  class F
    def get = self.class.const_get(:KV)
  end
end
p Outer::F.new.get

class G
  SV = "g"
  private_constant :SV
  def get = self.class.const_get(:SV)
end
p G.new.get

class Object
  def look = self.class.const_get(:KV)
end
p A.new.look, C.new.look, D.new.look, 1.look, "s".look, Outer::F.new.look

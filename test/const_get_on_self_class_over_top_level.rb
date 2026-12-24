# `self.class.const_get` of a name the top level holds too reads the class's own constant once it is written
KV = "top"
N = 0

module I
  KV = "i"
end

class A
  KV = "a"
  def get = self.class.const_get(:KV)
  def all = [1].map { self.class.const_get("KV") }
end

class B < A
  include I
end

class C < A
  KV = "c"
end

class D
  include I
  def get = self.class.const_get(:KV)
end

class E
  def get = self.class.const_get(:KV)
end

class P
  KV = "p"
  prepend I
  def get = self.class.const_get(:KV)
end

p A.new.get, A.new.all, B.new.get, C.new.get, D.new.get, E.new.get, P.new.get
p A.instance_methods(false).sort, A.new.respond_to?(:get)

# integers, and a subclass written after the method
class F
  N = 1
  def get = self.class.const_get(:N)
end

class G < F
  N = 2
end
p F.new.get + 10, G.new.get + 10

# before the class's own constant is written
class H
  def get = self.class.const_get(:N)
end
p H.new.get
class H
  N = 3
end
p H.new.get

# written by a path or by const_set, and on an anonymous subclass
class J
  def get = self.class.const_get(:KV)
end
p J.new.get
J::KV = "j"
p J.new.get

K = Class.new(A)
K::KV = "k"
p K.new.get

class L < A; end
L.const_set(:KV, "l")
p L.new.get, A.new.get

module Mo
  KV = "m"
  module_function
  def get = self.class.const_get(:KV)
end
p Mo.get

# the helper is in no list of methods; a name of nil alone, or of a class, is left to the path
def helper = 1
p Object.private_instance_methods(false).include?(:helper), Object.private_instance_methods(false).grep(/kv/i)

Z = nil
class Q
  Z = nil
  def get = self.class.const_get(:Z)
end
p Q.new.get

class W; end
class R
  class W; end
  def get = self.class.const_get(:W)
end
class T
  def get = self.class.const_get(:W)
end
p T.new.get, R.new.get

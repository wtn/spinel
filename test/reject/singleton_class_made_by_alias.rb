# A.singleton_class answers :x here, and :x has no instance_method.
class A
  def self.m(a) = 1
  def self.zz = :x
  class << self
    alias singleton_class zz
  end
end
p A.singleton_class.instance_method(:m).arity

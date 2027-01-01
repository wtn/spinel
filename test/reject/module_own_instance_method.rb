# The program's instance_method answers :mine.
class A
  def self.m(a) = 1
end
class Module
  def instance_method(n) = :mine
end
p A.singleton_class.instance_method(:m)

module A
  def self.append_features(base)
    puts "A.append_features #{base}"
    super
  end
  def self.included(base) = puts("A.included #{base}")
  def a = :a
end

module B
  def self.included(base) = puts("B.included #{base}")
  def b = :b
end

module C2
  def self.included(base) = puts("C2.included #{base}")
  def c2 = :c2
end

module P
  def self.prepend_features(base)
    puts "P.prepend_features #{base}"
    super
  end
  def self.prepended(base) = puts("P.prepended #{base}")
  def hi = [:p, super]
end

class K
  self.include A
  self.include B, C2
  self.prepend P
  def hi = :k
end

p K.new.a, K.new.b, K.new.c2, K.new.hi
p K.ancestors.take(5)

module Wrapper
  self.include B
  def w = [:w, b]
end

class User
  include Wrapper
end

p User.new.w
p Wrapper.instance_methods.sort

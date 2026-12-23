# What a class method's super reaches is what the class's own chain and the modules it extends hold, and what the
# module functions of one name are handed and answer is joined for the name.
class Cat; def say = "cat"; end
class Dog; def say = "dog"; end
class Owl; def say = "owl"; end
module Tagged
  def make(x) = [:tagged, super]
end
module Plain
  def make(x) = x.new.say
end
class Base
  def self.make(x) = x.new
end
class Kid < Base
  def self.make(x) = [super, x]
end
class Grand < Kid
  extend Tagged
  def self.make(x) = [super, 1]
end
class Other
  extend Plain
  def self.make(x) = super + "!"
end
class Alone
  def self.make(x) = (super rescue "none")
end
p Kid.make(Cat)[0].say, Grand.make(Dog)[0][0], Grand.make(Dog)[0][1][0].say
p Other.make(Owl), Alone.make(Cat)

# a super that a later extend, an include through a hook and a prepend on the singleton class change
module Hooked
  def self.included(b) = b.extend(Later)
  module Later
    def make(x) = "later " + x.new.say
  end
end
class Mix
  include Hooked
  def self.make(x) = super
end
module Front
  def make(x) = "front " + super
end
class Mix
  class << self
    prepend Front
  end
end
p Mix.make(Owl)

module M1
  module_function
  def pick(x) = x
  def two(a, b = 0) = [a, b]
  def rest(*r) = r
  def kw(a, k: nil) = [a, k]
  def blk(a) = yield(a)
end
module M2
  module_function
  def pick(x) = [x]
  def two(a, b = 1) = b
  def rest(a, *r) = a
  def kw(a, k: 2) = k
  def blk(a) = [yield(a)]
end
class User
  include M1
  def go(x) = pick(x)
end
p M1.pick(Cat.new).say, M2.pick(Dog.new)[0].say, User.new.go(Owl.new).say
p M1.two(1, 2), M2.two(Cat.new, Owl.new).say, M2.two(Cat.new)
p M1.rest(Cat.new, Dog.new).map(&:say), M2.rest(Owl.new, 1).say, M1.rest(*[Cat.new]).map(&:say)
p M1.kw(Cat.new, k: Dog.new).map(&:say), M2.kw(1, k: Owl.new).say, M2.kw(1)
p M1.blk(Cat.new) { |c| c.say }, M2.blk(Dog.new) { |d| d.say }
def pick(x) = x.say
p pick(Owl.new)

# A def of append_features, prepend_features or extend_object that no
# include, prepend or extend of the program reaches is a plain method: it
# runs where the program calls it, and the mixins of other modules run as before.
module Feature
  def self.append_features(base)
    puts "append_features #{base}"
    super
  end
end

module Plain
  def hello = "hello"
end

class A
  include Plain
end

p A.new.hello
p Feature.respond_to?(:append_features, true)

module Concernish
  def append_features(base)
    base.instance_variable_defined?(:@deps)
  end
end

module Dep
  extend Concernish
end

p Dep.append_features(A)

# include X calls Module's own append_features, not X's instance method
module Hook
  def append_features(base) = super
  def hi = "hi"
end

class B
  include Hook
end

module Wrapper
  include Hook
end

class C
  include Wrapper
end

p B.new.hi, C.new.hi

# an include in a method nothing calls does not run
module Never
  def self.append_features(base) = false
end

def never = Object.const_get(:String).include(Never)
p 1

# remove_method, undef_method and undef call the hooks of the class, the
# module or the object, and a default hook takes no notice of a block

class A
  def self.method_removed(n) = p([:removed, self, n])
  def self.method_undefined(n) = p([:undefined, self, n])
  def a = 1
  def b = 1
  def c = 1
  def d = 1
  def e = 1
  attr_accessor :v
  alias a2 a
  p remove_method(:a, "b"), undef_method(:c)
  undef d, e
  remove_method :v=, :a2
end

class Sub < A
  def x = 1
  remove_method :x
  undef_method :v
end
A.class_eval { def g = 1; remove_method :g }
A.send(:undef_method, :v)

begin
  class A
    def h = 1
    remove_method :h, :nope
  end
rescue NameError => e
  puts e.message
end

module M
  def self.method_removed(n) = p([:removed, self, n, method_defined?(n)])
  def self.method_undefined(n) = p([:undefined, self, n, instance_methods(false)])
  def x = 1
  def y = 1
  remove_method :x
  undef y
end

module Log
  def method_removed(n) = (p [:log, n]; super)
  def method_undefined(n) = (p [:log_undef, n]; super(n) { })
end

class B
  extend Log
  def x = 1
  def y = 1
  p remove_method(:x), undef_method(:y)
end

class Back
  def self.method_undefined(n) = define_method(n) { :back }
  def x = 1
  undef x
end
p Back.new.x

class Stop
  def self.method_removed(n) = raise("no #{n}")
  def x = 1
end
begin
  Stop.send(:remove_method, :x)
rescue RuntimeError => e
  p e.message, Stop.method_defined?(:x)
end

o = Object.new
def o.singleton_method_added(n, &b) = (p [:added, n]; super(n) { })
def o.singleton_method_removed(n) = (p [:single_removed, n]; super(n) { })
def o.singleton_method_undefined(n) = (p [:single_undefined, n]; super)
def o.a = 1
def o.b = 1
class << o
  remove_method :a
  undef b
end

class C
  def self.singleton_method_removed(n) = p([:single_removed, self, n])
  def self.singleton_method_undefined(n) = p([:single_undefined, self, n])
  def self.a = 1
  def self.b = 1
  class << self
    remove_method :a
    undef_method :b
  end
end

class Copy
  attr_reader :log
  def initialize = @log = []
  def initialize_copy(other) = (super(other) { raise }; @log = other.log + [:copy])
  def initialize_dup(other) = (super(other) { raise }; @log += [:dup])
  def initialize_clone(other, freeze: nil) = (super(other) { raise }; @log += [:clone])
end
p Copy.new.dup.log, Copy.new.clone.log

class Module
  def method_removed(n) = p([:module, self, n])
end

class D
  def x = 1
  remove_method :x
end

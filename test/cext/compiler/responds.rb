require_relative "responds"
module Converts
  def to_str = "12"
  def to_int = 12
  def to_f = 1.5
end
class Shown
  include Converts
end
class Hidden
  include Converts
  private :to_str, :to_int, :to_f
end
class One
  include Converts
  def respond_to?(name) = name != :to_int
end
class Two
  include Converts
  def respond_to?(name, all = false) = all
end
class Three
  include Converts
  def respond_to?(name, all, more) = true
end
class Claims
  def respond_to?(name) = true
end
class Denies
  include Converts
  def respond_to?(name) = false
end
class Raises
  include Converts
  def respond_to?(name) = raise(ArgumentError, "inside")
end
class Bare < BasicObject
  def to_str = "bare"
  def to_int = 3
end
class Empty < BasicObject
end
class ClassSide
  def self.respond_to?(name) = name == :to_str
  def self.to_str = "class"
end
class Handing < BasicObject
  def initialize(object) = @object = object
  def method_missing(name, *args) = @object.__send__(name, *args)
  def respond_to?(name, all = false) = @object.respond_to?(name, all)
end
class Answers
  def respond_to?(name) = name == :to_str
  def method_missing(name, *args) = name == :to_str ? "7" : super
end
class Promises
  def respond_to_missing?(name, all) = true
end
SINGLE = Empty.new
def SINGLE.to_str = "single"
def try
  yield
rescue ArgumentError, TypeError => e
  [e.class, e.message]
end
[Shown.new, Hidden.new, One.new, Two.new, Three.new, Claims.new, Denies.new, Raises.new, Bare.new, Empty.new, SINGLE,
 Handing.new("5"), Answers.new, Promises.new, "3", 4, nil].each do |v|
  p try { Responds.string(v) }, try { Responds.checked(v) }, try { Responds.integer(v) }, try { Responds.floating(v) }
  p try { Responds.public_only(v) }, try { Responds.all(v, false) }, try { Responds.all(v, true) }
end
p Responds.string(ClassSide), Responds.checked(ClassSide), Responds.public_only(ClassSide), Responds.all(ClassSide, true)

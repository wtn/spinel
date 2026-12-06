# A `load` that nothing calls, and a method of the program's named load, do not
# undo an include written ahead of a const_get: the mixin's constant is found,
# as without them. (A call that reaches Kernel#load is refused by itself.)
module Cm
  def validates(key) = const_get("#{key.to_s.capitalize}Validator")
end

module Vs
  class PresenceValidator
    def self.tag = "presence"
  end
  class LengthValidator
    def self.tag = "length"
  end
end

class Person
  include Vs
  extend Cm
  def self.reload = load("nothing.rb")
end

class Pet
  include Vs
  extend Cm
end

class Coder
  def load(dumped) = dumped.to_s.upcase
end

class Reader
  def initialize = @coder = Coder.new
  def read(x) = @coder.load(x)
end

puts Person.validates(:presence).tag
puts Person.const_get(:PresenceValidator).tag
puts Pet.validates(:length).tag
puts Reader.new.read("loaded")
puts Marshal.load(Marshal.dump(7))
puts Person.validates(:presence).tag
puts Pet.const_get(:LengthValidator).tag
def never = load("nothing.rb")

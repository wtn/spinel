# A method defined in Object, Kernel, BasicObject or Rational changes no
# ancestor, so const_get reads the constant of a mixin written before the
# call.
module Validations
  class PresenceValidator; end
  LIMIT = 3
end

class Object
  def to_d = 1
end

module Kernel
  def kernel_helper = 2
end

class BasicObject
  def basic_helper = 3
end

class Rational < Numeric
  def to_d = 4
end

class Model
  include Validations
end

p Model.const_get(:PresenceValidator)
p Model.const_get("PresenceValidator")
p Model.const_get(:LIMIT)

class Later; end
begin
  Later.const_get(:PresenceValidator)
rescue NameError => e
  puts e.message
end
class Later
  include Validations
end
p Later.const_get(:PresenceValidator)

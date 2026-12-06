# A class's `class << self` accessor holds its value apart from the class's
# ivar slot of the name, so a computed instance_variable_set cannot reach it.
class Y
  class << self
    attr_accessor :acc
  end
end

def set(k, n, v) = k.instance_variable_set(n, v)

set(Y, "@acc", 12)
p Y.acc

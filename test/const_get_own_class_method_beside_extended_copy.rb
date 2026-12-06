# Child's own `def self.token` reads const_get before the include; a later extend of Base with a module that defines `token` is no copy of it
class Token; end
module Values
  class Token; end
end
module Reader
  def token = 0
end
class Base; end
class Child < Base
  def self.token = Child.const_get(:Token)
end

p Child.token
class Child; include Values; end
class Base; extend Reader; end
p Base.token

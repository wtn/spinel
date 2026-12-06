# Target.const_get(:Token) in a method that Caller extends, called before Target includes Values: the top-level Token, not Values::Token
class Token; end
module Values
  class Token; end
end
module Reader
  def token
    Target.const_get(:Token)
  end
end
class Target; end
class Caller
  extend Reader
end

p Caller.token

class Target
  include Values
  extend Reader
end

# an attr reader called with a splat or `**` that may be nil or empty, and one a subclass overrides
class R
  attr_reader :name
  def initialize = @name = :n
end
b = [[1], nil][1]
begin; p R.new.name(*b); rescue => e; p e.class; end
h = [{a: 1}, nil][1]
begin; p R.new.name(**h); rescue => e; p e.class; end
c = [[1], nil][0]
begin; p R.new.name(*c); rescue => e; p e.message; end

class Base
  attr_reader :fmt
  def invoke(a) = self.fmt(*a)
end
class Sub < Base
  def fmt(*a) = a
end
p Sub.new.invoke([1])

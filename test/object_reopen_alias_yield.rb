# An alias of a yielding method an Object reopening adds is called on
# builtin receivers through the method's proc form, and its block takes
# the boxed self.
class Object
  def tap2
    yield self
    self
  end
  alias tap3 tap2
end

h = {a: 1}
h.tap3 { |x| x[:b] = 2 }
p h
a = [1]
a.tap3 { |x| x << 2 }
p a
5.tap3 { |x| p x.class }
"s".tap3 { |x| p x.upcase }
r = h.tap3 { |x| x[:c] = "s" }
p r
class Box; def initialize; @v = 1; end; end
Box.new.tap3 { |x| p x.class }

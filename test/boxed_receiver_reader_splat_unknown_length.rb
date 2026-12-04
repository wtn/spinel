# An attr_reader called with a splat whose length is known only at run time,
# on a boxed receiver: the field where the splat is empty, ArgumentError
# where it is not. Directly, and through a forwarder's __send__.
def t = (yield) rescue [$!.class, $!.message]
class Pt
  attr_reader :x, :label, :tags, :ratio
  attr_accessor :z
  def initialize(x)
    @x = x
    @label = "pt#{x}"
    @tags = [x, x + 1]
    @ratio = x / 2.0
    @z = nil
  end
  def y = @x
end
class Sub < Pt
  def y = @x * 10
end
class Other
  attr_reader :x
  def initialize = @x = "other"
end
none = [1].drop(1)
one = [7]
vals = [Pt.new(3), Sub.new(4), Other.new, [3, 1, 2]]
o = vals[0]
p t { o.x(*none) }, t { o.y(*none) }, t { o.z(*none) }, t { o.label(*none) }, t { o.tags(*none) }, t { o.ratio(*none) }
p t { o.x(*one) }, t { o.label(*one) }
p t { vals[1].x(*none) }, t { vals[1].y(*none) }, t { vals[2].x(*none) }, t { vals[2].x(*one) }
n = o.x(*none)
p n + 1

class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(m, p = false) = true
end
fs = vals.map { |v| Fwd.new(v) }
p t { fs[0].x }, t { fs[0].y }, t { fs[0].z }, t { fs[0].label }, t { fs[0].tags }
p t { fs[1].x }, t { fs[1].y }, t { fs[2].x }, t { fs[3].size }
p t { fs[0].x(1) }

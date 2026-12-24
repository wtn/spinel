# A Method captured on self runs an override a subclass has from a prepended
# or an included module.
class B; def t(x) = [x]; def run(q) = (m = method(:t); q.map(&m)); def one(x) = method(:t).call(x); def pr(x) = method(:t).to_proc.call(x); end
module Mx; def t(x) = [:mx, x]; end
class C < B; prepend Mx; end
class D < B; include Mx; end
class E < C; end
class F < B; include Mx; def t(x) = [:f, super]; end
[B, C, D, E, F].each { |k| o = k.new; p o.run([1, 2]), o.one(3), o.pr(4) }

# a class with a module's override that the program never makes
class Base
  def t(x) = [:base, x]
  def ow = method(:t).owner
end
module Over
  def t(x) = [:over, x]
end
class Never < Base
  prepend Over
end
p Base.new.ow

# the parent takes the module after the subclass did
class Late
  def t(x) = [:late, x]
  def run(q) = method(:t).call(q)
end
module Five
  def t(x = 5) = [:five, x]
end
class Early < Late
  include Five
end
class Late
  prepend Five
end
p Early.new.run("s"), Late.new.run(1), Late.new.run("a")
p Late.new.run(nil)

# the owner of a module included through a module
class Top
  def t(x) = [:top, x]
  def ow = method(:t).owner
end
module Deep
  def t(x) = [:deep, x]
end
class Top
  prepend Deep
end
module Wrap
  include Deep
end
class Under < Top
  include Wrap
end
p Under.new.ow
p Under.new.method(:t).owner
p Under.instance_method(:t).owner

# &method(:t) with a copy whose parameter only its default typed
class Yielded
  private def t(x) = x.class
  def run(q) = yy(q, &method(:t))
  def yy(q) = yield(q)
end
module Dflt
  def t(x = 5) = [:dflt, x]
end
class Sub < Yielded
  include Dflt
end
class Yielded
  prepend Dflt
end
p Sub.new.run(String)
p Yielded.new.run(nil)

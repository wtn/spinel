# A super whose superclass undefines the method, in a later opening too:
# NoMethodError, with nothing behind the undef run, or method_missing.
def t
  yield
rescue NoMethodError => e
  p [e.message.sub(/ of .*/, ""), e.name, e.args, e.receiver.class]
end

class Base
  def x = 1
  def y(a, b = 2) = [a, b]
  def z = 3
  def kept = 4
end
class Child < Base
  def x = super
  def y(a, b = 5) = super
  def z = [super(), 1]
  def kept = [super, 1]
end
class Base
  undef_method :x
  undef y, z
end
t { p Child.new.x }
t { p Child.new.y(3) }
t { p Child.new.z }
p Child.new.kept

class Middle < Base
  undef_method :kept
end
class Below < Middle
  def kept = super
end
t { p Below.new.kept }
p Base.new.kept

class Again < Base
  undef_method :kept
  def kept = 6
end
class AfterAgain < Again
  def kept = [super, 7]
end
p AfterAgain.new.kept

module Mixed
  def x = :mixed
end
class Includes < Base
  include Mixed
  def x = super
end
p Includes.new.x

class NoText
  undef_method :to_s
end
class Text < NoText
  def to_s = super
end
t { p Text.new.to_s }

class Missing
  def x = 1
  def method_missing(name, *args) = [name, args]
  def respond_to_missing?(*) = true
end
class Asks < Missing
  def x = super
end
class Missing
  undef_method :x
end
p Asks.new.x

# A call ahead of the undef, a module included after it, and an undef that does
# not run leave the super its method.
class Early
  def early = 1
end
class EarlyChild < Early
  def early = [super, 2]
  def to_s = "text " + super[0, 13]
end
p EarlyChild.new.early
puts EarlyChild.new.to_s
class Early
  undef early, to_s
end

module Brings
  def later = :brought
end
class First
  def later = 1
end
class Second < First; end
class Third < Second
  def later = super
end
p Third.new.later
class First
  undef later
end
class Second
  include Brings
end
p Third.new.later

module Behind
  def maybe(a = 1) = [:behind, a]
end
class Catches
  def method_missing(name, *args) = :missed
  def respond_to_missing?(*) = true
end
class Has < Catches
  def maybe = 1
  include Behind
end
class Between < Has; end
class Under < Between
  def maybe = super
end
if ARGV.size > 0
  class Between
    undef maybe
  end
end
p Under.new.maybe

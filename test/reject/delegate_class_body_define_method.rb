# A DelegateClass whose body does more with its class than the shape the
# lowering reads (klass.define_method) is not read as Class.new(Base): the
# superclass is refused
require "delegate"
class CD < ::Delegator
  def initialize(o) = @o = o
  def __getobj__ = @o
  def __setobj__(o) = @o = o
end
class Fixed
  def x = "fixed"
end
class Pt
  def x = 1
end

module DC
  def self.DelegateClass(sup)
    klass = Class.new(CD)
    klass.define_method(:x) { "wrapped #{__getobj__.x}" }
    klass
  end
end
class W < DC.DelegateClass(Pt)
  def initialize(o) = super(o)
end
p W.new(Pt.new).x

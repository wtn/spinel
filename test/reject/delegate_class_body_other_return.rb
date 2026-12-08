# A DelegateClass that returns another class than the one it makes is
# refused as a superclass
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
    Fixed
  end
end
class W < DC.DelegateClass(Pt)
end
p W.new.x

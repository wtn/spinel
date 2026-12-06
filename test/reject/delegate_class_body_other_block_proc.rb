# a block that is not the definition's own: a DelegateClass that is not Active
# Support's is not read as Class.new(Base), and its effect would be lost: the
# superclass is refused
require "delegate"
class CD < ::Delegator
  def initialize(o) = @o = o
  def __getobj__ = @o
  def __setobj__(o) = @o = o
end
class Pt
  def x = 1
end

module DD
  def self.DelegateClass(superclass, &block)
    klass = Class.new(CD)
    pr = proc { def x = "other-proc" }; klass.class_eval(&pr)
    klass.class_eval(&block) if block
    klass
  end
end
class W < DD.DelegateClass(Pt)
  def initialize(o) = super(o)
end
p W.new(Pt.new).x

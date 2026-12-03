# an include on Delegator after the package loads: refused
require "delegate"

class Pt
  def x = 1
  def label = "pt-label"
end

module H
  def label = "h-label"
end
Delegator.include(H)

class W < DelegateClass(Pt)
  def initialize(o) = super(o)
end
p W.new(Pt.new).label

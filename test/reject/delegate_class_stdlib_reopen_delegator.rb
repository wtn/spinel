# a program's reopening of Delegator after the package loads: refused (CRuby writes a forwarder for it)
require "delegate"

class Pt
  def x = 1
  def label = "pt-label"
end

class Delegator
  def label = "delegator-label"
end

class W < DelegateClass(Pt)
  def initialize(o) = super(o)
end
p W.new(Pt.new).label

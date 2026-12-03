# a program's reopening of BasicObject after the package loads: refused
require "delegate"

class Pt
  def x = 1
  def label = "pt-label"
end

class BasicObject
  def label = "bo-label"
end

class W < DelegateClass(Pt)
  def initialize(o) = super(o)
end
p W.new(Pt.new).label

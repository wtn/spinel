# a program's own DelegateClass next to the delegate package: the call stays
# a refused superclass call, the package's DelegateClassBase is not put in
require "delegate"

def DelegateClass(klass)
  Class.new(SimpleDelegator)
end

class Pt
  def x = 1
end

class W < DelegateClass(Pt)
end

p W.new(Pt.new).x

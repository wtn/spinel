# method_defined? on a class below the delegate package's DelegateClass(K)
# is refused: the forwarders are method_missing's, so the answer would be false
require "delegate"

class Pt
  def x = 1
end

class W < DelegateClass(Pt)
  def initialize(o) = super(o)
end

p W.method_defined?(:x)

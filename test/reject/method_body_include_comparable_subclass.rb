# spinel: reject-unsupported: a method body's include of a module that brings Comparable, where the class has a subclass
module Ord; include Comparable; def <=>(o) = 0; end
class P; end
class K < P; end
def mix = P.include(Ord)
mix
p K.new >= K.new

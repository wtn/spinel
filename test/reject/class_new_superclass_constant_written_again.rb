# A superclass local read from a constant written again is not the class the constant names at the call.
class A; def hi = :a; end
class B; def hi = :b; end
Base = A
base = Base
Base = B
k = Class.new(base)
p k.new.hi

# A `class Base` body that reopens the class Base already is does not rebind the constant: the local
# `base` is still the class `Class.new(base)` takes as its superclass.
class A; def hi = :a; end
Base = A
base = Base
class Base; def more = 1; end
k = Class.new(base)
p k.new.hi, k.new.more

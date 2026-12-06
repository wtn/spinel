# A class reopened with a second `class A` body is the same class, and a local read from it is a valid superclass.
class A; def hi = :a; end
class A; def more = 1; end
base = A
k = Class.new(base)
p k.new.hi

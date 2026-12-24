# A method body mixes a module into a superclass, and the class has the method from a module too: each version takes its
# own arguments, and a call ahead of the mixins finds the superclass's method or none
module Two; def two(a = 1, *b, k: 3) = [a, b, k]; end
module One; def two(a) = [:one, a]; end
module Sup; def two(*r) = [r, super]; end

def try(k)
  p((k.new.two rescue $!.class), (k.new.two(5) rescue $!.class), (k.new.two(5, 6) rescue $!.class))
end

class P; def two = :p; end
class K < P; end
def mix
  P.prepend(Two)
  K.include(Two)
end
try K
mix
try K

class A; end
class B < A; end
def low = B.include(One)
def up = A.include(Two)
try B
low
try B
up
try B
try A

class C; def two(a, b = 4) = [a, b]; end
class D < C; end
def front
  D.prepend(One)
  C.prepend(Sup)
end
try D
front
try D
try C

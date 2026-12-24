# An include of a module that a superclass got before it adds nothing; one that runs first stays
module Two; def two = [:m, (super rescue :none)]; end

class P; def two = :p; end
class K1 < P; def one = 1; end
class K2 < P; end

def upper = P.include(Two)
def lower = K1.include(Two)
p K1.new.two, K1.method_defined?(:two), K1.include?(Two)
upper
p lower
p K1.new.two, K1.ancestors.first(3), K1.ancestors.count(Two)

class A; end
class B < A; end
class C < A; end
def below = B.include(Two)
def above = A.include(Two)
p B.method_defined?(:two), B.instance_methods.include?(:two), B.new.respond_to?(:two)
below
p B.method_defined?(:two), C.method_defined?(:two), B.new.two
above
p C.method_defined?(:two), B.new.two, C.new.two, B.ancestors.first(4)
below
p B.ancestors.count(Two)

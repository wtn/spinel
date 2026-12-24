# spinel: reject-unsupported: a module that method bodies include in a class and its superclass, where a Method is taken
module Two; def two = 2; end
class P; end
class K < P; end
def mix
  K.include(Two)
  P.include(Two)
end
mix
p K.new.method(:two).owner

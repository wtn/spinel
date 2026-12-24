# spinel: reject-unsupported: a method body's include of a module whose constant a subclass reads
module Two; LIMIT = 2; def two = 2; end
class P; end
class K < P; def limit = LIMIT; end
def mix = P.include(Two)
mix
p K.new.limit

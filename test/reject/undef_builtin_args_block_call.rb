# Object's method called with keywords and a block on a boxed String or Integer, where Integer undefs it, is refused
class Object; def with(**) = :with; end
class Integer; undef_method :with; end
[1, "s"].each { |x| p((x.with(a: 2) { 3 } rescue :raised)) }

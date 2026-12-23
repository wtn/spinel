# `class List < Kept` follows an alias written as `::Kept = Array` in a module body.
module N
  ::Kept = Array
  ::Table = ::Hash
  class Inner < Kept; end
  p Inner.new.push(2), Inner.superclass
end
class List < Kept; end
l = List.new
l << 1
p l, l.size, List.superclass
class H < Table; end
h = H.new
h[:a] = 1
p h, h.keys, H.superclass
::Base = String
class Name < Base; end
p Name.new("x").upcase, Name.superclass

# A method the program defines in Range, or in a module it prepends to
# Range, runs for a Range of Strings in the builtin's place (CRuby prints
# :mine).
module Overrides
  def first = :mine
end
class Range
  prepend Overrides
end
p (1..3).first
p ("a".."c").first

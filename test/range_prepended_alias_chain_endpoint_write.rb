# A module prepended to Range through a chain of constants that alias it
# runs first in the builtin's place, for a Range of Strings as for one of
# Integers.
$g = String.new("other")
module Overrides
  def last = $g
end
Inner = Overrides
Outer = Inner
class Range
  prepend Outer
end
s = String.new("a")
e = String.new("c")
r = s..e
x = r.last
t = x
x << "!"
p t, s, e, $g

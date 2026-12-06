# A module prepended to Range through a constant that aliases it runs
# first in the builtin's place, for a Range of Strings as for one of
# Integers.
$g = String.new("other")
module Overrides
  def first = $g
end
Alias = Overrides
class Range
  prepend Alias
end
s = String.new("a")
e = String.new("c")
r = s..e
x = r.first
t = x
x << "!"
p t, s, e, $g

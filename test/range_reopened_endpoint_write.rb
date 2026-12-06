# A reopened Range#first runs for a Range of Strings, not the builtin's
# endpoint.
$g = String.new("other")
class Range
  def first = $g
end
s = String.new("a")
e = String.new("c")
r = s..e
x = r.first
t = x
x << "!"
p t, s, e, $g

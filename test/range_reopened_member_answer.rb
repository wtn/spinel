# A reopened Range#take runs for a Range of Strings, not the builtin's
# elements.
class Range
  def take(n) = [self.begin]
end
s = String.new("a")
r = s..(+"d")
y = r.take(1)[0]
s << "?"
p y, r

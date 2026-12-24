# A Method given as the block of a yielding method, on a receiver from a mixed Array: its parameters take what each
# method that the call may run yields.
class Pair
  def give(a) = yield([a, 2])
end
class One
  def give(a) = yield(a)
end
class Symbol
  def give(a) = yield(a)
end
class Float
  def lone(a) = yield(a)
end
def shown(x) = [x, :shown]
def swapped(x, y = 3) = [y, x]
def counted(x) = x.size
[Pair.new, One.new, :s].each do |r|
  p r.give("a", &method(:shown))
  p r.give("a", &method(:swapped))
  p r.give("abc", &method(:counted))
end
p 2.5.lone("f", &method(:shown)), 2.5.lone([1], &method(:swapped))

# A block kept as a Proc that is handed a nil beside an Integer, a Symbol or
# an object of the program's
class Kx
  def to_s = "k"
  def inspect = "K"
end
def ints(&b)
  b[nil]
  b[3]
end
def called(&b)
  b.call(nil)
  b.call(3)
end
def matched(n, &b)
  b === (n > 1 ? 2.5 : nil)
  b === 1.5
end
def syms(&b)
  b.call(:q)
  b.call(nil)
end
def objs(&b)
  b.call(nil)
  b.call(Kx.new)
end
def yielded
  yield nil
  yield :y
end

ints { |x| p x.size if x.respond_to?(:size); p x }
ints { |x| x << x if x.respond_to?(:<<); p x }
called { |x| p x.size if x.respond_to?(:size); p x }
matched(1) { |x| p x.floor if x.respond_to?(:floor); p x }
syms { |x| p x.size if x.respond_to?(:size); p x == nil, x.class }
objs { |x| puts x.to_s, x.inspect }
yielded { |x| p x.nil?, x.class }

def local(n)
  x = n > 5 ? 3 : nil
  p x.size if x.respond_to?(:size)
  if x.respond_to?(:to_a) then p x.to_a else p x end
end
local(1)
local(9)

# A call on an exception picks its method at run time among the reopened
# classes, and gives nil where the method picked does.
class RuntimeError
  def zz(o) = o > 0 ? 1 : nil
  def fl(o) = o > 0 ? 0.5 : nil
end
class IOError
  def zz(o) = o + 10
  def fl(o) = o + 1.5
end
class ArgumentError
  def zz(o) = nil
end
def pick(i) = [RuntimeError, IOError, ArgumentError][i].new("m")
p pick(0).zz(1), pick(0).zz(0), pick(1).zz(1), pick(2).zz(1)
e = pick(0)
x = e.zz(0)
p x, x.nil?, e.fl(1), e.fl(0), pick(1).fl(1)
class MyError < RuntimeError; end
p MyError.new.zz(1), MyError.new.zz(0)
def raiser
  raise IOError, "x"
rescue IOError => ex
  ex.zz(5)
end
p raiser

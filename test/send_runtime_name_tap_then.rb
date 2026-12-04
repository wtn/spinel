# A send whose name is made at run time, in a forwarder that passes its
# block on, reaches Kernel's tap, then and yield_self on an object of a
# program class, beside the program's own methods (one of them yielding an
# Integer to the same block). A name made from other literals reaches the
# program's methods as before.
class P
  def initialize(v) = @v = v
  def v = @v
  def each_v = yield(@v)
end
def s(o, m, *a, &b) = o.__send__(m, *a, &b)
def pub(o, m, &b) = o.public_send(m, &b)
o = P.new(5)
t = ("ta" + "p").to_sym
th = ("th" + "en").to_sym
ys = "yield_" + "self"
p s(o, t) { |x| x.v }.v
p s(o, th) { |x| x.v + 1 }
p s(o, ys) { |x| x }.v
p pub(o, th) { |x| [x.v] }
p pub(o, t) { |x| x }.v
p s(o, "each_" + "v") { |x| x * 3 }
m = [:each_v, :v].first
p s(o, m.to_s) { |x| x + 1 }

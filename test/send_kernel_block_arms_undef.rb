# A computed send takes no arm for Kernel's tap, then or yield_self where the name is undefined.
module Kernel
  undef_method :yield_self
end
class A
  undef_method :tap
  def go = yield(1)
end
class B
  undef then
  def go = yield(2)
end
a = A.new
b = B.new
def check
  p yield
rescue NoMethodError => e
  puts e.message
end
check { a.send(%w[t ap].join) { |x| 1 }.class }
check { b.send(%w[th en].join) { |x| 1 }.class }
check { a.send(%w[yield_ self].join) { |x| 1 }.class }
check { a.send(%w[th en].join) { |x| x.class } }
check { b.send(%w[t ap].join) { |x| x }.class }
check { a.send(%w[g o].join) { |x| x } }

# `&.===` on a program object is nil on a nil receiver, else true or false.
class C; end
class D
  def initialize(v) = @v = v
  def ==(o) = @v
end
def f(i) = (puts "f"; i > 0 ? C.new : nil)
def g(i, v) = (puts "g"; i > 0 ? D.new(v) : nil)
[0, 1].each do |i|
  p f(i)&.===(1)
  x = f(i)&.===(1)
  p x, x.nil?
  p(f(i)&.===(1) ? 1 : 2)
  c = f(i)
  if c&.===(c) then p 3 else p 4 end
  [1, nil, false, "s"].each do |v|
    p g(i, v)&.===(1)
    y = g(i, v)&.===(1)
    p y
    p(g(i, v)&.===(1) ? 1 : 2)
  end
end

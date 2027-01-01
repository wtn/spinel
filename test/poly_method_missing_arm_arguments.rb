# A Method from one arm of method on a mixed receiver takes the arguments of its calls
class B
  def respond_to_missing?(n, a = false) = true
  def method_missing(n, *x) = [:mm, x]
end
class T < B
  def go(*a) = [:top, a]
end
class D < T
  def go(*a) = [:own, a]
end
[D.new, B.new].each { |v| m = v.method(:go); k = v.method(:go) if v; p m.call(nil), k.call(2.5), m.unbind.class, m.arity, m.owner, m.name; pr = m.to_proc; p pr.call(nil); p [nil, 1].map(&m) }
m = D.new.method(:go)
p m.super_method.call(nil)
[D.new, B.new].each { |v| m = v.method(:go); m = v.method(:hash) if v.is_a?(D); p m.name; p m.call.class if v.is_a?(D) }
[D.new, B.new].each do |v|
  m = v.method(:go)
  p m.call(2.5, nil), m.call("s"), m.call({a: 1}), m.call
end

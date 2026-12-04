# A parameter that takes an object of a program class and nil. For the nil,
# to_a, to_h, to_i and to_f return nil's conversions and frozen? returns
# true, through a direct call and through a send with a run-time name. For
# the object, the conversions raise NoMethodError and frozen? returns false.
class P
  def one(a) = a
  def zero = 0
end
def da(o) = o.to_a
def dh(o) = o.to_h
def di(o) = o.to_i
def df(o) = o.to_f
def dfz(o) = o.frozen?
def dz(o) = o.zero
def s0(o, m) = o.__send__(m)
def s1(o, m, a) = o.public_send(m, a)
x = P.new
[nil, x].each_with_index do |_, i|
  o = i == 0 ? nil : x
  p((da(o) rescue $!.message))
  p((dh(o) rescue $!.message))
  p((di(o) rescue $!.message))
  p((df(o) rescue $!.message))
  p dfz(o)
  p((dz(o) rescue $!.message))
end
%w[to_ a to_ h to_ i to_ f frozen ? ze ro to_ s inspec t].each_slice(2) do |a, b|
  p((s0(nil, a + b) rescue $!.message))
  p((s0(x, a + b).class rescue $!.message))
end
p((s1(nil, "on" + "e", 1) rescue $!.message))
p((s1(nil, "ze" + "ro", 1) rescue $!.message))
p((s1(x, "ze" + "ro", 1) rescue $!.message))
y = P.new.freeze
p dfz(y)
p s0(y, "frozen" + "?")
# A class with a method_missing has its own result for the four names: a send
# with a run-time name goes on to it.
class MM
  def method_missing(n, *a) = [:mm, n]
  def respond_to_missing?(n, p = false) = true
end
def msnd(o, m) = o.__send__(m)
def mpsnd(o, m) = o.public_send(m)
mm = MM.new
%w[to_a to_h to_i to_f].each { |m| p((msnd(mm, ("" + m).to_sym) rescue $!.class)) }
%w[to_a to_h to_i to_f].each { |m| p((mpsnd(mm, "" + m) rescue $!.class)) }

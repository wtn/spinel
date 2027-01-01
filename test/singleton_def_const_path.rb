# A singleton method on the object a constant path names.
class Box
  def initialize(n = 0) = @n = n
  def n = @n
end
module A
  ONE = Box.new(1)
  module In; TWO = Box.new(2); end
  OBJ = Object.new
end
module B; ONE = Box.new(3); end
B::SET = Box.new(4)

p((A::ONE.s rescue $!.class))
def (A::ONE).s(x = 1) = [:a, x, n, @n]
def (B::ONE).s = [:b, n]
p A::ONE.s, A::ONE.s(2), B::ONE.s

class << A::In::TWO
  def t = [:t, n]
  private def hid = 1
end
p A::In::TWO.t
p((A::In::TWO.hid rescue $!.class), (A::ONE.t rescue $!.class))

def (A::OBJ).u = :u
p A::OBJ.u
def (B::SET).u = [:u, n]
p B::SET.u

A::In::TWO.define_singleton_method(:d) { |x, y = 5| [x, y, n] }
p A::In::TWO.d(4)
p((d(4) rescue $!.class), respond_to?(:d, true))
def (::A::ONE).s(x = 1) = [:again, x]
p A::ONE.s

p A::ONE.singleton_methods, A::In::TWO.singleton_methods.sort
p A::ONE.class, A::OBJ.class, A::ONE.respond_to?(:s)
[A::ONE, B::ONE, Box.new].each { |o| p((o.s rescue $!.class)) }

# A path to a class still takes a class method.
module A; KLASS = Box; end
module C; KLASS = "s"; end
def (A::KLASS).make = new(9)
p Box.make.n

# A definition on an object that is not traced leaves the program as it was.
module D
  TEXT = +"text"
  LATE ||= Box.new(5)
end
def (D::TEXT).s = 1
def (D::LATE).s = n
# (nor does one whose body needs its object stop the build, never called)
def (D::LATE).unused = [@q, super]
D::TEXT.define_singleton_method(:z) { 1 }
p D::TEXT.size, D::LATE.n, (z rescue $!.class), respond_to?(:s, true)

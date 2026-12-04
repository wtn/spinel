# A `...` forwarder into a builtin on another receiver: respond_to_missing?,
# which respond_to? calls and no call of the program names, and a method
# whose calls pass different numbers of arguments, each handed on to the
# builtin as passed.
class Proxy
  def initialize(c) = (@c = c)
  def respond_to_missing?(...) = @c.respond_to?(...)
  def method_missing(m, *a) = @c.__send__(m, *a)
end
p Proxy.new("abc").respond_to?(:upcase), Proxy.new("abc").respond_to?(:zork)
p Proxy.new("abc").upcase

class Buf
  def initialize(s) = @s = s
  def chomp(...) = @s.chomp(...)
  def center(...) = @s.center(...)
  def each_char(...) = @s.each_char(...)
end
p Buf.new("ab\n").chomp, Buf.new("abc").chomp("c")
p Buf.new("ab").center(6), Buf.new("ab").center(6, "*")
r = []
Buf.new("xy").each_char { |ch| r << ch }
p r

# A block that reaches the forwarder through an outer `...` forward goes on
# to the builtin, and without one the builtin returns its blockless form (an
# Enumerator).
def outer(...) = inner(...)
def inner(...) = "ab".each_char(...)
outer { |ch| p ch }
e = outer
p e.class, e.to_a
def m2(...) = [1, 2, 3].map(...)
def o2(...) = m2(...)
p o2 { |x| x * 2 }, o2.class
def s2(...) = [1, 2, 3, 4].each_slice(...)
def os(...) = s2(...)
p os(2).to_a, os(2) { |a| a }.class

# An ivar `@__sp_...` is of the namespace of the compiler: the methods of its class
# read and write it, and no reflection sees it. The same name given to reflection
# is an ivar of the program, apart from it. CRuby has no such namespace.

def x(s) = s.gsub(/0x\h+/, "X")
def t = (yield rescue "#{$!.class}: #{x($!.message)}")
class Box
  attr_reader :mine
  def initialize(v)
    @a = 1
    @__sp_x = v
    @b = 2
  end
  def x = @__sp_x
  def x=(v)
    @__sp_x = v
  end
  def seen = defined?(@__sp_x)
  def bump = @__sp_x += 1
  def lazy = @__sp_n ||= 5
  def nilled = @__sp_n &&= nil
  def multi = (@__sp_p, @c = 8, 9)
  def p1 = @__sp_p
end
class Sub < Box
  attr_accessor :__sp_x
  def initialize_copy(o)
    super
    @copied = o.x
  end
end
b = Box.new(3)
p b.instance_variables, b.x, b.seen
puts x(b.inspect), x([b].inspect)
p b.instance_variable_get(:@__sp_x), b.instance_variable_defined?(:@__sp_x), b.instance_variable_get("@__sp_x")
puts t { b.remove_instance_variable(:@__sp_x) }
p b.x
p b.bump, b.lazy, b.nilled, b.multi, b.p1, b.instance_variables
b.instance_variable_set(:@__sp_x, :own)
p b.x, b.instance_variable_get(:@__sp_x), b.instance_variables
puts x(b.inspect)
p b.remove_instance_variable(:@__sp_x), b.x, b.instance_variables
d = b.dup
c = b.clone
d.x = 10
p b.x, d.x, c.x, d.instance_variables, c.instance_variables
f = b.clone(freeze: true)
puts t { f.x = 1 }
p f.x, b.freeze.x, b.frozen?
puts t { b.x = 1 }
puts t { Marshal.dump(Box.new(1)) }
s = Sub.new(4)
p s.__sp_x, s.x
s.__sp_x = 6
p s.__sp_x, s.x, s.instance_variables, s.dup.instance_variables, s.dup.x
puts x(s.dup.inspect)
p Box.new(1) == Box.new(1), b == b

# A method the program gives NilClass runs for an Array, Hash or String ivar
# that is nil until a method fills it, as CRuby runs it for the nil.

class NilClass
  def size = 98
  def length = 97
  def empty? = true
end

class Holder
  def a = [@a.size, @a.length, @a.empty?]
  def h = [@h.size, @h.length, @h.empty?]
  def s = [@s.size, @s.length, @s.empty?]
  def fill
    @a = [1, 2, 3]
    @h = {k: 1}
    @s = "ab"
  end
end

x = Holder.new
p x.a, x.h, x.s
x.fill
p x.a, x.h, x.s

class Plain
  def n = @a.size
  def fill = (@a = [1])
end
y = Plain.new
p y.n
y.fill
p y.n

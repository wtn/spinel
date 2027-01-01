# A format String held in a value that may be something else converts an object
# of the program through its to_f, to_i or to_int, as a String literal does.
class Real
  def to_f = 2.5
end
class Whole
  def to_i = 7
end
class Index
  def to_int = 8
end
class Plain; end

def remainder(x, y) = x % y
list = ["%.1f", "%d", 17]
p list[0] % Real.new
p list[1] % Whole.new, list[1] % Index.new
p remainder("%08.3f|", Real.new), remainder(17, 5)
p remainder("%d %s", [Whole.new, :a])
[["%05d", Index.new], [9, 4]].each { |f, x| p f % x }
f = list[0]
f %= Real.new
p f
p((list[0] % Plain.new rescue $!.class), (list[1] % Plain.new rescue $!.class))
p((list[2] % Plain.new rescue $!.class))
p 7.fdiv(2)

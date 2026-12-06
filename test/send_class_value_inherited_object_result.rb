# A computed send whose receiver may be a class value, where only an
# instance method of the program is named `inherited` and returns an
# object: the class value answers nil (Class#inherited), and the generated
# C types that arm as the object's pointer.
class Name; end

class Rec
  def inherited(arg) = Name.new
  def pick(arg) = arg
end

def call_with(record, name, arg)
  record.send(name, arg)
end

class Kid; end

p call_with(Rec.new, :pick, 1)
p call_with(Rec.new, :inherited, 2).class
p call_with(Kid, :inherited, Kid).class

# The same with a result of two types (a poly slot): nil as well.
class Poly
  def inherited(arg) = arg.zero? ? Name.new : "s"
  def pick(arg) = arg
end

def poly_with(record, name, arg)
  record.send(name, arg)
end

p poly_with(Poly.new, :pick, 1)
p poly_with(Poly.new, :inherited, 0).class
p poly_with(Kid, :inherited, Kid)

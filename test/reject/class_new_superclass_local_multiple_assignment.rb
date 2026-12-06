# A superclass local given by a multiple assignment is not one class.
def build
  base, other = Class.new { def hi = 1 }, Class.new { def hi = 2 }
  Class.new(base) { def y = 3 }
end
p build.new.hi

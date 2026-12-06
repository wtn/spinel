# A superclass local read inside a block, written outside it after the class, is not known.
def build
  base = nil
  mk = proc { Class.new(base) { def y = 3 } }
  base = Class.new { def hi = 1 }
  mk.call
end
p build.new.hi

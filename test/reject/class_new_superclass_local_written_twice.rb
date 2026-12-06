# A superclass local written twice is not one class.
def build(flag)
  base = Class.new { def hi = 1 }
  base = Class.new { def hi = 2 } if flag
  Class.new(base) { def y = 3 }
end
p build(true).new.hi

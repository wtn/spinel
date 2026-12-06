# A superclass that is a call result is not one class.
def pick(n) = n == 1 ? Class.new { def hi = 1 } : Class.new { def hi = 2 }
def build(n) = Class.new(pick(n)) { def y = 3 }
p build(1).new.hi

# A superclass local written under a condition may hold nil, or either class.
def build(flag)
  if flag
    base = Class.new { def hi = 1 }
  else
    base = Class.new { def hi = 2 }
  end
  Class.new(base) { def y = 3 }
end
p build(true).new.hi

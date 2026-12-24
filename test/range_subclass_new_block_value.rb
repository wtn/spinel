# `new` of a Range subclass as the value of a block its method yields to
class Kid < Range; end

def t = yield
x = t { Kid.new(1, 2) }
p x.class, x

def u
  y = yield(3)
  [y.class, y.to_a]
end
p u { |n| Kid.new(1, n) }

def v
  p yield
end
v { Kid.new(4, 6, true) }

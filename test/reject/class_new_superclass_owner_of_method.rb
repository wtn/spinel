def f
  a = Class.new { def hi = 1 }
  b = Class.new(a)
  p b.new.method(:hi).owner == a
end
f

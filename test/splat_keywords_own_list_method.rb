# `zip` and `union` of the program's own get their keywords beside a splat.
k = {}
full = { z: 1 }
one = [1]
class Lists
  def zip(*a, **kw) = [a, kw]
  def union(*a, **kw) = [a, kw]
end
p Lists.new.zip(*one, **full), Lists.new.union(*[1], **k), Lists.new.union(*one, **full)

class Any
  def method_missing(name, *a, **kw) = [name, a, kw]
  def respond_to_missing?(*) = true
end
p Any.new.product(*one, **full), Any.new.product(*one, **k)

# A method the program names `owner`, on an object of its own, beside a class made from a base made at run time.
class Doc
  def owner = :me
end
def f
  a = Class.new { def hi = 1 }
  b = Class.new(a)
  p b.new.hi
  p Doc.new.owner
end
f
